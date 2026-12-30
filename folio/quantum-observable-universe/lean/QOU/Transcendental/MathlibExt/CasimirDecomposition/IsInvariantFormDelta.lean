import QOU.Transcendental.MathlibExt.CasimirDecomposition.IsInvariantFormD

/-!
# Exact and coexact forms with values in an orthogonal representation, step 7 of 14: `isInvariant_formDelta`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.isInvariant_formDelta`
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

omit [FiniteDimensional ℝ A] in
theorem isInvariant_formDelta (hC : IsCasimirFamily B K P y fun i => (b i : A))
    (hB : ∀ (k : Aˣ) x z, B (conj k x) (conj k z) = B x z)
    (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x)
    {θ : P [⋀^Fin (n + 1)]→ₗ[ℝ] smoothVectors π} (hθ : IsInvariant a θ) :
    IsInvariant a (formDelta b θ) := fun k v =>
  EquivariantFormAdjoint.formDelta_comp (B := B.compl₁₂ P.subtype P.subtype)
    (fun x z => hC.symm x z)
    (fun x => Subtype.ext ((AddSubmonoidClass.coe_finset_sum _ _).trans (hC.sum_P x x.2)))
    (τ := a k) (fun x z => by
      change B (a k x : A) (a k z : A) = B x z
      rw [ha, ha, hB]) (restrict_lie ha k) (hθ k) v

end MathlibExt.CasimirDecomposition
