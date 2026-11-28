#include "DivZeroAnalysis.h"
#include "Utils.h"

namespace dataflow {
namespace {

Domain eval(PHINode *Phi, const Memory *In) {
  Domain Result;
  for (Value *Incoming : Phi->incoming_values())
    Result = Domain::join(Result, getOrExtract(In, Incoming));
  return Result;
}

bool isOddConstant(Value *Operand) {
  auto *Constant = dyn_cast<ConstantInt>(Operand);
  return Constant && Constant->getValue()[0];
}

Domain eval(BinaryOperator *Op, const Memory *In) {
  Domain Left = getOrExtract(In, Op->getOperand(0));
  Domain Right = getOrExtract(In, Op->getOperand(1));
  switch (Op->getOpcode()) {
  case Instruction::Add:
    return Domain::add(Left, Right);
  case Instruction::Sub:
    return Domain::sub(Left, Right);
  case Instruction::Mul: {
    Domain Result = Domain::mul(Left, Right);
    // With modular overflow, two nonzero factors can multiply to zero.
    if (Result.Value == Domain::NonZero && !Op->hasNoSignedWrap() &&
        !Op->hasNoUnsignedWrap() && !Op->getType()->isIntegerTy(1) &&
        !isOddConstant(Op->getOperand(0)) && !isOddConstant(Op->getOperand(1)))
      return Domain::MaybeZero;
    return Result;
  }
  case Instruction::SDiv:
  case Instruction::UDiv:
    return Domain::div(Left, Right);
  default:
    if (Left.Value == Domain::Uninit || Right.Value == Domain::Uninit)
      return Domain::Uninit;
    return Domain::MaybeZero;
  }
}

Domain eval(CastInst *Cast, const Memory *In) {
  Value *Operand = Cast->getOperand(0);
  if (!Operand->getType()->isIntegerTy())
    return Domain::MaybeZero;

  Domain Result = getOrExtract(In, Operand);
  if (Cast->getOpcode() == Instruction::Trunc && Result.Value == Domain::NonZero)
    return Domain::MaybeZero;
  return Result;
}

Domain eval(ICmpInst *Cmp, const Memory *In) {
  Value *LeftOperand = Cmp->getOperand(0);
  Value *RightOperand = Cmp->getOperand(1);
  if (!LeftOperand->getType()->isIntegerTy())
    return Domain::MaybeZero;

  Domain Left = getOrExtract(In, LeftOperand);
  Domain Right = getOrExtract(In, RightOperand);
  if (Left.Value == Domain::Uninit || Right.Value == Domain::Uninit)
    return Domain::Uninit;
  if (Left.Value == Domain::Zero && Right.Value == Domain::Zero)
    return Cmp->isTrueWhenEqual() ? Domain::NonZero : Domain::Zero;

  bool LeftIsZero = Left.Value == Domain::Zero;
  bool RightIsZero = Right.Value == Domain::Zero;
  if ((LeftIsZero && Right.Value == Domain::NonZero) ||
      (RightIsZero && Left.Value == Domain::NonZero)) {
    switch (Cmp->getPredicate()) {
    case ICmpInst::ICMP_EQ:
      return Domain::Zero;
    case ICmpInst::ICMP_NE:
      return Domain::NonZero;
    case ICmpInst::ICMP_ULT:
    case ICmpInst::ICMP_ULE:
      return LeftIsZero ? Domain::NonZero : Domain::Zero;
    case ICmpInst::ICMP_UGT:
    case ICmpInst::ICMP_UGE:
      return RightIsZero ? Domain::NonZero : Domain::Zero;
    default:
      break;
    }
  }
  return Domain::MaybeZero;
}

Domain eval(SelectInst *Select, const Memory *In) {
  switch (getOrExtract(In, Select->getCondition()).Value) {
  case Domain::Zero:
    return getOrExtract(In, Select->getFalseValue());
  case Domain::NonZero:
    return getOrExtract(In, Select->getTrueValue());
  case Domain::Uninit:
    return Domain::Uninit;
  case Domain::MaybeZero:
    return Domain::join(getOrExtract(In, Select->getTrueValue()),
                        getOrExtract(In, Select->getFalseValue()));
  }
  llvm_unreachable("Unknown abstract domain");
}

Domain load(const PointsToSet &Targets, const Memory &In) {
  if (Targets.empty() || Targets.count(PointerAnalysis::UnknownLocation))
    return Domain::MaybeZero;

  Domain Result;
  for (const auto &Location : Targets) {
    auto Cell = In.find(Location);
    if (Cell != In.end())
      Result = Domain::join(Result, Cell->second);
  }
  return Result;
}

} // namespace

void DivZeroAnalysis::transfer(Instruction *Inst, const Memory *In,
                               Memory &NOut, PointerAnalysis *PA,
                               SetVector<Value *> PointerSet) {
  if (auto *Store = dyn_cast<StoreInst>(Inst)) {
    auto *Stored = Store->getValueOperand();
    if (!Stored->getType()->isIntegerTy())
      return;

    Domain Value = getOrExtract(In, Stored);
    PointsToSet Targets = PA->getPointsTo(Store->getPointerOperand());
    bool Unknown = Targets.erase(PointerAnalysis::UnknownLocation) != 0;
    if (Unknown) {
      for (auto *Pointer : PointerSet) {
        auto Location = address(Pointer);
        if (PA->getPointsTo(Pointer).count(Location))
          Targets.insert(Location);
      }
    }

    // Overwrite only if the store is known to update one concrete cell.
    bool StrongUpdate = !Unknown && Targets.size() == 1 &&
                        PA->isSingletonLocation(*Targets.begin());
    for (const auto &Location : Targets) {
      Domain &Cell = NOut[Location];
      if (StrongUpdate)
        Cell = Value;
      else
        Cell = Domain::join(Cell, Value);
    }
    return;
  }
  if (auto *Call = dyn_cast<CallInst>(Inst)) {
    if (Inst->getType()->isIntegerTy()) {
      // Input functions and other unmodeled integer calls can return zero.
      NOut[variable(Inst)] = Domain::MaybeZero;
    } else if (Call->getType()->isPointerTy() && Call->getCalledFunction() &&
               Call->getCalledFunction()->getName() == "calloc") {
      auto Location = address(Call);
      auto &Cell = NOut[Location];
      Cell = PA->isSingletonLocation(Location)
                 ? Domain(Domain::Zero)
                 : Domain::join(Cell, Domain::Zero);
    }
    return;
  }
  if (!Inst->getType()->isIntegerTy())
    return;

  Domain Result = Domain::MaybeZero;
  if (auto *Load = dyn_cast<LoadInst>(Inst))
    Result = load(PA->getPointsTo(Load->getPointerOperand()), *In);
  else if (auto *Phi = dyn_cast<PHINode>(Inst))
    Result = eval(Phi, In);
  else if (auto *Op = dyn_cast<BinaryOperator>(Inst))
    Result = eval(Op, In);
  else if (auto *Cast = dyn_cast<CastInst>(Inst))
    Result = eval(Cast, In);
  else if (auto *Cmp = dyn_cast<ICmpInst>(Inst))
    Result = eval(Cmp, In);
  else if (auto *Select = dyn_cast<SelectInst>(Inst))
    Result = eval(Select, In);
  NOut[variable(Inst)] = Result;
}

} // namespace dataflow
