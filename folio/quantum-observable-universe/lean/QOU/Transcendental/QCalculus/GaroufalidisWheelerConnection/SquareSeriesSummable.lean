import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareCoeffSummable

/-!
# `GaroufalidisWheelerConnection`, step 29 of 109: `squareSeries_summable`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 squareSeries_summable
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

variable {r : ℂ}

/-- The series (203) converges for `‖ξ‖ < 1`. -/
theorem squareSeries_summable (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {y : ℂ} (hy : ‖y‖ < 1) :
    Summable fun k => squareCoeff r k * y ^ k := by
  refine Summable.of_norm_bounded (squareCoeff_summable hr0 hr) fun k => ?_
  rw [norm_mul, norm_pow]
  exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hy.le)

end QOU.QCalculus.GaroufalidisWheelerConnection
