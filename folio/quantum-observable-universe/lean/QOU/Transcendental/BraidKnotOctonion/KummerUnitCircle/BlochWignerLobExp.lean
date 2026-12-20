import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.LobAddTwoLob
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# `KummerUnitCircle`, step 8 of 9: `blochWigner_lob_exp`

Split from `QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 blochWigner_lob_exp
-/


namespace QOU.Knot.Kummer

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky


/-- **KUMMER'S IDENTITY ON THE UNIT CIRCLE.**

For `θ ∈ (0, π)`, the Bloch–Wigner Λ-sum at `z = e^{iθ}` is `Cl₂(θ)`.

The tetrahedron is *isosceles* — angles `(θ, (π−θ)/2, (π−θ)/2)` — and the
identity is exactly Clausen duplication.

⚠ This is the Λ-side only, and only on `|z| = 1`.  It makes no claim about
`Im Li₂` — for that, and for the two halves combined, see
`QOU/Knot/KummerDilogHalf.lean`.  Neither reaches the 5₂ shape, which has
`|y₁| = 1.52`. -/
theorem blochWigner_lob_exp {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π) :
    BlochWigner_lob (Complex.exp ((θ : ℂ) * Complex.I)) = Cl_2 θ := by
  unfold BlochWigner_lob
  rw [tetAngle₁_exp h0 h1, tetAngle₂_exp h0 h1, tetAngle₃_exp h0 h1]
  have := Lob_add_two_Lob θ
  linarith


end QOU.Knot.Kummer
