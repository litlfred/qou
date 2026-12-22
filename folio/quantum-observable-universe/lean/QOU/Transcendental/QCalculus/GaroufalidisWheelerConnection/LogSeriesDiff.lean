import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.GaussDifferentiable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelCoeffBound

/-!
# `GaroufalidisWheelerConnection`, step 98 of 109: `logSeries_diff`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 logSeries_diff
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

/-- `logSeries` is entire. -/
theorem logSeries_diff (hr0 : r ≠ 0) (hr : ‖r‖ < 1) : Differentiable ℂ (logSeries r) := by
  obtain ⟨C, h0, hC⟩ := kernelCoeff_bound hr
  refine gauss_differentiable (norm_pos_iff.2 hr0) hr h0 one_le_two fun k => ?_
  refine le_trans ?_ (hC k)
  unfold kernelCoeff
  rw [show 2 * (k : ℤ) ^ 2 + 2 * k = (2 * k ^ 2 + 2 * k : ℕ) by push_cast; ring, zpow_natCast]
  simp only [norm_mul, norm_pow]
  gcongr ?_ * _
  exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one (norm_nonneg _) hr.le (by nlinarith)) (by positivity)

end QOU.QCalculus.GaroufalidisWheelerConnection
