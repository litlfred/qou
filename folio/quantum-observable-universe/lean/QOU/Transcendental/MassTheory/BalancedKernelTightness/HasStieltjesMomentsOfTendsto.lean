import QOU.Transcendental.FrechetShohat
import QOU.Transcendental.MathlibExt.ProkhorovSelection.MomentPassage

/-!
# Stieltjes moments pass to weak limits

A weak limit of probability measures on `[0,∞)` whose moments converge to `M` is supported on `[0,∞)` and
has moments `M`. The support condition is the portmanteau inequality for the open half-line `s < 0`; the
moments are `MeasureTheory.ProbabilityMeasure.integral_pow_eq_of_tendsto`.

Archimedean step: T2 hasStieltjesMoments_of_tendsto

-- Ref: [billingsley1995]
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **Moment passage to weak limits** (Billingsley, Theorem 25.12 and the proof of Theorem 30.2), for
measures on `[0,∞)`. -/
theorem hasStieltjesMoments_of_tendsto {μs : ℕ → ProbabilityMeasure ℝ} {μ : ProbabilityMeasure ℝ}
    {M : ℕ → ℝ} (hsupp : ∀ n, (μs n : Measure ℝ) (Set.Iio 0) = 0)
    (hint : ∀ n k, Integrable (fun s : ℝ => s ^ k) (μs n : Measure ℝ))
    (hmom : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs n : Measure ℝ)) atTop (𝓝 (M k)))
    (hμ : Tendsto μs atTop (𝓝 μ)) : HasStieltjesMoments (μ : Measure ℝ) M := by
  refine ⟨?_, ProbabilityMeasure.integral_pow_eq_of_tendsto hint hmom hμ⟩
  have h := ProbabilityMeasure.le_liminf_measure_open_of_tendsto hμ (isOpen_Iio (a := (0 : ℝ)))
  simpa [hsupp] using h

end QOU.Archimedean.BalancedKernelTightness
