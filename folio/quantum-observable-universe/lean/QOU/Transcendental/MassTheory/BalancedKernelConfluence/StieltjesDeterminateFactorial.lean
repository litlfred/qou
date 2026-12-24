import QOU.Transcendental.MassTheory.BalancedKernelConfluence.CarlemanConditionFactorial
import QOU.Transcendental.MathlibExt.ProkhorovSelection.Determinacy

/-!
# `BalancedKernelConfluence`, step 2 of 5: `stieltjesDeterminate_factorial`

Split from `QOU.Transcendental.MassTheory.BalancedKernelConfluence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelConfluence.lean`.

Archimedean step: T1 stieltjesDeterminate_factorial
-/

namespace QOU.Archimedean.BalancedKernelConfluence

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **Factorial-moment determinacy.** The Stieltjes moment problem for `{k!}` is determinate.

This is Carleman's criterion for the sequence `{k!}` (`carlemanCondition_factorial`). The proof does not
need the criterion: moments of size `k!` make the moment generating function analytic near `0`, and it
determines the measure (`MeasureTheory.Measure.ext_of_integral_pow_eq`). -/
theorem stieltjesDeterminate_factorial :
    StieltjesDeterminate fun k => (k.factorial : ℝ) := by
  intro μ ν _ _ hμ hν
  have habs : ∀ ρ : Measure ℝ, HasStieltjesMoments ρ (fun k => (k.factorial : ℝ)) →
      ∀ k : ℕ, ∫ s, |s| ^ k ∂ρ ≤ k.factorial := by
    intro ρ hρ k
    refine ((integral_congr_ae ?_).trans (hρ.2 k).2).le
    have h : ∀ᵐ s ∂ρ, s ∉ Set.Iio (0 : ℝ) := measure_eq_zero_iff_ae_notMem.mp hρ.1
    filter_upwards [h] with s hs
    rw [abs_of_nonneg (not_lt.mp hs)]
  exact Measure.ext_of_integral_pow_eq (fun k => (hμ.2 k).1) (fun k => (hν.2 k).1)
    (habs μ hμ) (habs ν hν) fun k => (hμ.2 k).2.trans (hν.2 k).2.symm

end QOU.Archimedean.BalancedKernelConfluence
