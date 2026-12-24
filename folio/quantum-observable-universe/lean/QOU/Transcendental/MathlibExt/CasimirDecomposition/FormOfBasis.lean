import QOU.Transcendental.MathlibExt.CasimirDecomposition.LieDef

/-!
# Exact and coexact forms with values in an orthogonal representation, step 2 of 14: `formOf_basis`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.formOf_basis`
-/

namespace MathlibExt.CasimirDecomposition

open Set Function MeasureTheory Filter SmoothVectors EquivariantForms EquivariantDecomposition
  LieCohomology
open scoped Topology InnerProductSpace TensorProduct

variable {A H β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable {P : Submodule ℝ A} [Fintype β] {b : Module.Basis β ℝ P} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → P ≃ₗ[ℝ] P}

/-- Equivariance of a form with smooth values under the group. -/
def IsInvariant (a : U → P ≃ₗ[ℝ] P) (θ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π) : Prop :=
  ∀ (k : U) v, θ (fun i => a k (v i)) = restrict π (k : Aˣ) (θ v)

/-- The form with smooth values that belongs to a smooth element of the Hilbert space. -/
noncomputable def formOf (F : smooth π b n fun k => (a k : P →ₗ[ℝ] P)) :
    P [⋀^Fin n]→ₗ[ℝ] smoothVectors π where
  toFun v := ⟨toForm F.1 v, MultilinearValues.ext_mem b F.2 v⟩
  map_update_add' v i x y := Subtype.ext ((toForm F.1).map_update_add v i x y)
  map_update_smul' v i c x := Subtype.ext ((toForm F.1).map_update_smul v i c x)
  map_eq_zero_of_eq' v _ _ h hij := Subtype.ext ((toForm F.1).map_eq_zero_of_eq v h hij)

omit [CompleteSpace A] in
theorem formOf_basis (F : smooth π b n fun k => (a k : P →ₗ[ℝ] P)) (x : Fin n → β) :
    formOf F (fun i => b (x i)) = ⟨F.1.1 x, F.2 x⟩ := Subtype.ext (toForm_basis F.1 x)

end MathlibExt.CasimirDecomposition
