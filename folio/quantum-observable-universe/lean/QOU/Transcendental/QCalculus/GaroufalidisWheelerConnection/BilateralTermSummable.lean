import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableQuadLin
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BilateralTermBound

/-!
# `GaroufalidisWheelerConnection`, step 69 of 109: `bilateralTerm_summable`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 bilateralTerm_summable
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

/-- `bilateralSum` converges absolutely. -/
theorem bilateralTerm_summable (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (m : ℤ) : Summable fun k => ‖bilateralTerm r m k‖ := by
  obtain ⟨C, h0, hC⟩ := bilateralTerm_bound hr
  exact Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (hC m)
    ((summable_quad_lin hr0 hr 4 (4 + 4 * m) 0 (by norm_num)).mul_left _)

end QOU.QCalculus.GaroufalidisWheelerConnection
