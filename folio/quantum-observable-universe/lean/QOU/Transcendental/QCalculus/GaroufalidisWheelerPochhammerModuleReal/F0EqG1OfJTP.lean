import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal.JTPOfMonodromy

/-!
# `GaroufalidisWheelerPochhammerModuleReal`, step 7 of 8: `f0_eq_g1_of_JTP`

Split from `QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaroufalidisWheelerPochhammerModuleReal.lean`.

Archimedean step: T3 f0_eq_g1_of_JTP
-/

set_option autoImplicit false
namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

open MathlibExt.QPochhammerTheta Complex

/-- With `M = 1` the two fundamental solutions coincide, `U = V`, wherever `g⁽¹⁾ ≠ 0`. -/
theorem f0_eq_g1_of_JTP (h : JacobiTripleProduct) {t q : ℂ} (ht : t ≠ 0) (hq0 : q ≠ 0)
    (hq : ‖q‖ < 1) (hθ : jacobiTheta t q ≠ 0) (hg : g1 t q ≠ 0) : f0 t q = g1 t q :=
  by
  have hP : qPochInf t⁻¹ q * qPochInf q q ≠ 0 := by
    intro h0
    exact hg (by simp [g1, g1Alg, Ring.inverse_eq_inv', h0])
  refine f0Alg_eq_g1Alg qPochInf jacobiTheta ?_ ?_
  · simpa only [Ring.inverse_eq_inv'] using hP.isUnit
  · simpa only [Ring.inverse_eq_inv'] using h t q ht hq0 hq

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
