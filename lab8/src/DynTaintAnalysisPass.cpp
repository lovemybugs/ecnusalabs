#include "Instrument.h"
#include "Utils.h"

using namespace llvm;

namespace instrument {

const auto PASS_NAME = "DynTaintAnalysisPass";
const auto PASS_DESC = "dyntaint-pass";

void setTaintSource(Instruction &I);
void setTaintSink(Instruction &I);
void setTaintPropagation(Instruction &I);

/**
 * @brief Instruments given function for dynamic analysis.
 *
 * @param F Function to be instrumented.
 * @return true indicates that function has been modified.
 */
bool Instrument::runOnFunction(Function &F) {
	Module *M = F.getParent();
	outs() << "Running TaintPass on module: " << M->getName() << "\n";

	for (inst_iterator Iter = inst_begin(F), E = inst_end(F); Iter != E;) {
		// Advance before the instrumentation can insert calls after Inst.
		Instruction &Inst = *Iter++;

		if (isa<CallInst>(&Inst)) {
			setTaintSource(Inst);
			setTaintSink(Inst);
			setTaintPropagation(Inst);
			continue;
		}

		std::string ResultString = variable(&Inst);
		std::string FirstOperandString;
		std::string SecondOperandString;
		getOperandsString(Inst, FirstOperandString, SecondOperandString);

		if (isa<BinaryOperator>(&Inst)) {
			instrumentBinaryOperator(Inst, ResultString, FirstOperandString,
			                         SecondOperandString);
		} else if (isa<LoadInst>(&Inst)) {
			instrumentLoad(Inst, ResultString, FirstOperandString);
		} else if (isa<StoreInst>(&Inst)) {
			instrumentStore(Inst, SecondOperandString, FirstOperandString);
		} else if (isa<GetElementPtrInst>(&Inst)) {
			instrumentGEP(Inst, ResultString, FirstOperandString);
		} else if (isa<TruncInst>(&Inst)) {
			instrumentTrunc(Inst, ResultString, FirstOperandString);
		}
	}
	return true;
}


/**
 * @brief For function scanf() and getchar(), set taint source.
 *
 * @param I Instruction to be instrumented.
 */
void setTaintSource(Instruction &I) {
	auto &Call = cast<CallInst>(I);
	Function *Callee = Call.getCalledFunction();
	if (!Callee || Call.isMustTailCall())
		return;

	StringRef Name = Callee->getName();
	if (Name == "getchar") {
		instrumentTaintSourceVal(I, variable(&I));
	} else if (Name == "scanf" || Name == "__isoc99_scanf" ||
	           Name == "__isoc23_scanf") {
		// Skip the format string and mark each output buffer.
		for (unsigned Index = 1; Index < Call.getNumArgOperands(); ++Index) {
			Value *Output = Call.getArgOperand(Index);
			if (Output->getType()->isPointerTy())
				instrumentTaintSourcePtrVal(I, Output, variable(Output));
		}
	}
}


/**
 * @brief For functioin system() and check_secret(), check wether the parameter is tainted
 *
 * @param I Instruction to be instrumented.
 */
void setTaintSink(Instruction &I){
	CallInst * call = dyn_cast<CallInst>(&I);
	Function *calledFunc = call->getCalledFunction();

	if (!calledFunc || call->getNumArgOperands() == 0)
		return;

	if (calledFunc->getName() == "system" &&
	    call->getArgOperand(0)->getType()->isPointerTy()) {
		Value *para = call->getArgOperand(0);
		instrumentTaintSinkPtrVal(I,para,variable(para));
	}
	if (calledFunc->getName().contains("check_secret")) {
		Value *para = call->getArgOperand(0);
		instrumentTaintSinkVal(I,variable(para));
	}
}


/**
 * @brief For function strcat(), propagate the taint from src to dest
 *
 * @param I Instruction to be instrumented.
 */
void setTaintPropagation(Instruction &I){
	CallInst * call = dyn_cast<CallInst>(&I);
	Function *calledFunc = call->getCalledFunction();
	
	if (calledFunc && calledFunc->getName() == "strcat" &&
	    call->getNumArgOperands() == 2 && !call->isMustTailCall()) {
		Value *dest = call->getArgOperand(0);
		Value *src = call->getArgOperand(1);
		
		instrumentForStrcat(I, dest, src,variable(dest),variable(src)); 
	}
}


char Instrument::ID = 1;
static RegisterPass<Instrument> X(PASS_NAME, PASS_NAME, false, false);

} // namespace instrument
