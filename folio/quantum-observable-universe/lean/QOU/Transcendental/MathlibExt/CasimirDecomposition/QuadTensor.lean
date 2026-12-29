import QOU.Transcendental.MathlibExt.CasimirDecomposition.InnerExactCoexact

/-!
# Exact and coexact forms with values in an orthogonal representation, step 9 of 14: `quad_tensor`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.quad_tensor`
-/

namespace MathlibExt.CasimirDecomposition

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set Function MeasureTheory Filter SmoothVectors EquivariantForms EquivariantDecomposition
  LieCohomology
open scoped Topology InnerProductSpace TensorProduct

variable {A H β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

variable {P : Submodule ℝ A} [Fintype β] {b : Module.Basis β ℝ P} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → P ≃ₗ[ℝ] P}

variable {K : LieSubalgebra ℝ A} {B : LinearMap.BilinForm ℝ A} {α : Type*} [Fintype α] {y : α → A}

variable [FiniteDimensional ℝ A]

/-- The Casimir tensor. -/
noncomputable def tensor (b : Module.Basis β ℝ P) (y : α → A) : A ⊗[ℝ] A :=
  ∑ i, (b i : A) ⊗ₜ[ℝ] (b i : A) - ∑ j, y j ⊗ₜ[ℝ] y j

omit [FiniteDimensional ℝ A] in
theorem quad_tensor (v : smoothVectors π) :
    quad π (tensor b y) v = casimir (smoothVectors π) (R := ℝ) y (fun i => (b i : A)) v := by
  rw [casimir_apply, tensor, map_sub, map_sum, map_sum, LinearMap.sub_apply, LinearMap.sum_apply,
    LinearMap.sum_apply]
  rfl

end MathlibExt.CasimirDecomposition
