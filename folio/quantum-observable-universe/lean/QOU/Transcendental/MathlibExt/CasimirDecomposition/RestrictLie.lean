import QOU.Transcendental.MathlibExt.CasimirDecomposition.IsEquivariant

/-!
# Exact and coexact forms with values in an orthogonal representation, step 5 of 14: `restrict_lie`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.restrict_lie`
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

omit [CompleteSpace A] in
theorem restrict_lie [CompleteSpace A] (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x) (k : U)
    (x : P) (w : smoothVectors π) :
    restrict π (k : Aˣ) ⁅(x : A), w⁆ = ⁅((a k : P →ₗ[ℝ] P) x : A), restrict π (k : Aˣ) w⁆ := by
  change _ = lieHom π (a k x : A) _
  rw [ha, lieHom_conj_apply]
  rfl

end MathlibExt.CasimirDecomposition
