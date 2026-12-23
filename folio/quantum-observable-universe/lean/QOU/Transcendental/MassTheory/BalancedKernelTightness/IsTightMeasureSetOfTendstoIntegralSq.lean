import QOU.Transcendental.MassTheory.BalancedKernelTightness.ExistsForallLeOfTendsto

/-!
# `BalancedKernelTightness`, step 5 of 7: `isTightMeasureSet_of_tendsto_integral_sq`

Split from `QOU.Transcendental.MassTheory.BalancedKernelTightness` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BalancedKernelTightness.lean`.

Archimedean step: T2 isTightMeasureSet_of_tendsto_integral_sq
-/

namespace QOU.Archimedean.BalancedKernelTightness

open MeasureTheory Filter Topology
open QOU.MathlibExt.FrechetShohat

/-- **Convergent second moments ⇒ tight (the balanced-kernel form).**
A sequence of Borel probability measures on `ℝ` whose second moments
converge (for the balanced family: `∫ s² ∂K_n = N^bal_{q_n}(3) → 2! = 2`
— an exact identity, `N^bal(3) = 2 + (√q−1)²/√q`) is tight. Tightness of
the constructed family is thus *nearly free*: bounded second moment +
Markov, no kernel-specific tail estimate. -/
theorem isTightMeasureSet_of_tendsto_integral_sq
    (μs : ℕ → Measure ℝ) [∀ n, IsProbabilityMeasure (μs n)]
    (hint : ∀ n, Integrable (fun s : ℝ => s ^ 2) (μs n))
    {L : ℝ} (h : Tendsto (fun n => ∫ s, s ^ 2 ∂(μs n)) atTop (𝓝 L)) :
    IsTightMeasureSet (Set.range μs) := by
  obtain ⟨C, hC⟩ := exists_forall_le_of_tendsto h
  exact isTightMeasureSet_of_integral_sq_le μs hint hC

end QOU.Archimedean.BalancedKernelTightness
