import QOU.Transcendental.MassTheory.BalancedKernelConfluence.EqSchwingerMeasureOfFactorialMoments
import QOU.Transcendental.MassTheory.BalancedKernelTightness.TendstoOfHasStieltjesMoments

/-!
# `BalancedKernelConfluence`, step 4 of 5: `balanced_kernel_tendsto_schwinger`

Split from `QOU.Transcendental.MassTheory.BalancedKernelConfluence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelConfluence.lean`.

Archimedean step: T2 balanced_kernel_tendsto_schwinger
-/

namespace QOU.Archimedean.BalancedKernelConfluence

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **The balanced-kernel weak-convergence theorem.**
Let `K n` be the balanced q-Borel kernels along any sequence `q_n → 1⁺` — probability measures on `[0,∞)`
with all moments finite — and suppose the `k`-th moments converge to `k!` (proved for the balanced
normalizer in `BalancedMomentConfluenceReal`). Then the kernels converge weakly to the unit Schwinger
measure `e^{−s}·ds`, by the theorem of Fréchet and Shohat. The limit is positive because it is a
`ProbabilityMeasure`. -/
theorem balanced_kernel_tendsto_schwinger
    (K : ℕ → ProbabilityMeasure ℝ)
    (hsupp : ∀ n, (K n : Measure ℝ) (Set.Iio 0) = 0)
    (hint : ∀ n k, Integrable (fun s : ℝ => s ^ k) (K n : Measure ℝ))
    (hmom : ∀ k : ℕ, Tendsto (fun n => ∫ s, s ^ k ∂(K n : Measure ℝ))
      atTop (𝓝 (k.factorial : ℝ))) :
    Tendsto K atTop (𝓝 schwingerProbabilityMeasure) :=
  BalancedKernelTightness.tendsto_of_hasStieltjesMoments hmom hsupp hint
    hasStieltjesMoments_schwinger stieltjesDeterminate_factorial

end QOU.Archimedean.BalancedKernelConfluence
