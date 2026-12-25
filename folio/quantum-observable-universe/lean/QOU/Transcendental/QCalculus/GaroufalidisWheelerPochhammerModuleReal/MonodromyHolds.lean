import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic
import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.F0EqG1OfJTP

/-!
# `GaroufalidisWheelerPochhammerModuleReal`: the monodromy clause, unconditionally

`monodromy_of_JTP` applied to the proved Jacobi triple product.

Archimedean step: T2 gwTheorem15Monodromy
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

/-- **Theorem 1.5 of Garoufalidis–Wheeler, monodromy part**: `M = (1)` wherever `θ(t;q) ≠ 0`.
Cited result: modularqholonomicmodules#theorem:1.5 (monodromy part) -/
theorem gwTheorem15Monodromy : GWTheorem15Monodromy :=
  monodromy_of_JTP MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
