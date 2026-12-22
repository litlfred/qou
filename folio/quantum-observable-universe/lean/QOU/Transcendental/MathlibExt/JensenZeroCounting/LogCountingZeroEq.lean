import QOU.Transcendental.MathlibExt.JensenZeroCounting.JensenEntire
import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Analysis.Complex.ValueDistribution.CountingFunction
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic

/-!
# `JensenZeroCounting`, step 3 of 5: `logCounting_zero_eq`

Split from `QOU.Transcendental.MathlibExt.JensenZeroCounting` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logCounting_zero_eq
-/


open Real Metric Set Function

namespace JensenZeroCounting


/-- Mathlib's logarithmic counting function of the zeros, `logCounting f 0 R`, is the
classical `N(R) = ∑ ord_u f · log (R/‖u‖)` over the zeros in `‖u‖ ≤ R`, once `f 0 ≠ 0`
(the `log R`-correction term of the Mathlib definition then vanishes). -/
theorem logCounting_zero_eq {f : ℂ → ℂ} (hf : Differentiable ℂ f) (hf0 : f 0 ≠ 0)
    {R : ℝ} :
    ValueDistribution.logCounting f 0 R
      = ∑ᶠ u, (MeromorphicOn.divisor f (closedBall 0 |R|) u : ℝ) * log (R * ‖u‖⁻¹) := by
  have han : AnalyticOnNhd ℂ f univ := fun z _ => hf.analyticAt z
  have hd0 : MeromorphicOn.divisor f univ 0 = 0 :=
    divisor_eq_zero_of_ne_zero han (mem_univ 0) hf0
  have hpos : (MeromorphicOn.divisor f univ)⁺ = MeromorphicOn.divisor f univ :=
    posPart_eq_self.mpr (MeromorphicOn.AnalyticOnNhd.divisor_nonneg han)
  rw [ValueDistribution.logCounting_zero, hpos]
  simp only [Function.locallyFinsuppWithin.logCounting, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
    hd0, Int.cast_zero, zero_mul, add_zero]
  refine finsum_congr fun u => ?_
  rw [Function.locallyFinsuppWithin.toClosedBall,
    Function.locallyFinsuppWithin.restrictMonoidHom_apply,
    MeromorphicOn.divisor_restrict han.meromorphicOn (subset_univ _)]


end JensenZeroCounting
