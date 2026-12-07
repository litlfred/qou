import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.ExistsSep

/-!
# `ConfGeneric`, step 3 of 9: `exists_avoid_submodules`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T1 exists_avoid_submodules
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
/-- Avoiding finitely many proper subspaces inside a nonempty open set. -/
theorem exists_avoid_submodules {ι : Type*} [Finite ι] (K : ι → Submodule ℝ (Fin (m + 1) → ℂ))
    (hK : ∀ i, K i ≠ ⊤) {O : Set (Fin (m + 1) → ℂ)} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ p ∈ O, ∀ i, p ∉ K i := by
  let μ : Measure (Fin (m + 1) → ℂ) := Measure.addHaar
  have h0 : μ (⋃ i, (K i : Set (Fin (m + 1) → ℂ))) = 0 :=
    measure_iUnion_null fun i => Measure.addHaar_submodule μ _ (hK i)
  have hpos : 0 < μ O := hO.measure_pos μ hne
  by_contra h
  push_neg at h
  have hsub : O ⊆ ⋃ i, (K i : Set (Fin (m + 1) → ℂ)) := fun p hp => mem_iUnion.2 (h p hp)
  have := measure_mono (μ := μ) hsub
  rw [h0] at this
  exact (lt_of_lt_of_le hpos this).ne rfl

end KZHolonomy
