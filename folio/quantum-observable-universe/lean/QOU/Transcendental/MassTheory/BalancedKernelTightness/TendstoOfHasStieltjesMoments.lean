import QOU.Transcendental.MassTheory.BalancedKernelTightness.HasStieltjesMomentsOfTendsto
import QOU.Transcendental.MassTheory.BalancedKernelTightness.IsTightMeasureSetOfTendstoIntegralSq
import QOU.Transcendental.MathlibExt.ProkhorovSelection

/-!
# The theorem of Fréchet and Shohat on `[0,∞)`

Probability measures on `[0,∞)` whose moments converge to those of a measure `μ` that is determined by its
moments converge weakly to `μ`.

Convergent second moments make every subsequence tight, so it has a weakly convergent subsequence
(Prokhorov). The limit has the moments of `μ`, hence is `μ`. A sequence such that every subsequence has a
subsequence with limit `μ` converges to `μ`.

Archimedean step: T2 tendsto_of_hasStieltjesMoments

-- Ref: [frechet-shohat1931], [billingsley1995]
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **The method of moments** (Fréchet–Shohat; Billingsley, Theorem 30.2), for measures on `[0,∞)`. -/
theorem tendsto_of_hasStieltjesMoments {μs : ℕ → ProbabilityMeasure ℝ} {μ : ProbabilityMeasure ℝ}
    {M : ℕ → ℝ}
    (hmom : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs n : Measure ℝ)) atTop (𝓝 (M k)))
    (hsupp : ∀ n, (μs n : Measure ℝ) (Set.Iio 0) = 0)
    (hint : ∀ n k, Integrable (fun s : ℝ => s ^ k) (μs n : Measure ℝ))
    (hμ : HasStieltjesMoments (μ : Measure ℝ) M) (hM : StieltjesDeterminate M) :
    Tendsto μs atTop (𝓝 μ) := by
  refine tendsto_of_subseq_tendsto fun ns hns => ?_
  have hmom' : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs (ns n) : Measure ℝ)) atTop (𝓝 (M k)) :=
    fun k => (hmom k).comp hns
  obtain ⟨φ, hφ, ν, hν⟩ := ProbabilityMeasure.exists_subseq_tendsto_of_isTightMeasureSet
    (fun n => μs (ns n))
    (isTightMeasureSet_of_tendsto_integral_sq _ (fun n => hint (ns n) 2) (hmom' 2))
  have h₁ : HasStieltjesMoments (ν : Measure ℝ) M :=
    hasStieltjesMoments_of_tendsto (fun n => hsupp (ns (φ n))) (fun n => hint (ns (φ n)))
      (fun k => (hmom' k).comp hφ.tendsto_atTop) hν
  have h₂ : ν = μ := ProbabilityMeasure.toMeasure_injective
    (hM _ _ inferInstance inferInstance h₁ hμ)
  exact ⟨φ, h₂ ▸ hν⟩

end QOU.Archimedean.BalancedKernelTightness
