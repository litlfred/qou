import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ContinuousAtReCLiTwoExtComp

/-!
# `FiveTwoEnvelopeInstance`, step 45 of 61: `continuousAt_re_log_neg_sq_comp`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 continuousAt_re_log_neg_sq_comp
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `Re ∘ (log(−·)²) ∘ g`, likewise. `−g φ ∈ slitPlane` is the ordinary case;
`0 < Re (g φ)` is the one where `−g φ` sits **on** log's cut and only the real
part of the square survives (`re_log_neg_sq`). The real branch `Yreal > 0` is
always in the second case, and never in the first. -/
theorem continuousAt_re_log_neg_sq_comp {q : ℝ → ℂ} {φ : ℝ} (hq : ContinuousAt q φ)
    (h : -q φ ∈ Complex.slitPlane ∨ 0 < (q φ).re) :
    ContinuousAt (fun u => (Complex.log (-q u) ^ 2).re) φ := by
  rcases h with h | h
  · -- pin `f`: bare `.comp` lets unification pick `Neg.neg` as the inner map
    have hlog : ContinuousAt (fun u : ℝ => Complex.log (-q u)) φ :=
      ContinuousAt.comp (f := fun u : ℝ => -q u) (continuousAt_clog h) hq.neg
    exact Complex.continuous_re.continuousAt.comp (hlog.pow 2)
  · exact (continuousAt_re_log_neg_sq h).comp hq

end QOU.QBeta.FiveTwoDeformedSaddle
