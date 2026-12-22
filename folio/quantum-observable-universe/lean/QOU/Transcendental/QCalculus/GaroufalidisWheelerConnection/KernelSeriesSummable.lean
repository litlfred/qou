import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.GaussGrowth
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelCoeffBound

/-!
# `GaroufalidisWheelerConnection`, step 17 of 111: `kernelSeries_summable`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelSeries_summable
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

/-- `kernelSeries` converges for every `ξ`. -/
theorem kernelSeries_summable (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (y : ℂ) : Summable fun k => kernelCoeff r k * y ^ k := by
  obtain ⟨C, h0, hC⟩ := kernelCoeff_bound hr
  obtain ⟨D, -, hD⟩ := gauss_growth (R := max 1 ‖y‖) (norm_pos_iff.2 hr0) hr h0 one_le_two (le_max_left _ _)
  exact (hD _ hC 0 y (by simp)).1.of_norm

end QOU.QCalculus.GaroufalidisWheelerConnection
