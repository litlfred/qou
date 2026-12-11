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
open QOU.Archimedean.BalancedKernelConfluence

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

/-! ## The two remaining classical inputs — Mathlib-gap hypothesis
classes (§3b-tax; content-bearing; NO instance in this repo)

Both are TRUE classical theorems, carried as classes so every downstream
result stays sorry-free and wears its exact classical inputs in its type
(the `FrechetShohat.lean` discipline). Creating an `instance` requires
genuinely formalizing the classical proof (an upstream Mathlib
contribution); fabricating one to unlock physics would violate
§Axiomatization-is-NOT-a-Proof. Together with the PROVED tightness above
these two classes are strictly FINER than the monolithic
`FrechetShohatStieltjes` class: tightness (its analytic core) is now
discharged, and what remains is selection + moment passage. -/

end QOU.Archimedean.BalancedKernelTightness
