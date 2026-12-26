import QOU.Transcendental.HyperbolicVolume.Cocycle.MeasurableLiftH

set_option autoImplicit false

/-!
# The straight volume cocycle: `measurableSet_geodSimplex`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `measurableSet_geodSimplex`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

theorem measurableSet_geodSimplex (v : Fin 4 → H3) :
    MeasurableSet (geodSimplex (Sum.inl ∘ v)) := by
  have : geodSimplex (Sum.inl ∘ v) = liftH ⁻¹'
      {Y | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ Y = ∑ i, μ i • (liftH ∘ v) i} := rfl
  have hcone : ∀ X : Fin 4 → ℝ × ℂ × ℝ,
      MeasurableSet {Y : ℝ × ℂ × ℝ | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ Y = ∑ i, μ i • X i} := by
    intro X
    have hc : Continuous fun μ : Fin 4 → ℝ => ∑ i, μ i • X i := by fun_prop
    have : {Y : ℝ × ℂ × ℝ | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ Y = ∑ i, μ i • X i}
        = ⋃ n : ℕ, (fun μ : Fin 4 → ℝ => ∑ i, μ i • X i) '' Icc 0 (fun _ => (n : ℝ)) := by
      ext Y; simp only [mem_setOf_eq, mem_iUnion, mem_image]
      constructor
      · rintro ⟨μ, hμ, rfl⟩
        obtain ⟨n, hn⟩ := exists_nat_ge (∑ i, μ i)
        refine ⟨n, μ, ⟨fun i => hμ i, fun i => ?_⟩, rfl⟩
        exact (Finset.single_le_sum (fun j _ => hμ j) (Finset.mem_univ i)).trans hn
      · rintro ⟨n, μ, hμ, rfl⟩; exact ⟨μ, hμ.1, rfl⟩
    rw [this]
    exact MeasurableSet.iUnion fun n => ((isCompact_Icc).image hc).isClosed.measurableSet
  rw [this]; exact measurable_liftH (hcone _)

end QOU.HyperbolicVolume
