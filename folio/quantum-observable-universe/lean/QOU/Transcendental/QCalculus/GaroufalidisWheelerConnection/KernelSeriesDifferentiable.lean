import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.GaussDifferentiable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelCoeffBound

/-!
# `GaroufalidisWheelerConnection`, step 18 of 111: `kernelSeries_differentiable`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 kernelSeries_differentiable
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

/-- `kernelSeries` is entire. -/
theorem kernelSeries_differentiable (hr0 : r ≠ 0) (hr : ‖r‖ < 1) : Differentiable ℂ (kernelSeries r) := by
  obtain ⟨C, h0, hC⟩ := kernelCoeff_bound hr
  exact gauss_differentiable (norm_pos_iff.2 hr0) hr h0 one_le_two hC

end QOU.QCalculus.GaroufalidisWheelerConnection
