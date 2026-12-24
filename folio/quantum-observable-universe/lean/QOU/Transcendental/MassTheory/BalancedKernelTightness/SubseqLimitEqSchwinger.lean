import QOU.Transcendental.MassTheory.BalancedKernelConfluence

/-!
# `BalancedKernelTightness`, step 6 of 7: `subseq_limit_eq_schwinger`

Split from `QOU.Transcendental.MassTheory.BalancedKernelTightness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelTightness.lean`.

Archimedean step: T2 subseq_limit_eq_schwinger
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat
open QOU.Archimedean.BalancedKernelConfluence

/-! ## Every subsequential limit is the Schwinger measure (no fibre uniqueness) -/

/-- **Subsequential-limit identification.** Let `μs` be probability measures on `[0,∞)` with all moments
finite and `k`-th moments converging to `k!`. Then every weakly convergent subsequence of `μs` has limit
the unit Schwinger measure `e^{−s}·ds`. Fibre-level uniqueness is never invoked: determinacy enters only
for the limit sequence `{k!}`. -/
theorem subseq_limit_eq_schwinger
    {μs : ℕ → ProbabilityMeasure ℝ}
    (hsupp : ∀ n, (μs n : Measure ℝ) (Set.Iio 0) = 0)
    (hint : ∀ n k, Integrable (fun s : ℝ => s ^ k) (μs n : Measure ℝ))
    (hmom : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs n : Measure ℝ))
      atTop (𝓝 (k.factorial : ℝ)))
    {φ : ℕ → ℕ} (hφ : StrictMono φ) {ν : ProbabilityMeasure ℝ}
    (hν : Tendsto (fun n => μs (φ n)) atTop (𝓝 ν)) :
    ν = schwingerProbabilityMeasure := by
  have hmomφ : ∀ k : ℕ,
      Tendsto (fun n => ∫ s, s ^ k ∂(μs (φ n) : Measure ℝ)) atTop
        (𝓝 (k.factorial : ℝ)) :=
    fun k => (hmom k).comp hφ.tendsto_atTop
  have hν_mom : HasStieltjesMoments (ν : Measure ℝ)
      (fun k => (k.factorial : ℝ)) :=
    hasStieltjesMoments_of_tendsto (fun n => hsupp (φ n)) (fun n k => hint (φ n) k) hmomφ hν
  have hmeas : (ν : Measure ℝ) = schwingerMeasure :=
    eq_schwingerMeasure_of_factorial_moments (ν : Measure ℝ)
      inferInstance hν_mom
  exact ProbabilityMeasure.toMeasure_injective hmeas

end QOU.Archimedean.BalancedKernelTightness
