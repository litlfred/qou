/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.MeasureTheory.Group.Measure

/-!
# Comparing a set with disjoint translates to a set that meets every orbit

Let `φ γ` be countably many elements of a group with a left-invariant measure. If the sets `φ γ E` are
disjoint, and every element of `E` is moved into `F` by some `φ γ`, then `E` is not larger than `F`:
cut `E` into the pieces that `φ γ` moves into `F`; their images are disjoint subsets of `F`.

Archimedean step: T3 measure_le_of_translates
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open MeasureTheory Set

/-- **A set with disjoint translates is not larger than a set that meets each of its orbits.** -/
theorem measure_le_of_translates {G Γ : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G]
    (μ : MeasureTheory.Measure G) [μ.IsMulLeftInvariant] [Countable Γ] (φ : Γ → G) {E F : Set G}
    (hE : MeasurableSet E) (hF : MeasurableSet F) (hcov : ∀ g ∈ E, ∃ γ, φ γ * g ∈ F)
    (hdis : ∀ γ γ', ∀ g ∈ E, ∀ g' ∈ E, φ γ * g = φ γ' * g' → γ = γ') : μ E ≤ μ F := by
  let P : Γ → Set G := fun γ => ((φ γ)⁻¹ * ·) ⁻¹' E ∩ F
  have hP : ∀ γ, μ (E ∩ (φ γ * ·) ⁻¹' F) = μ (P γ) := fun γ => by
    rw [← measure_preimage_mul μ (φ γ) (P γ)]
    congr 1
    ext g
    simp [P]
  calc μ E ≤ μ (⋃ γ, E ∩ (φ γ * ·) ⁻¹' F) := measure_mono fun g hg => by
        obtain ⟨γ, h⟩ := hcov g hg
        exact mem_iUnion.2 ⟨γ, hg, h⟩
    _ ≤ ∑' γ, μ (E ∩ (φ γ * ·) ⁻¹' F) := measure_iUnion_le _
    _ = ∑' γ, μ (P γ) := by simp only [hP]
    _ = μ (⋃ γ, P γ) := (measure_iUnion (fun γ γ' h => disjoint_left.2 fun g hg hg' =>
        h (hdis γ γ' _ hg.1 _ hg'.1 (by simp)))
        fun γ => (hE.preimage (measurable_const_mul _)).inter hF).symm
    _ ≤ μ F := measure_mono (iUnion_subset fun γ => inter_subset_right)

end MathlibExt.CuspChains
