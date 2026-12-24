import QOU.Transcendental.MassTheory.BlochWignerSymmetry.ArgConjOfImNeZero
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import QOU.Core.IdealTetrahedronShapeCycle

/-!
# `BlochWignerSymmetry`, step 3 of 4: `BlochWigner_lob_conj`

Split from `QOU.Transcendental.MassTheory.BlochWignerSymmetry` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 BlochWigner_lob_conj
-/


namespace QOU.Archimedean

open _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky
open Complex


/-- **`D` is odd under conjugation**: `D(z̄) = −D(z)` for `z` off the real axis.

Conjugation commutes with all three Möbius maps (`1 − z̄ = conj (1 − z)`,
`1/(1 − z̄) = conj (1/(1 − z))`, `1 − 1/z̄ = conj (1 − 1/z)`), because they have
*real* coefficients. So each angle is negated in place and `Λ` is odd.

This is the formal content of the remark in `FiveTwoOhtsukiBridge` that the
conjugation half of the two-cubic reconciliation is `D(z̄) = −D(z)`. -/
theorem BlochWigner_lob_conj {z : ℂ} (hz : z.im ≠ 0) :
    BlochWigner_lob ((starRingEnd ℂ) z) = -BlochWigner_lob z := by
  have h1z : ((1 : ℂ) - z).im ≠ 0 := by simpa using hz
  have h2 : ((1 : ℂ) / (1 - z)).im ≠ 0 := one_div_im_ne_zero h1z
  have h3 : ((1 : ℂ) - 1 / z).im ≠ 0 := by simpa using one_div_im_ne_zero hz
  have c1 : (1 : ℂ) - (starRingEnd ℂ) z = (starRingEnd ℂ) (1 - z) := by simp
  have c2 : (1 : ℂ) / ((starRingEnd ℂ) (1 - z)) = (starRingEnd ℂ) (1 / (1 - z)) := by simp
  have c3 : (1 : ℂ) - 1 / ((starRingEnd ℂ) z) = (starRingEnd ℂ) (1 - 1 / z) := by simp
  unfold BlochWigner_lob tetAngle₁ tetAngle₂ tetAngle₃
  rw [c1, c2, c3, arg_conj_of_im_ne_zero hz, arg_conj_of_im_ne_zero h2,
    arg_conj_of_im_ne_zero h3, Lob_neg, Lob_neg, Lob_neg]
  ring


end QOU.Archimedean
