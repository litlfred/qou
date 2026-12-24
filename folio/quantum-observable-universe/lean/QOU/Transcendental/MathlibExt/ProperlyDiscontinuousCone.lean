import QOU.Transcendental.MathlibExt.ProperlyDiscontinuousCone.NormSqLe

/-!
# Discrete groups of units act properly discontinuously on the cone of Hermitian squares

Let `A` be a real Banach algebra with involution whose norm satisfies `‖a* a‖ = ‖a‖²`, and let
`f : Γ → Aˣ` be a homomorphism such that only finitely many `γ` satisfy `‖f(γ)‖ ≤ R`, for each
real `R`.  Then `Γ` acts properly discontinuously on the open set of the elements `g g*`.

If `a = h h*` and `b = g a g* = (gh)(gh)*`, then `‖gh‖² = ‖b‖` and `‖h⁻¹‖² = ‖a⁻¹‖`.  So
`‖g‖² ≤ ‖b‖ ‖a⁻¹‖`, which is bounded when `a` and `b` are in a compact set.

* `HermitianSquares.norm_sq_le`: the bound.
* `HermitianSquares.isProperlyDiscontinuous`: proper discontinuity.

Archimedean step: T3 `HermitianSquares.isProperlyDiscontinuous`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable {Γ A : Type} [Group Γ] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [CompleteSpace A]

/-- A group of units with finitely many elements of norm at most `R`, for each `R`, acts properly
discontinuously on the cone. -/
theorem isProperlyDiscontinuous (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite) :
    ((action A).comap f).IsProperlyDiscontinuous := by
  intro K hK hKU
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn (f := fun a : Herm A => (a : A))
    continuous_subtype_val.continuousOn
  obtain ⟨D, hD⟩ := hK.exists_bound_of_continuousOn (f := fun a : Herm A => Ring.inverse (a : A))
    fun a ha => by
      obtain ⟨u, hu⟩ := exists_unit_of_mem (hKU ha)
      have h : ContinuousAt Ring.inverse (a : A) := by
        rw [← hu]
        exact NormedRing.inverse_continuousAt u
      exact (h.comp continuous_subtype_val.continuousAt).continuousWithinAt
  refine (hf (Real.sqrt (C * D))).subset ?_
  rintro γ ⟨a, ha, hγ⟩
  refine Real.le_sqrt_of_sq_le ((norm_sq_le (f γ) (hKU ha)).trans ?_)
  exact mul_le_mul (hC _ hγ) (hD a ha) (norm_nonneg _) ((norm_nonneg _).trans (hC _ hγ))

end MathlibExt.HermitianSquares
