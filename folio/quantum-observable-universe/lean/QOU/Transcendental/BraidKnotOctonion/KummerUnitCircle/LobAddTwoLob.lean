import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAngle₃Exp
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 7 of 9: `Lob_add_two_Lob`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Lob_add_two_Lob
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


/-! ### Kummer on the unit circle -/

/-- **The Λ-identity behind it**: `Λ(θ) + 2Λ((π−θ)/2) = Cl₂(θ)`.

Immediate from `Cl_2_duplication`, since `Λ(t) = Cl₂(2t)/2`:
`Cl₂(2θ)/2 + Cl₂(π−θ) = Cl₂(θ)` is the duplication formula halved. -/
theorem Lob_add_two_Lob (θ : ℝ) :
    Lob θ + 2 * Lob ((π - θ) / 2) = Cl_2 θ := by
  have hdup := Cl_2_duplication θ
  unfold Lob
  rw [show 2 * ((π - θ) / 2) = π - θ by ring]
  linarith


end QOU.Knot.Kummer
