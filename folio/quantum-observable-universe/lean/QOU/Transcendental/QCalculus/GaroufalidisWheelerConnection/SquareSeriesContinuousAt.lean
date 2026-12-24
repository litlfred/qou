import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SquareCoeffSummable

/-!
# `GaroufalidisWheelerConnection`, step 30 of 111: `squareSeries_continuousAt`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 squareSeries_continuousAt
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

/-- The series (203) is continuous at the origin. -/
theorem squareSeries_continuousAt (hr0 : r ≠ 0) (hr : ‖r‖ < 1) : ContinuousAt (squareSeries r) 0 := by
  refine ((Complex.differentiableOn_tsum_of_summable_norm (squareCoeff_summable hr0 hr)
    (F := fun k y => squareCoeff r k * y ^ k) (U := Metric.ball 0 1)
    (fun k => by fun_prop) Metric.isOpen_ball fun k w hw => ?_).differentiableAt
    (Metric.isOpen_ball.mem_nhds (by simp))).continuousAt
  rw [norm_mul, norm_pow]
  exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (mem_ball_zero_iff.1 hw).le)

end QOU.QCalculus.GaroufalidisWheelerConnection
