import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.SinTetAnglePosX
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `IdealTetLawOfSines`, step 6 of 8: `norm_eq_sin_div_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_eq_sin_div_sin
-/

namespace QOU.Knot.IdealTet
open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
variable {z : ℂ}

/-! ### The law of sines -/

/-- **THE LAW OF SINES FOR AN IDEAL TETRAHEDRON.**

For `Im z > 0`,

    `‖z‖ = sin θ₂ / sin θ₃`

with `θ₂ = arg(1/(1−z))`, `θ₃ = arg(1 − 1/z)`.

This is what makes the radial reduction of Kummer's identity work: along a ray of
constant `arg z`, it is exactly the condition under which the Λ-side and the
dilogarithm side have the same derivative. -/
theorem norm_eq_sin_div_sin (hz : 0 < z.im) :
    ‖z‖ = Real.sin (tetAngle₂ z) / Real.sin (tetAngle₃ z) := by
  have hz0 : z ≠ 0 := QOU.Core.PositiveImaginaryPart.ne_zero_of_map_pos Complex.imAddGroupHom hz
  have h1z : (1 : ℂ) - z ≠ 0 := QOU.Core.PositiveImaginaryPart.one_sub_ne_zero_of_map_pos Complex.imAddGroupHom Complex.one_im hz
  have hnz : ‖z‖ ≠ 0 := norm_ne_zero_iff.mpr hz0
  have hn1 : ‖(1 : ℂ) - z‖ ≠ 0 := norm_ne_zero_iff.mpr h1z
  have him : z.im ≠ 0 := ne_of_gt hz
  rw [sin_tetAngle₂ hz, sin_tetAngle₃ hz]
  field_simp
end QOU.Knot.IdealTet
