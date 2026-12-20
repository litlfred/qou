import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import QOU.Transcendental.FrechetShohat.HasStieltjesMomentsSchwinger
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 8 of 9: `tendsto_probabilityMeasure_unique`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_probabilityMeasure_unique
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

/-! ## Uniqueness of weak limits (PROVED — the determinate-limit
uniqueness step of Fréchet–Shohat that existing Mathlib does supply) -/

/-- **Weak limits of probability measures on `ℝ` are unique.** Two weak
limits of the same net integrate every bounded continuous function
identically (`tendsto_nhds_unique` in `ℝ`), hence coincide by
`ext_of_forall_integral_eq_of_IsFiniteMeasure`. This is the uniqueness
half of the Fréchet–Shohat conclusion; only the *existence/convergence*
half remains a Mathlib gap.

TODO upstream: `Mathlib.MeasureTheory.Measure.ProbabilityMeasure` — a
`T2Space (ProbabilityMeasure ℝ)` instance would subsume this. -/
theorem tendsto_probabilityMeasure_unique {ι : Type*} {L : Filter ι} [L.NeBot]
    {μs : ι → ProbabilityMeasure ℝ} {μ ν : ProbabilityMeasure ℝ}
    (hμ : Tendsto μs L (𝓝 μ)) (hν : Tendsto μs L (𝓝 ν)) : μ = ν := by
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  exact tendsto_nhds_unique
    (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp hμ f)
    (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp hν f)

/-! ## The two classical theorems — Mathlib-gap hypothesis classes
(§3b-tax; content-bearing; NO instance in this repo)

Both statements below are TRUE classical theorems, not conjectures. They
are carried as hypothesis classes rather than `sorry`-bearing theorems so
that every downstream QOU result stays sorry-free and wears its exact
classical inputs in its type (§3b-cond discipline). Creating an
`instance` requires actually formalizing the classical proof — a genuine
upstream Mathlib contribution, welcomed but out of scope this tranche.
Deriving physics conclusions by fabricating an instance would violate
§Axiomatization-is-NOT-a-Proof. -/

/-- **Carleman–Stieltjes determinacy (classical theorem, Mathlib gap).**
If the moment sequence `M` (of genuine Stieltjes moment data, positive)
satisfies the Carleman condition `Σ_k M_k^{−1/(2k)} = ∞`, the Stieltjes
moment problem for `M` is determinate. Simon, Adv. Math. 137 (1998)
82–203, Cor. 4.5 / Thm. 5.14; Akhiezer, *The Classical Moment Problem*,
1965. `QOU.Archimedean.BorelProperTimeMoment.carleman_divergence` proves
the hypothesis for `M k = k!`; this class carries the theorem itself.

TODO upstream: `Mathlib.Probability.MomentProblem` (new file). -/
class CarlemanDeterminacyStieltjes : Prop where
  determinate : ∀ M : ℕ → ℝ, (∀ k, 0 < M k) →
    CarlemanCondition M → StieltjesDeterminate M

/-- **Fréchet–Shohat / method of moments (classical theorem, Mathlib
gap), Stieltjes form with an explicit limit candidate.** If probability
measures `μs n`, all supported on `[0,∞)` with all moments finite, have
`k`-th moments converging to `M k` for every `k`, and `μ` realizes the
moment data `M`, and `M` is Stieltjes-determinate, then `μs → μ` in the
topology of weak convergence. Fréchet–Shohat, Trans. AMS 33 (1931)
533–543; Billingsley, *Probability and Measure*, 3rd ed., Thm. 30.2.
The uniqueness half is already provable
(`tendsto_probabilityMeasure_unique`); the convergence half needs
tightness-from-moments + Prokhorov/Helly selection, absent from the
pinned Mathlib.

TODO upstream: `Mathlib.Probability.MomentProblem` (new file). -/
class FrechetShohatStieltjes : Prop where
  tendsto_of_moments :
    ∀ (μs : ℕ → ProbabilityMeasure ℝ) (μ : ProbabilityMeasure ℝ) (M : ℕ → ℝ),
      (∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(μs n : Measure ℝ)) atTop
        (𝓝 (M k))) →
      (∀ n, (μs n : Measure ℝ) (Set.Iio 0) = 0) →
      (∀ n k, Integrable (fun s : ℝ => s ^ k) (μs n : Measure ℝ)) →
      HasStieltjesMoments (μ : Measure ℝ) M →
      StieltjesDeterminate M →
      Tendsto μs atTop (𝓝 μ)

end QOU.MathlibExt.FrechetShohat
