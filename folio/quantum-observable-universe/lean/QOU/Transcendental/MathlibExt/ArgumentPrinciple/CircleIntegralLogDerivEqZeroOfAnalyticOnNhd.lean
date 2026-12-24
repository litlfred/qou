import QOU.Transcendental.MathlibExt.ArgumentPrinciple.InvTwoPiIMulIntegralNatSubCenterInv
import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 4 of 9: `circleIntegral_logDeriv_eq_zero_of_analyticOnNhd`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 circleIntegral_logDeriv_eq_zero_of_analyticOnNhd
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **Cauchy–Goursat vanishing of the analytic part (brick 3).** For `g` analytic and
nonvanishing on a neighborhood of the closed disc `\overline B(w,r)`, its logarithmic
derivative `logDeriv g = g'/g` is analytic there, hence integrates to `0` over the
bounding circle (Cauchy–Goursat). Sorry-free, via
`circleIntegral_eq_zero_of_differentiable_on_off_countable`. -/
lemma circleIntegral_logDeriv_eq_zero_of_analyticOnNhd {g : ℂ → ℂ} {w : ℂ} {r : ℝ}
    (hr : 0 ≤ r) (hg : AnalyticOnNhd ℂ g (Metric.closedBall w r))
    (hgne : ∀ z ∈ Metric.closedBall w r, g z ≠ 0) :
    (∮ z in C(w, r), logDeriv g z) = 0 := by
  have hA : AnalyticOnNhd ℂ (logDeriv g) (Metric.closedBall w r) := by
    have hd := (hg.deriv).div hg hgne
    exact hd
  refine Complex.circleIntegral_eq_zero_of_differentiable_on_off_countable hr Set.countable_empty
    hA.continuousOn ?_
  intro z hz
  exact (hA z (Metric.ball_subset_closedBall hz.1)).differentiableAt

end ArgumentPrinciple
