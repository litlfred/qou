import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.SinTetAngleX
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `IdealTetLawOfSines`, step 4 of 8: `sin_tetAngle₂_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_tetAngle₂_pos
-/

namespace QOU.Knot.IdealTet
open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
variable {z : ℂ}

/-! ### Positivity, so the ratio is safe -/

theorem sin_tetAngle₂_pos (hz : 0 < z.im) : 0 < Real.sin (tetAngle₂ z) := by
  rw [sin_tetAngle₂ hz]
  exact div_pos hz (norm_pos_iff.mpr (QOU.Core.PositiveImaginaryPart.one_sub_ne_zero_of_map_pos Complex.imAddGroupHom Complex.one_im hz))
end QOU.Knot.IdealTet
