import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `IdealTetLawOfSines`, step 2 of 8: `sin_tetAngle₂`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_tetAngle₂
-/

namespace QOU.Knot.IdealTet
open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
variable {z : ℂ}

/-! ### The two sines -/

/-- `sin θ₂ = Im z / ‖1 − z‖`. -/
theorem sin_tetAngle₂ (hz : 0 < z.im) :
    Real.sin (tetAngle₂ z) = z.im / ‖1 - z‖ := by
  have h1z : (1 : ℂ) - z ≠ 0 := QOU.Core.PositiveImaginaryPart.one_sub_ne_zero_of_map_pos Complex.imAddGroupHom Complex.one_im hz
  have hn : ‖(1 : ℂ) - z‖ ≠ 0 := norm_ne_zero_iff.mpr h1z
  unfold tetAngle₂
  rw [Complex.sin_arg, one_div, Complex.inv_im, norm_inv]
  rw [Complex.normSq_eq_norm_sq]
  field_simp
  simp
end QOU.Knot.IdealTet
