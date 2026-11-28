#include "DivZeroAnalysis.h"
#include "Utils.h"
#include "llvm/ADT/STLExtras.h"

namespace dataflow {
namespace {

void join(Memory &Result, const Memory &Incoming) {
  for (const auto &Entry : Incoming) {
    Domain &Current = Result[Entry.first];
    Current = Domain::join(Current, Entry.second);
  }
}

bool containsAllFacts(const Memory &Left, const Memory &Right) {
  for (const auto &Entry : Left) {
    auto Match = Right.find(Entry.first);
    Domain Other = Match == Right.end() ? Domain() : Match->second;
    if (!Domain::equal(Entry.second, Other))
      return false;
  }
  return true;
}

bool equal(const Memory &Left, const Memory &Right) {
  return containsAllFacts(Left, Right) && containsAllFacts(Right, Left);
}

} // namespace

void DivZeroAnalysis::flowIn(Instruction *Inst, Memory *InMem) {
  InMem->clear();
  if (auto *Previous = Inst->getPrevNode()) {
    *InMem = *OutMap[Previous];
    return;
  }

  for (auto *Predecessor : predecessors(Inst->getParent()))
    join(*InMem, *OutMap[Predecessor->getTerminator()]);
}

void DivZeroAnalysis::flowOut(Instruction *Inst, Memory *Pre, Memory *Post,
                              SetVector<Instruction *> &WorkSet) {
  if (equal(*Pre, *Post))
    return;

  Pre->swap(*Post);
  if (auto *Next = Inst->getNextNode()) {
    WorkSet.insert(Next);
    return;
  }

  for (auto *Successor : successors(Inst->getParent()))
    WorkSet.insert(&Successor->front());
}

void DivZeroAnalysis::doAnalysis(Function &F, PointerAnalysis *PA) {
  if (F.empty())
    return;

  SetVector<Instruction *> WorkSet;
  SetVector<Value *> PointerSet;
  Memory Arguments;
  for (Argument &Arg : F.args()) {
    if (Arg.getType()->isIntegerTy())
      Arguments[variable(&Arg)] = Domain::MaybeZero;
  }

  for (BasicBlock &Block : llvm::reverse(F)) {
    for (Instruction &Inst : llvm::reverse(Block)) {
      WorkSet.insert(&Inst);
      if (Inst.getType()->isPointerTy())
        PointerSet.insert(&Inst);
    }
  }

  Instruction *Entry = &F.getEntryBlock().front();
  while (!WorkSet.empty()) {
    Instruction *Inst = WorkSet.pop_back_val();
    Memory *In = InMap[Inst];
    flowIn(Inst, In);
    if (Inst == Entry)
      join(*In, Arguments);

    Memory Out = *In;
    transfer(Inst, In, Out, PA, PointerSet);
    flowOut(Inst, OutMap[Inst], &Out, WorkSet);
  }
}

} // namespace dataflow
