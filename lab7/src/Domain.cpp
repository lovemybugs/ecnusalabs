#include "Domain.h"

//===----------------------------------------------------------------------===//
// Abstract Domain Implementation
//===----------------------------------------------------------------------===//

namespace dataflow {

Domain::Domain() { Value = Uninit; }
Domain::Domain(Element V) { Value = V; }

Domain Domain::add(Domain E1, Domain E2) {
  if (E1.Value == Uninit || E2.Value == Uninit)
    return Uninit;
  if (E1.Value == Zero)
    return E2;
  if (E2.Value == Zero)
    return E1;
  return MaybeZero;
}

Domain Domain::sub(Domain E1, Domain E2) {
  // Negation preserves whether the right operand is zero.
  return add(E1, E2);
}

Domain Domain::mul(Domain E1, Domain E2) {
  if (E1.Value == Uninit || E2.Value == Uninit)
    return Uninit;
  if (E1.Value == Zero || E2.Value == Zero)
    return Zero;
  if (E1.Value == NonZero && E2.Value == NonZero)
    return NonZero;
  return MaybeZero;
}

Domain Domain::div(Domain E1, Domain E2) {
  if (E1.Value == Uninit || E2.Value == Uninit || E2.Value == Zero)
    return Uninit;
  if (E1.Value == Zero)
    return Zero;
  return MaybeZero;
}

Domain Domain::join(Domain E1, Domain E2) {
  if (E1.Value == Uninit)
    return E2;
  if (E2.Value == Uninit || equal(E1, E2))
    return E1;
  return MaybeZero;
}

bool Domain::equal(Domain E1, Domain E2) { return E1.Value == E2.Value; }

void Domain::print(raw_ostream &O) {
  switch (Value) {
  case Uninit:
    O << "Uninit   ";
    break;
  case NonZero:
    O << "NonZero  ";
    break;
  case Zero:
    O << "Zero     ";
    break;
  case MaybeZero:
    O << "MaybeZero";
    break;
  }
}

raw_ostream &operator<<(raw_ostream &O, Domain V) {
  V.print(O);
  return O;
}

}; // namespace dataflow
