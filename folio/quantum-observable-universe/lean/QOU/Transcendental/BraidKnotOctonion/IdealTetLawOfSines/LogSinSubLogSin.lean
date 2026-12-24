import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.SinTetAngleEq
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `IdealTetLawOfSines`, step 8 of 8: `log_sin_sub_log_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_sin_sub_log_sin
-/

namespace QOU.Knot.IdealTet
open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
variable {z : ℂ}

/-- **The log form**, which is the shape the Λ-derivative produces:
`log(2 sin θ₃) − log(2 sin θ₂) = −log ‖z‖`.

This is precisely the identity that makes the two sides of Kummer agree along a
ray, so it is worth having stated separately. -/
theorem log_sin_sub_log_sin (hz : 0 < z.im) :
    Real.log (2 * Real.sin (tetAngle₃ z)) - Real.log (2 * Real.sin (tetAngle₂ z))
      = -Real.log ‖z‖ := by
  have h2 := sin_tetAngle₂_pos hz
  have h3 := sin_tetAngle₃_pos hz
  have hnz : (0 : ℝ) < ‖z‖ := norm_pos_iff.mpr (QOU.Core.PositiveImaginaryPart.ne_zero_of_map_pos Complex.imAddGroupHom hz)
  rw [sin_tetAngle₂_eq hz, show (2 : ℝ) * (‖z‖ * Real.sin (tetAngle₃ z))
      = ‖z‖ * (2 * Real.sin (tetAngle₃ z)) by ring,
    Real.log_mul (ne_of_gt hnz) (by positivity)]
  ring

end QOU.Knot.IdealTet
