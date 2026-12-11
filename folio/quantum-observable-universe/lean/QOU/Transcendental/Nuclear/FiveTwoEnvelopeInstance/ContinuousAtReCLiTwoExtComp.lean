import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.EnvelopeSTotalConcrete

/-!
# `FiveTwoEnvelopeInstance`, step 44 of 61: `continuousAt_re_cLiTwoExt_comp`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 continuousAt_re_cLiTwoExt_comp
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ## `hcont`: the composition lemmas

`envelopeS` is `Re` of three copies of `deformedV`, and `deformedV` is three
`cLiTwoExt`s and one `log(−y)²`. Each of those is continuous along a continuous
path under one condition, and the conditions are exactly the two cases the cut
admits: **off** it, or **strictly inside** it.

That second case is what `continuousAt_re_cLiTwoExt` buys. Without it there would
be no `Icc 0 π` statement at all — at `φ = π` two of the nine `Li₂` arguments
land on `[1,∞)`. -/

/-- `Re ∘ cLiTwoExt ∘ g` is continuous at `φ` when `g φ` is off the cut, or is a
real number **strictly** greater than 1. The branch point `1` itself is in
neither case, and is not covered — deliberately, since `cLiTwoExt` is genuinely
singular in its derivative there. -/
theorem continuousAt_re_cLiTwoExt_comp {g : ℝ → ℂ} {φ : ℝ} (hg : ContinuousAt g φ)
    (h : g φ ∈ notCut ∨ ∃ r : ℝ, 1 < r ∧ g φ = (r : ℂ)) :
    ContinuousAt (fun u => (cLiTwoExt (g u)).re) φ := by
  rcases h with h | ⟨r, hr, hgr⟩
  · exact (Complex.continuous_re.continuousAt.comp
      (((analyticOnNhd_cLiTwoExt _ h).continuousAt).comp hg))
  · have hc : ContinuousAt (fun w : ℂ => (cLiTwoExt w).re) (g φ) := by
      rw [hgr]; exact continuousAt_re_cLiTwoExt hr
    exact hc.comp hg

end QOU.QBeta.FiveTwoDeformedSaddle
