import QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines.NormEqSinDivSin
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `IdealTetLawOfSines`, step 7 of 8: `sin_tetAngle₂_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetLawOfSines` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_tetAngle₂_eq
-/

namespace QOU.Knot.IdealTet
open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
variable {z : ℂ}

/-- The same, in the product form the derivative computation actually consumes:
`sin θ₂ = ‖z‖ · sin θ₃`. -/
theorem sin_tetAngle₂_eq (hz : 0 < z.im) :
    Real.sin (tetAngle₂ z) = ‖z‖ * Real.sin (tetAngle₃ z) := by
  have h3 := sin_tetAngle₃_pos hz
  rw [norm_eq_sin_div_sin hz]
  field_simp
end QOU.Knot.IdealTet
