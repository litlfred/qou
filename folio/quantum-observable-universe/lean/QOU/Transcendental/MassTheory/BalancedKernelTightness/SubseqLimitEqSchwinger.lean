import QOU.Transcendental.MassTheory.BalancedKernelTightness.IsTightMeasureSetOfTendstoIntegralSq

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

/-- **Prokhorov/Helly selection (classical theorem, Mathlib gap).** A
tight sequence of Borel probability measures on `ℝ` has a subsequence
converging in the topology of weak convergence. Direct half of
Prokhorov's theorem (Prokhorov 1956, Thm 1.12; Billingsley, *Convergence
of Probability Measures*, 2nd ed., Thm 5.1). The pinned Mathlib carries
the tightness definitions (`IsTightMeasureSet`) and the Lévy–Prokhorov
metrizability of weak convergence, but not the compactness theorem.

TODO upstream: `Mathlib.MeasureTheory.Measure.Prokhorov` (new file). -/
class ProkhorovSelectionReal : Prop where
  exists_subseq_tendsto :
    ∀ μs : ℕ → ProbabilityMeasure ℝ,
      IsTightMeasureSet (Set.range fun n => (μs n : Measure ℝ)) →
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ μ : ProbabilityMeasure ℝ,
        Tendsto (fun n => μs (φ n)) atTop (𝓝 μ)

/-- **Moment passage to weak limits (classical theorem, Mathlib gap).**
If probability measures on `[0,∞)`, with all moments finite and each
`k`-th moment converging to `M k`, converge weakly to `μ`, then `μ`
realizes the moment data `M`. Classical proof: for each `k` the bounded
`2k`-th moments give uniform integrability of `s ↦ s^k`, so the moment
functional passes to the weak limit (Billingsley, *Probability and
Measure*, 3rd ed., Thm 25.12, and the proof of Thm 30.2). This is the
"moments of the limit" half of Fréchet–Shohat, separated from selection.

TODO upstream: `Mathlib.Probability.MomentProblem` (new file). -/
class MomentPassageStieltjes : Prop where
  hasStieltjesMoments_limit :
    ∀ (μs : ℕ → ProbabilityMeasure ℝ) (μ : ProbabilityMeasure ℝ)
      (M : ℕ → ℝ),
      (∀ n, (μs n : Measure ℝ) (Set.Iio 0) = 0) →
      (∀ n k, Integrable (fun s : ℝ => s ^ k) (μs n : Measure ℝ)) →
      (∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs n : Measure ℝ)) atTop
        (𝓝 (M k))) →
      Tendsto μs atTop (𝓝 μ) →
      HasStieltjesMoments (μ : Measure ℝ) M

/-! ## The composed conditional — every subsequential limit is the
Schwinger measure (REP for the constructed family, no fibre uniqueness) -/

/-- **Subsequential-limit identification (conditional).** Let `μs` be
probability measures on `[0,∞)` with all moments finite and `k`-th
moments converging to `k!`. Then — conditional on moment passage and the
classical Carleman theorem (whose divergence hypothesis for `{k!}` is
Lean-PROVED, `carlemanCondition_factorial`) — every weakly convergent
subsequence of `μs` has limit exactly the unit Schwinger measure
`e^{−s}·ds`. Fibre-level uniqueness is never invoked: determinacy enters
only for the archimedean limit sequence `{k!}`. -/
theorem subseq_limit_eq_schwinger
    [MomentPassageStieltjes] [CarlemanDeterminacyStieltjes]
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
    MomentPassageStieltjes.hasStieltjesMoments_limit
      (fun n => μs (φ n)) ν _ (fun n => hsupp (φ n))
      (fun n k => hint (φ n) k) hmomφ hν
  have hmeas : (ν : Measure ℝ) = schwingerMeasure :=
    eq_schwingerMeasure_of_factorial_moments (ν : Measure ℝ)
      inferInstance hν_mom
  exact ProbabilityMeasure.toMeasure_injective hmeas

end QOU.Archimedean.BalancedKernelTightness
