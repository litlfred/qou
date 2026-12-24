import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ContinuousAtReLogNegSqComp

/-!
# `FiveTwoEnvelopeInstance`, step 46 of 61: `continuousAt_re_deformedV_comp`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 continuousAt_re_deformedV_comp
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`Re deformedV` along a path**, under the four conditions its four terms
need. Stated for arbitrary `X Y` so it can be applied at each of the three
branches without repetition. -/
theorem continuousAt_re_deformedV_comp {X Y : ℝ → ℂ} {φ : ℝ}
    (hX : ContinuousAt X φ) (hY : ContinuousAt Y φ) (hX0 : X φ ≠ 0)
    (h1 : Y φ ∈ notCut ∨ ∃ r : ℝ, 1 < r ∧ Y φ = (r : ℂ))
    (h2 : X φ * Y φ ∈ notCut ∨ ∃ r : ℝ, 1 < r ∧ X φ * Y φ = (r : ℂ))
    (h3 : Y φ / X φ ∈ notCut ∨ ∃ r : ℝ, 1 < r ∧ Y φ / X φ = (r : ℂ))
    (h4 : -Y φ ∈ Complex.slitPlane ∨ 0 < (Y φ).re) :
    ContinuousAt (fun u => (deformedV (X u, Y u)).re) φ := by
  have hmul : ContinuousAt (fun u => X u * Y u) φ := hX.mul hY
  have hdiv : ContinuousAt (fun u => Y u / X u) φ := hY.div hX hX0
  have e1 := continuousAt_re_cLiTwoExt_comp hY h1
  have e2 := continuousAt_re_cLiTwoExt_comp hmul h2
  have e3 := continuousAt_re_cLiTwoExt_comp hdiv h3
  have e4 := continuousAt_re_log_neg_sq_comp hY h4
  have hsum := ((e1.add e2).add e3).add e4
  refine hsum.congr ?_
  filter_upwards with u
  simp [deformedV, Complex.add_re]

end QOU.QBeta.FiveTwoDeformedSaddle
