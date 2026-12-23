import QOU.Transcendental.MathlibExt.UnitaryFormCount.HasCount

/-!
# The count of unitary invariant forms for a product of places

The overview is in `QOU.Transcendental.MathlibExt.UnitaryFormCount`.

Archimedean step: T3 hasCount_unitary_pi (through `hasCount_unitary`). The product is the algebraic
theorem `LieCohomology.HasCount.herm_pi`.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type*) [∀ i, RCLike (𝕜 i)] (V : ι → Type u)
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]
variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
variable (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))

/-- The number of the `𝕜 i` that are equal to `ℝ`. -/
noncomputable def realCount : ℕ := (Finset.univ.filter fun i => Module.finrank ℝ (𝕜 i) = 1).card

/-- The number of the `𝕜 i` that are equal to `ℂ`. -/
noncomputable def complexCount : ℕ :=
  (Finset.univ.filter fun i => ¬Module.finrank ℝ (𝕜 i) = 1).card

variable {𝕜 V} in
include e in
/-- **The count for a product of places.** -/
theorem hasCount_unitary_pi {N : ℕ} (hN : ∀ i, N ≤ Module.finrank (𝕜 i) (V i)) :
    HasCount ℂ (commDer ℝ A) (unitarySubst ℝ A) N
      (placesSeries (realCount 𝕜) (complexCount 𝕜) N) := by
  let _ : DecidableEq ι := (Fintype.equivFin ι).decidableEq
  have : StarModule ℝ (∀ i, Module.End (𝕜 i) (V i)) :=
    Pi.instStarModuleForall (f := fun i => Module.End (𝕜 i) (V i)) (R := ℝ)
  have h : ∏ i, placeSeries (𝕜 i) N = placesSeries (realCount 𝕜) (complexCount 𝕜) N := by
    simp only [placeSeries, Finset.prod_ite, Finset.prod_const]
    rfl
  exact h ▸ (HasCount.herm_pi fun i => hasCount_unitary (𝕜 i) (V i) (hN i)).herm_congr e

end LieCohomology
