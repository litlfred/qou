import QOU.Transcendental.MathlibExt.ExponentOfConvergence

/-!
# `ExponentOfConvergence`, step 2 of 7: `divisor_ball_eq`

Split from `QOU.Transcendental.MathlibExt.ExponentOfConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 divisor_ball_eq
-/

open Real Metric Set Function

namespace ExponentOfConvergence

open JensenZeroCounting
open HadamardFactorization (IsEntireOfOrderLE)

theorem divisor_ball_eq {f : ℂ → ℂ} (hf : Differentiable ℂ f) {r : ℝ} {u : ℂ}
    (hu : u ∈ closedBall (0 : ℂ) r) :
    MeromorphicOn.divisor f (closedBall 0 r) u = zeroDivisor f u := by
  have han : AnalyticOnNhd ℂ f univ := fun z _ => hf.analyticAt z
  rw [← MeromorphicOn.divisor_restrict han.meromorphicOn (subset_univ _),
    Function.locallyFinsuppWithin.restrict_apply, if_pos hu]

end ExponentOfConvergence
