import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.DVdyYpairFstEqZero

/-!
# `FiveTwoEnvelopeInstance`, step 23 of 61: `notCut_Ypair_fst`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 notCut_Ypair_fst
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### The conjugate branch, for free

`Ypair.2 = conj Ypair.1` (`Ypair_conj`), and on `|x| = 1` conjugation **swaps**
`x·y` with `y/x` (`one_sub_mul_conj` / `one_sub_div_conj`), so `argSum` merely
changes sign. The second branch therefore needs no regime analysis of its own —
which is the point: mirroring the inequalities branch-by-branch does **not**
work, because `Im(x·y)` for one branch pairs with `Im(y/x)` for the *other*
(Route 38 G14). -/

/-- The three `notCut` memberships, on the **closed** left endpoint. Off `φ = 0`
they are `VSide`'s; at `φ = 0` all three collapse to `y ∈ notCut`, because
`arcX 0 = 1`. `VSide` itself is unavailable there (`vSide_of_root` carries
`x.im ≠ 0`), which is why this is not just `vSide_Ypair_fst`. -/
theorem notCut_Ypair_fst {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < Real.pi) :
    (Ypair φ).1 ∈ notCut ∧ arcX φ * (Ypair φ).1 ∈ notCut
      ∧ (Ypair φ).1 / arcX φ ∈ notCut := by
  have hy : (Ypair φ).1 ∈ notCut := Or.inr (re_Ypair_lt_one
      (Real.cos_le_one φ) (realRootPath_pos φ) (Ypair_conj h) (Ypair_vieta φ).1).1
  rcases eq_or_lt_of_le (Real.sin_nonneg_of_nonneg_of_le_pi hlo hhi.le) with hs0 | hs0
  · have hφ : φ = 0 := eq_zero_of_sin_eq_zero hlo hhi hs0.symm
    subst hφ
    refine ⟨hy, ?_, ?_⟩ <;> simpa [arcX_zero] using hy
  · have hv := vSide_Ypair_fst (φ := φ) (ne_of_gt hs0)
    exact ⟨hv.hc₁, hv.hc₂, hv.hc₃⟩

end QOU.QBeta.FiveTwoDeformedSaddle
