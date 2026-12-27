import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.SinTetAnglePos
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `IdealTetLawOfSines`, step 5 of 8: `sin_tetAngle₃_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_tetAngle₃_pos
-/

namespace QOU.Knot.IdealTet
open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
variable {z : ℂ}

theorem sin_tetAngle₃_pos (hz : 0 < z.im) : 0 < Real.sin (tetAngle₃ z) := by
  rw [sin_tetAngle₃ hz]
  exact div_pos hz (mul_pos (norm_pos_iff.mpr (QOU.Core.PositiveImaginaryPart.ne_zero_of_map_pos Complex.imAddGroupHom hz))
    (norm_pos_iff.mpr (QOU.Core.PositiveImaginaryPart.one_sub_ne_zero_of_map_pos Complex.imAddGroupHom Complex.one_im hz)))
end QOU.Knot.IdealTet
