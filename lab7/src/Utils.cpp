#include "Utils.h"
#include "DivZeroAnalysis.h"
#include "Domain.h"

const char *WHITESPACES = " \t\n\r";
const size_t VARIABLE_PADDED_LEN = 8;

namespace dataflow {

std::string variable(const Value *Val) {
  std::string Code;
  raw_string_ostream SS(Code);
  if (Val->getType()->isVoidTy())
    Val->print(SS);
  else
    Val->printAsOperand(SS, false);
  SS.flush();
  Code.erase(0, Code.find_first_not_of(WHITESPACES));
  if (Code.size() < VARIABLE_PADDED_LEN)
    Code.append(VARIABLE_PADDED_LEN - Code.size(), ' ');
  return Code;
}

std::string address(const Value *Val) {
  std::string Code;
  raw_string_ostream SS(Code);
  Val->print(SS);
  SS.flush();
  Code.erase(0, Code.find_first_not_of(WHITESPACES));
  Code = "@(" + Code + ")";
  return Code;
}

Domain::Element extractFromValue(const Value *Val) {
  if (isa<UndefValue>(Val)) {
    return Domain::MaybeZero;
  } else if (auto ConstVal = dyn_cast<ConstantInt>(Val)) {
    return ConstVal->isZero() ? Domain::Zero : Domain::NonZero;
  }
  if (isa<Constant>(Val) && Val->getType()->isIntegerTy())
    return Domain::MaybeZero;
  return Domain::Uninit;
}

Domain getOrExtract(const Memory *Mem, const Value *Val) {
  auto It = Mem->find(variable(Val));
  return It == Mem->end() ? Domain(extractFromValue(Val)) : It->second;
}

void printMemory(const Memory *Mem) {
  for (auto Iter = Mem->begin(), End = Mem->end(); Iter != End; ++Iter) {
    errs() << "    [ " << Iter->first << " |-> " << Iter->second << " ]\n";
  }
  if (Mem->empty()) {
    errs() << "\n";
  }
}

void printInstructionTransfer(Instruction *Inst, const Memory *InMem,
                              const Memory *OutMem) {
  auto InState = getOrExtract(InMem, Inst);
  auto OutState = getOrExtract(OutMem, Inst);

  errs() << variable(Inst) << ":\t[ " << InState << " --> " << OutState
         << " ]\n";
}

void printMap(Function &F, ValueMap<Instruction *, Memory *> &InMap,
              ValueMap<Instruction *, Memory *> &OutMap) {
  errs() << "Dataflow Analysis Results:\n";
  for (inst_iterator Iter = inst_begin(F), E = inst_end(F); Iter != E; ++Iter) {
    auto Inst = &(*Iter);
    errs() << "Instruction: " << *Inst << "\n";
    errs() << "In set: \n";
    auto InMem = InMap[Inst];
    printMemory(InMem);
    errs() << "Out set: \n";
    auto OutMem = OutMap[Inst];
    printMemory(OutMem);
    errs() << "\n";
  }
}

} // namespace dataflow
