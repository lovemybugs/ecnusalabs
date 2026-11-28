/**
 * @file Transfer.cpp
 * @brief Evaluating instruction using abstract states.
 */

#include "DivZeroAnalysis.h"
#include "Utils.h"

#include <memory>

namespace dataflow {

// Memory maps share these values. Transfer and join replace pointers without
// mutating the domains they point to.
Domain *domainValue(Domain::Element Value) {
  static Domain Values[] = {Domain::Uninit, Domain::NonZero, Domain::Zero,
                            Domain::MaybeZero};
  return &Values[Value];
}

Domain *lookupDomain(const Memory *Mem, const Value *Val) {
  if (isa<Constant>(Val))
    return domainValue(extractFromValue(Val));

  auto It = Mem->find(variable(Val));
  if (It != Mem->end())
    return It->second;

  return domainValue(isa<Argument>(Val) ? Domain::MaybeZero : Domain::Uninit);
}

/**
 * @brief Is given instruction a user input?
 *
 * @param Inst Instruction to check.
 * @return true if it is a user input, false otherwise.
 */
bool isInput(Instruction *Inst) {
  if (auto Call = dyn_cast<CallInst>(Inst)) {
    if (auto Fun = Call->getCalledFunction()) {
      return (Fun->getName().equals("getchar") ||
              Fun->getName().equals("fgetc"));
    }
  }
  return false;
}

/**
 * @brief Evaluate PHINode to get its Domain.
 *
 * @param Phi PHINode to evaluate.
 * @param InMem InMemory of PHINode.
 * @return Domain of PHINode.
 */
Domain *eval(PHINode *Phi, const Memory *InMem) {
  auto *Joined = domainValue(Domain::Uninit);
  for (Value *Incoming : Phi->incoming_values()) {
    std::unique_ptr<Domain> Result(
        Domain::join(Joined, lookupDomain(InMem, Incoming)));
    Joined = domainValue(Result->Value);
  }
  return Joined;
}

/**
 * @brief Evaluate +, -, * and / BinaryOperator instructions
 * using Domain of its operands and return Domain of result.
 *
 * @param BinOp BinaryOperator to evaluate.
 * @param InMem InMemory of BinOp.
 * @return Domain of BinOp.
 */
Domain *eval(BinaryOperator *BinOp, const Memory *InMem) {
  auto *Left = lookupDomain(InMem, BinOp->getOperand(0));
  auto *Right = lookupDomain(InMem, BinOp->getOperand(1));
  std::unique_ptr<Domain> Result;

  switch (BinOp->getOpcode()) {
  case Instruction::Add:
    Result.reset(Domain::add(Left, Right));
    break;
  case Instruction::Sub:
    Result.reset(Domain::sub(Left, Right));
    break;
  case Instruction::Mul:
    Result.reset(Domain::mul(Left, Right));
    break;
  case Instruction::SDiv:
  case Instruction::UDiv:
    Result.reset(Domain::div(Left, Right));
    break;
  default:
    return nullptr;
  }
  return domainValue(Result->Value);
}

/**
 * @brief Evaluate Cast instructions.
 *
 * @param Cast Cast instruction to evaluate.
 * @param InMem InMemory of Cast.
 * @return Domain of Cast.
 */
Domain *eval(CastInst *Cast, const Memory *InMem) {
  auto *Operand = Cast->getOperand(0);
  switch (Cast->getOpcode()) {
  case Instruction::ZExt:
  case Instruction::SExt:
    return lookupDomain(InMem, Operand);
  case Instruction::Trunc: {
    if (auto *Constant = dyn_cast<ConstantInt>(Operand)) {
      auto Width = Cast->getType()->getIntegerBitWidth();
      return domainValue(Constant->getValue().trunc(Width).isZero()
                             ? Domain::Zero
                             : Domain::NonZero);
    }
    auto *Input = lookupDomain(InMem, Operand);
    return Input->Value == Domain::NonZero ? domainValue(Domain::MaybeZero)
                                           : Input;
  }
  default:
    return nullptr;
  }
}

/**
 * @brief Evaluate ==, !=, <, <=, >=, and > Comparision operators using
 * Domain of its operands to compute Domain of result.
 *
 * @param Cmp Comparision instruction to evaluate.
 * @param InMem InMemory of Cmp.
 * @return Domain of Cmp.
 */
Domain *eval(CmpInst *Cmp, const Memory *InMem) {
  auto *LHS = Cmp->getOperand(0);
  auto *RHS = Cmp->getOperand(1);
  if (!LHS->getType()->isIntegerTy())
    return nullptr;

  auto Left = lookupDomain(InMem, LHS)->Value;
  auto Right = lookupDomain(InMem, RHS)->Value;
  if (Left == Domain::Uninit || Right == Domain::Uninit)
    return domainValue(Domain::Uninit);

  if ((LHS == RHS && !isa<UndefValue>(LHS)) ||
      (Left == Domain::Zero && Right == Domain::Zero))
    return domainValue(Cmp->isTrueWhenEqual() ? Domain::NonZero : Domain::Zero);

  auto Predicate = Cmp->getPredicate();
  if (Right == Domain::Zero) {
    std::swap(Left, Right);
    Predicate = Cmp->getSwappedPredicate();
  }

  if (Left == Domain::Zero && Right == Domain::NonZero) {
    switch (Predicate) {
    case CmpInst::ICMP_EQ:
    case CmpInst::ICMP_UGT:
    case CmpInst::ICMP_UGE:
      return domainValue(Domain::Zero);
    case CmpInst::ICMP_NE:
    case CmpInst::ICMP_ULT:
    case CmpInst::ICMP_ULE:
      return domainValue(Domain::NonZero);
    default:
      break;
    }
  }

  return domainValue(Domain::MaybeZero);
}

/**
 * @brief Main function of Transfer.cpp.
 *
 * @param Inst Instruction to evaluate.
 * @param In InMemory.
 * @param NOut OutMemory.
 */
void DivZeroAnalysis::transfer(Instruction *Inst, const Memory *In,
                               Memory &NOut) {
  NOut = *In;
  if (!Inst->getType()->isIntegerTy())
    return;

  Domain *Result = nullptr;
  if (isInput(Inst))
    Result = domainValue(Domain::MaybeZero);
  else if (auto *Phi = dyn_cast<PHINode>(Inst))
    Result = eval(Phi, In);
  else if (auto *BinOp = dyn_cast<BinaryOperator>(Inst))
    Result = eval(BinOp, In);
  else if (auto *Cast = dyn_cast<CastInst>(Inst))
    Result = eval(Cast, In);
  else if (auto *Cmp = dyn_cast<CmpInst>(Inst))
    Result = eval(Cmp, In);

  if (Result)
    NOut[variable(Inst)] = Result;
}

} // namespace dataflow
