/**
 * @file ChaoticIteration.cpp
 * @brief Chaotic Iteration Algorithm.
 */

#include "DivZeroAnalysis.h"

#include <memory>

namespace dataflow {

Domain *domainValue(Domain::Element Value);

/**
 * @brief Get predecessors of a given instruction in control-flow graph.
 *
 * @param Inst Instruction for which to get predecessors.
 * @return Vector of all predecessors of Inst.
 */
std::vector<Instruction *> getPredecessors(Instruction *Inst) {
  std::vector<Instruction *> Ret;
  auto Block = Inst->getParent();

  // Iterate through instructions in block in reverse order to find given
  // instruction.
  for (auto Iter = Block->rbegin(), End = Block->rend(); Iter != End; ++Iter) {
    if (&(*Iter) == Inst) {
      ++Iter;

      // If previous instruction exists in same block, add it to predecessors.
      if (Iter != End) {
        Ret.push_back(&(*Iter));
        return Ret;
      }

      // If instruction is first in its block, get last instruction from each
      // predecessor block.
      for (auto Pre = pred_begin(Block), BE = pred_end(Block); Pre != BE;
           ++Pre) {
        Ret.push_back(&(*((*Pre)->rbegin())));
      }
      return Ret;
    }
  }
  return Ret;
}

/**
 * @brief Get successors of a given instruction in control-flow graph.
 *
 * @param Inst Instruction for which to get successors.
 * @return Vector of all successors of Inst.
 */
std::vector<Instruction *> getSuccessors(Instruction *Inst) {
  std::vector<Instruction *> Ret;
  auto Block = Inst->getParent();

  // Iterate through instructions in block in reverse order to find given
  // instruction.
  for (auto Iter = Block->begin(), End = Block->end(); Iter != End; ++Iter) {
    if (&(*Iter) == Inst) {
      ++Iter;

      // If next instruction exists in same block, add it to successors.
      if (Iter != End) {
        Ret.push_back(&(*Iter));
        return Ret;
      }

      // If instruction is last in its block, get first instruction from each
      // successor block.
      for (auto Succ = succ_begin(Block), BS = succ_end(Block); Succ != BS;
           ++Succ) {
        Ret.push_back(&(*((*Succ)->begin())));
      }
      return Ret;
    }
  }
  return Ret;
}

static void mergeInto(Memory &Dest, const Memory &Source) {
  for (const auto &[Name, Value] : Source) {
    auto [Entry, Inserted] = Dest.try_emplace(Name, Value);
    if (!Inserted && !Domain::equal(*Entry->second, *Value)) {
      std::unique_ptr<Domain> Joined(Domain::join(Entry->second, Value));
      Entry->second = domainValue(Joined->Value);
    }
  }
}

/**
 * @brief Joins two Memory objects (Mem1 and Mem2), accounting for Domain
 * values.
 *
 * @param Mem1 1st memory.
 * @param Mem2 2nd memory.
 * @return Joined memory.
 */
Memory *join(Memory *Mem1, Memory *Mem2) {
  auto *Result = new Memory(*Mem1);
  mergeInto(*Result, *Mem2);
  return Result;
}

/**
 * @brief Computes input memory state for a given instruction.
 *
 * @param Inst Instruction for which to compute input memory state.
 * @param InMem Memory state that will be populated with joined state of
 * instruction's predecessors.
 */
void DivZeroAnalysis::flowIn(Instruction *Inst, Memory *InMem) {
  InMem->clear();
  for (auto *Pred : getPredecessors(Inst))
    mergeInto(*InMem, *OutMap[Pred]);
}

static bool agreesWith(const Memory &Left, const Memory &Right) {
  for (const auto &[Name, Value] : Left) {
    auto Other = Right.find(Name);
    auto *OtherValue = Other == Right.end() ? domainValue(Domain::Uninit)
                                          : Other->second;
    if (!Domain::equal(*Value, *OtherValue))
      return false;
  }
  return true;
}

/**
 * @brief Check if two memories (Mem1 and Mem2) are equal.
 *
 * @param Mem1 1st memory
 * @param Mem2 2nd memory
 * @return true if two memories are equal, false otherwise.
 */
bool equal(Memory *Mem1, Memory *Mem2) {
  return agreesWith(*Mem1, *Mem2) && agreesWith(*Mem2, *Mem1);
}

/**
 * @brief Computes output memory state for a given instruction.
 *
 * @param Inst Instruction for which to compute output memory state.
 * @param Pre Memory state before transfer function is applied.
 * @param Post Memory state after transfer function is applied.
 * @param WorkSet Set of instructions that need to be re-analyzed due to changes
 * in their input state.
 */
void DivZeroAnalysis::flowOut(Instruction *Inst, Memory *Pre, Memory *Post,
                              SetVector<Instruction *> &WorkSet) {
  std::unique_ptr<Memory> Joined(join(Pre, Post));
  bool Changed = !equal(Pre, Joined.get());
  *OutMap[Inst] = std::move(*Joined);
  if (Changed) {
    for (auto *Succ : getSuccessors(Inst))
      WorkSet.insert(Succ);
  }
}

/**
 * @brief Main function for ChaoticIteration.cpp.
 *
 * @param F Function on which to perform dataflow analysis.
 */
void DivZeroAnalysis::doAnalysis(Function &F) {
  SetVector<Instruction *> WorkSet;
  for (auto &Block : llvm::reverse(F)) {
    for (auto &Inst : llvm::reverse(Block))
      WorkSet.insert(&Inst);
  }

  while (!WorkSet.empty()) {
    auto *Inst = WorkSet.pop_back_val();
    auto *In = InMap[Inst];
    flowIn(Inst, In);

    Memory Out;
    transfer(Inst, In, Out);
    flowOut(Inst, OutMap[Inst], &Out, WorkSet);
  }
}

} // namespace dataflow
