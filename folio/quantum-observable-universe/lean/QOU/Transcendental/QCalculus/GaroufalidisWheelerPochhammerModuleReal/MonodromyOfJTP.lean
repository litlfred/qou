import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.MonodromyEqOneIff

/-!
# `GaroufalidisWheelerPochhammerModuleReal`, step 5 of 8: `monodromy_of_JTP`

Split from `QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaroufalidisWheelerPochhammerModuleReal.lean`.

Archimedean step: T1 monodromy_of_JTP
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- The `M = (1)` clause of Theorem 1.5, on the locus where the fundamental solutions are
invertible. Cited result: modularqholonomicmodules#theorem:1.5 (monodromy part) -/
def GWTheorem15Monodromy : Prop :=
  ∀ t q : ℂ, t ≠ 0 → q ≠ 0 → ‖q‖ < 1 → jacobiTheta t q ≠ 0 → monodromy t q = 1

theorem monodromy_of_JTP (h : JacobiTripleProduct) : GWTheorem15Monodromy :=
  fun t q ht hq0 hq hθ => (monodromy_eq_one_iff hθ).mpr (h t q ht hq0 hq)

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
