import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.SinTetAngle
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `IdealTetLawOfSines`, step 3 of 8: `sin_tetAngle₃`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_tetAngle₃
-/

namespace QOU.Knot.IdealTet
open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
variable {z : ℂ}

/-- `sin θ₃ = Im z / (‖z‖ · ‖1 − z‖)`. -/
theorem sin_tetAngle₃ (hz : 0 < z.im) :
    Real.sin (tetAngle₃ z) = z.im / (‖z‖ * ‖1 - z‖) := by
  have hz0 : z ≠ 0 := QOU.Core.PositiveImaginaryPart.ne_zero_of_map_pos Complex.imAddGroupHom hz
  have h1z : (1 : ℂ) - z ≠ 0 := QOU.Core.PositiveImaginaryPart.one_sub_ne_zero_of_map_pos Complex.imAddGroupHom Complex.one_im hz
  have hnz : ‖z‖ ≠ 0 := norm_ne_zero_iff.mpr hz0
  have hn1 : ‖(1 : ℂ) - z‖ ≠ 0 := norm_ne_zero_iff.mpr h1z
  unfold tetAngle₃
  -- `1 - 1/z = (z - 1)/z`, whose imaginary part is `Im z / ‖z‖²`
  have him : ((1 : ℂ) - 1 / z).im = z.im / ‖z‖ ^ 2 := by
    rw [Complex.sub_im, Complex.one_im, one_div, Complex.inv_im,
      Complex.normSq_eq_norm_sq]
    ring
  have hnorm : ‖(1 : ℂ) - 1 / z‖ = ‖(1 : ℂ) - z‖ / ‖z‖ := by
    have hrw : (1 : ℂ) - 1 / z = -((1 - z) / z) := by field_simp; ring
    rw [hrw, norm_neg, norm_div]
  rw [Complex.sin_arg, him, hnorm]
  field_simp
end QOU.Knot.IdealTet
