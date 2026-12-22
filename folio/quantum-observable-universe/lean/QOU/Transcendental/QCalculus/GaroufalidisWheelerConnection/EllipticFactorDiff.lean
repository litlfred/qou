import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 89 of 109: `ellipticFactor_diff`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 ellipticFactor_diff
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

/-- `ellipticFactor` of a nowhere vanishing entire function is entire. -/
theorem ellipticFactor_diff (hq : ‖q‖ < 1) {α : ℂ → ℂ} (hα : Differentiable ℂ α)
    (h0 : ∀ w, α w ≠ 0) : Differentiable ℂ fun w => ellipticFactor q (α w) := by
  have hP := MathlibExt.QGamma.differentiable_pochInf hq
  have h1 : Differentiable ℂ fun w => (α w)⁻¹ := fun w => (hα w).inv (h0 w)
  exact (hP.comp hα).mul (hP.comp (h1.const_mul q))

end QOU.QCalculus.GaroufalidisWheelerConnection
