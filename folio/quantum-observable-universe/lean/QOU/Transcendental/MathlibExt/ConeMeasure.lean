import QOU.Transcendental.MathlibExt.ConeMeasure.ExistsLintegralLeNhds

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units

Let `A` be a real Banach algebra of finite dimension with a continuous involution, and let `G₀` be an
open subgroup of `Aˣ` that acts transitively on the cone of the elements `g g*`.  Let `l` be a measure
on `Aˣ` that is invariant under right translation and positive on open sets.  Then the integral of a
nonnegative function `ψ` over a compact subset of the cone is at most a constant times the integral of
`g ↦ ψ(g g*)` over a compact subset of `G₀`.  The constant does not depend on `ψ`.

* `HermitianSquares.image_mem_nhds`: the map `g ↦ g g*` is open at `1`.
* `HermitianSquares.exists_lintegral_le_nhds`: the bound near a point.
* `HermitianSquares.exists_lintegral_le`: the bound on a compact set.

Archimedean step: T3 `HermitianSquares.exists_lintegral_le`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}
  [l.IsMulRightInvariant] [l.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts l] {ν : Measure (Herm A)}
  [ν.IsAddHaarMeasure] {G₀ : Subgroup Aˣ}

/-- **The integral over a compact subset of the cone** is bounded by an integral over a compact subset
of the group. -/
theorem exists_lintegral_le (hG : IsOpen (G₀ : Set Aˣ)) (ht : ∀ x ∈ cone A, ∃ g ∈ G₀, square g = x)
    {C : Set (Herm A)} (hC : IsCompact C) (hCU : C ⊆ cone A) :
    ∃ C' : Set Aˣ, IsCompact C' ∧ C' ⊆ G₀ ∧ ∃ M : ℝ≥0, ∀ ψ : Herm A → ℝ≥0∞, Measurable ψ →
      ∫⁻ x in C, ψ x ∂ν ≤ M * ∫⁻ g in C', ψ (square g) ∂l := by
  refine hC.induction_on (p := fun C => ∃ C' : Set Aˣ, IsCompact C' ∧ C' ⊆ G₀ ∧ ∃ M : ℝ≥0,
    ∀ ψ : Herm A → ℝ≥0∞, Measurable ψ → ∫⁻ x in C, ψ x ∂ν ≤ M * ∫⁻ g in C', ψ (square g) ∂l)
    ⟨∅, isCompact_empty, empty_subset _, 0, fun ψ _ => by simp⟩ ?_ ?_ fun x hx => ?_
  · rintro s t hst ⟨C', hC', hC'G, M, hM⟩
    exact ⟨C', hC', hC'G, M, fun ψ hψ => (lintegral_mono_set hst).trans (hM ψ hψ)⟩
  · rintro s t ⟨C₁, hC₁, hG₁, M₁, hM₁⟩ ⟨C₂, hC₂, hG₂, M₂, hM₂⟩
    refine ⟨C₁ ∪ C₂, hC₁.union hC₂, union_subset hG₁ hG₂, M₁ + M₂, fun ψ hψ => ?_⟩
    refine (lintegral_union_le _ _ _).trans ?_
    rw [ENNReal.coe_add, add_mul]
    exact add_le_add ((hM₁ ψ hψ).trans (mul_le_mul_left' (lintegral_mono_set subset_union_left) _))
      ((hM₂ ψ hψ).trans (mul_le_mul_left' (lintegral_mono_set subset_union_right) _))
  · obtain ⟨g, hg, rfl⟩ := ht x (hCU hx)
    obtain ⟨Y, hY, h⟩ := exists_lintegral_le_nhds (l := l) (ν := ν) hG hg
    exact ⟨Y, mem_nhdsWithin_of_mem_nhds hY, h⟩

end MathlibExt.HermitianSquares
