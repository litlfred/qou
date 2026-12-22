import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct

/-!
# `GaroufalidisWheelerConnection`, step 88 of 109: `theta_diff`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 theta_diff
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {q : ℂ}

/-- The theta function of a nowhere vanishing entire function is entire. -/
theorem theta_diff (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {α : ℂ → ℂ} (hα : Differentiable ℂ α)
    (h0 : ∀ w, α w ≠ 0) : Differentiable ℂ fun w => jacobiTheta (α w) q := by
  have hP := MathlibExt.QGamma.differentiable_pochInf hq
  have h1 : Differentiable ℂ fun w => (α w)⁻¹ := fun w => (hα w).inv (h0 w)
  simp only [fun w => theta_product hq0 hq (h0 w)]
  exact ((hP.comp (hα.const_mul q)).mul (hP.comp h1)).mul_const _

end QOU.QCalculus.GaroufalidisWheelerConnection
