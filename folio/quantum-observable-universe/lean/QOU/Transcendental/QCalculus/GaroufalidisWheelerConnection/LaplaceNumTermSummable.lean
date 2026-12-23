import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceNumTermBound

/-!
# `GaroufalidisWheelerConnection`, step 82 of 111: `laplaceNumTerm_summable`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 laplaceNumTerm_summable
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

/-- `laplaceNum` converges. -/
theorem laplaceNumTerm_summable (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {x l : ℂ} (hx : x ≠ 0) (hl : l ≠ 0) :
    Summable (laplaceNumTerm r x l) := by
  obtain ⟨C, D, hC, hD, h⟩ := laplaceNumTerm_bound hr0 hr (R := 1 + ‖x‖ + ‖x⁻¹‖ + ‖l‖ + ‖l⁻¹‖)
    (by linarith [norm_nonneg x, norm_nonneg x⁻¹, norm_nonneg l, norm_nonneg l⁻¹])
  have := norm_nonneg x; have := norm_nonneg x⁻¹; have := norm_nonneg l; have := norm_nonneg l⁻¹
  exact Summable.of_norm_bounded ((summable_gauss_int (norm_pos_iff.2 hr0) hr hD).mul_left C)
    (h x l hx hl (by linarith) (by linarith) (by linarith) (by linarith))

end QOU.QCalculus.GaroufalidisWheelerConnection
