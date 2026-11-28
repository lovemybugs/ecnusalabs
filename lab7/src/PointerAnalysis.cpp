#include "PointerAnalysis.h"
#include "Utils.h"

#include "llvm/IR/InstIterator.h"
#include "llvm/IR/Instructions.h"

namespace dataflow {

const std::string PointerAnalysis::UnknownLocation;

namespace {

const PointsToSet &lookupTargets(const PointsToInfo &Graph,
                                const Value *Pointer) {
  static const PointsToSet Unknown{PointerAnalysis::UnknownLocation};
  static const PointsToSet Empty;
  if (isa<ConstantPointerNull>(Pointer))
    return Empty;

  auto Found = Graph.find(variable(Pointer));
  return Found == Graph.end() ? Unknown : Found->second;
}

bool isHeapAllocation(Instruction *Inst) {
  auto *Call = dyn_cast<CallInst>(Inst);
  auto *Callee = Call ? Call->getCalledFunction() : nullptr;
  return Callee && Inst->getType()->isPointerTy() &&
         (Callee->getName() == "malloc" || Callee->getName() == "calloc");
}

void addTargets(PointsToSet &To, const PointsToSet &From) {
  To.insert(From.begin(), From.end());
}

} // namespace

const PointsToSet &PointerAnalysis::getPointsTo(const Value *Pointer) const {
  return lookupTargets(PointsTo, Pointer);
}

bool PointerAnalysis::isSingletonLocation(const std::string &Location) const {
  return SingletonLocations.count(Location) != 0;
}

void PointerAnalysis::transfer(Instruction *Inst, PointsToInfo &PointsTo) {
  if (auto *Store = dyn_cast<StoreInst>(Inst)) {
    Value *Stored = Store->getValueOperand();
    if (Stored->getType()->isPointerTy()) {
      for (const auto &Location :
           lookupTargets(PointsTo, Store->getPointerOperand()))
        addTargets(PointsTo[Location], lookupTargets(PointsTo, Stored));
    }
    return;
  }
  if (!Inst->getType()->isPointerTy())
    return;

  auto &Targets = PointsTo[variable(Inst)];
  if (isa<AllocaInst>(Inst) || isHeapAllocation(Inst)) {
    auto Location = address(Inst);
    Targets.insert(Location);
    if (Inst->getParent() == &Inst->getFunction()->getEntryBlock())
      SingletonLocations.insert(Location);
  } else if (auto *Load = dyn_cast<LoadInst>(Inst)) {
    for (const auto &Location :
         lookupTargets(PointsTo, Load->getPointerOperand())) {
      if (Location == UnknownLocation)
        Targets.insert(UnknownLocation);
      else
        addTargets(Targets, PointsTo[Location]);
    }
    // A store through an unresolved pointer may modify any pointer cell.
    addTargets(Targets, PointsTo[UnknownLocation]);
  } else if (auto *Phi = dyn_cast<PHINode>(Inst)) {
    for (Value *Incoming : Phi->incoming_values())
      addTargets(Targets, lookupTargets(PointsTo, Incoming));
  } else if (auto *Select = dyn_cast<SelectInst>(Inst)) {
    addTargets(Targets, lookupTargets(PointsTo, Select->getTrueValue()));
    addTargets(Targets, lookupTargets(PointsTo, Select->getFalseValue()));
  } else if (auto *GEP = dyn_cast<GetElementPtrInst>(Inst)) {
    if (GEP->hasAllZeroIndices())
      addTargets(Targets, lookupTargets(PointsTo, GEP->getPointerOperand()));
    else
      Targets.insert(UnknownLocation);
  } else if (isa<BitCastInst>(Inst) || isa<AddrSpaceCastInst>(Inst)) {
    addTargets(Targets, lookupTargets(PointsTo, Inst->getOperand(0)));
  } else {
    Targets.insert(UnknownLocation);
  }
}

int PointerAnalysis::countFacts(PointsToInfo &PointsTo) {
  int N = 0;
  for (const auto &Entry : PointsTo)
    N += Entry.second.size();
  return N;
}

void PointerAnalysis::print(PointsToInfo &PointsTo) {
  errs() << "Pointer Analysis Results:\n";
  for (const auto &Entry : PointsTo) {
    if (Entry.first == UnknownLocation && Entry.second.empty())
      continue;
    StringRef Name = Entry.first;
    if (Name.empty())
      Name = "<unknown>";
    errs() << "  " << Name << ": { ";
    for (const auto &Location : Entry.second)
      errs() << (Location == UnknownLocation ? "<unknown>" : Location) << "; ";
    errs() << "}\n";
  }
  errs() << "\n";
}

PointerAnalysis::PointerAnalysis(Function &F) {
  for (auto &Arg : F.args()) {
    if (Arg.getType()->isPointerTy())
      PointsTo[variable(&Arg)].insert(UnknownLocation);
  }

  // Reserve keys before propagation so an unresolved SSA definition starts
  // with an empty set while its operands are being analyzed.
  for (auto &Inst : instructions(F)) {
    if (Inst.getType()->isPointerTy())
      PointsTo[variable(&Inst)];
  }

  int PreviousFacts;
  do {
    PreviousFacts = countFacts(PointsTo);
    for (auto &Inst : instructions(F))
      transfer(&Inst, PointsTo);
  } while (countFacts(PointsTo) != PreviousFacts);

  print(PointsTo);
}

bool PointerAnalysis::alias(std::string &Ptr1, std::string &Ptr2) const {
  auto Left = PointsTo.find(Ptr1);
  auto Right = PointsTo.find(Ptr2);
  if (Left == PointsTo.end() || Right == PointsTo.end())
    return false;

  const auto &LeftTargets = Left->second;
  const auto &RightTargets = Right->second;
  if (LeftTargets.empty() || RightTargets.empty())
    return false;
  if (LeftTargets.count(UnknownLocation) || RightTargets.count(UnknownLocation))
    return true;

  for (const auto &Location : LeftTargets) {
    if (RightTargets.count(Location))
      return true;
  }
  return false;
}

} // namespace dataflow
