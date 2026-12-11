import QOU.Transcendental.MassTheory.BalancedKernelConfluence.EqSchwingerMeasureOfFactorialMoments

/-!
# `BalancedKernelConfluence`, step 4 of 5: `balanced_kernel_tendsto_schwinger`

Split from `QOU.Transcendental.MassTheory.BalancedKernelConfluence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelConfluence.lean`.

Archimedean step: T2 balanced_kernel_tendsto_schwinger
-/

namespace QOU.Archimedean.BalancedKernelConfluence

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **The balanced-kernel weak-convergence theorem (MAIN, conditional).**
Let `K n` be the balanced q-Borel kernels along any sequence
`q_n → 1⁺` — probability measures on `[0,∞)` with all moments finite —
and suppose the `k`-th moments converge to `k!` (the audit-§2 balanced
moment confluence, exact at every order in the merged probe, here an
explicit hypothesis pending its own Lean tranche). Then, conditional on
the two classical Mathlib-gap theorems (Fréchet–Shohat + Carleman
determinacy), the kernels converge WEAKLY to the unit Schwinger measure
`e^{−s}·ds`. Positivity of the limit — the archimedean (POS) — is free:
the limit object is a `ProbabilityMeasure`. -/
theorem balanced_kernel_tendsto_schwinger
    [FrechetShohatStieltjes] [CarlemanDeterminacyStieltjes]
    (K : ℕ → ProbabilityMeasure ℝ)
    (hsupp : ∀ n, (K n : Measure ℝ) (Set.Iio 0) = 0)
    (hint : ∀ n k, Integrable (fun s : ℝ => s ^ k) (K n : Measure ℝ))
    (hmom : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(K n : Measure ℝ))
      atTop (𝓝 (k.factorial : ℝ))) :
    Tendsto K atTop (𝓝 schwingerProbabilityMeasure) :=
  FrechetShohatStieltjes.tendsto_of_moments K schwingerProbabilityMeasure
    (fun k => (k.factorial : ℝ)) hmom hsupp hint
    hasStieltjesMoments_schwinger stieltjesDeterminate_factorial

end QOU.Archimedean.BalancedKernelConfluence
