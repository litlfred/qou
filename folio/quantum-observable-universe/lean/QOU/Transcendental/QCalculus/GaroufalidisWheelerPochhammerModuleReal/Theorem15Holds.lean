import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.MonodromyHolds
import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.OmegaSModularHolds

/-!
# Garoufalidis–Wheeler, Theorem 1.5, with no hypothesis left

The monodromy clause is the Jacobi triple product; the cocycle clause is the analytic continuation of
Faddeev's quantum dilogarithm.

-- Source: Garoufalidis–Wheeler, *Modular q-holonomic modules*, Theorem 1.5, proof §4.1.

Archimedean step: T1 `gwTheorem15`
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

/-- **Theorem 1.5** of Garoufalidis–Wheeler: the monodromy is `1`, and the cocycle at `S` extends to
the cut plane.
Cited result: modularqholonomicmodules#theorem:1.5 -/
theorem gwTheorem15 : GWTheorem15 :=
  ⟨gwTheorem15Monodromy, omegaSModular_holds⟩

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
