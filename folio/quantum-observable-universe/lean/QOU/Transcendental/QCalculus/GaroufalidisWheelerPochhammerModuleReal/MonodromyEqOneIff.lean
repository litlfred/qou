import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.MonodromyEq

/-!
# `GaroufalidisWheelerPochhammerModuleReal`, step 4 of 8: `monodromy_eq_one_iff`

Split from `QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaroufalidisWheelerPochhammerModuleReal.lean`.

Archimedean step: T1 monodromy_eq_one_iff
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- **The `M = (1)` clause of Theorem 1.5 is the Jacobi triple product**, pointwise on
`θ(t; q) ≠ 0`. -/
theorem monodromy_eq_one_iff {t q : ℂ} (hθ : jacobiTheta t q ≠ 0) :
    monodromy t q = 1 ↔
      jacobiTheta t q = qPochInf (q * t) q * qPochInf t⁻¹ q * qPochInf q q :=
  monodromyAlg_eq_one_iff qPochInf jacobiTheta hθ

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
