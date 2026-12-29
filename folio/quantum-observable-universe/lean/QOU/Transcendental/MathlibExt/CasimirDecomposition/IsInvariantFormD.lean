import QOU.Transcendental.MathlibExt.CasimirDecomposition.RestrictLie

/-!
# Exact and coexact forms with values in an orthogonal representation, step 6 of 14: `isInvariant_formD`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.isInvariant_formD`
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

theorem isInvariant_formD (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x)
    {θ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π} (hθ : IsInvariant a θ) : IsInvariant a (formD θ) :=
  fun k v => EquivariantFormAdjoint.formD_comp (restrict_lie ha k) (hθ k) v

end MathlibExt.CasimirDecomposition
