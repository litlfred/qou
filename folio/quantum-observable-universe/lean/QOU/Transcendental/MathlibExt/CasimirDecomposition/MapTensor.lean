import QOU.Transcendental.MathlibExt.CasimirDecomposition.QuadTensor

/-!
# Exact and coexact forms with values in an orthogonal representation, step 10 of 14: `map_tensor`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.map_tensor`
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

omit [FiniteDimensional ℝ A] [CompleteSpace A] in
theorem map_tensor (hC : IsCasimirFamily B K P y fun i => (b i : A))
    (hKP : IsCompl K.toSubmodule P) (hB₀ : ∀ x ∈ K, ∀ z ∈ P, B x z = 0)
    (hB : ∀ (k : Aˣ) x z, B (conj k x) (conj k z) = B x z) (g : Aˣ) :
    TensorProduct.map (conj g) (conj g) (tensor b y) = tensor b y := by
  let z : β ⊕ α → A := Sum.elim (fun i => (b i : A)) y
  let z' : β ⊕ α → A := Sum.elim (fun i => (b i : A)) fun j => -y j
  have ht : tensor b y = ∑ i, z i ⊗ₜ[ℝ] z' i := by
    rw [Fintype.sum_sum_type]
    simp only [z, z', Sum.elim_inl, Sum.elim_inr, TensorProduct.tmul_neg, Finset.sum_neg_distrib,
      ← sub_eq_add_neg]
    rfl
  have h (x : A) : ∑ i, B x (b i) • (b i : A) - ∑ j, B x (y j) • y j = x := by
    obtain ⟨u, hu, v, hv, rfl⟩ := Submodule.mem_sup.1 (hKP.sup_eq_top ▸ Submodule.mem_top (x := x))
    simp only [map_add, LinearMap.add_apply, add_smul, Finset.sum_add_distrib]
    rw [hC.sum_P v hv, hC.sum_K u hu, Finset.sum_eq_zero fun i _ => by rw
        [hB₀ u hu _ (b i).2, zero_smul],
      Finset.sum_eq_zero fun j _ => by rw [hC.symm, hB₀ _ (hC.mem_K j) v hv, zero_smul]]
    abel
  let f : A ≃ₗ[ℝ] A := LinearEquiv.ofLinear (conj g) (conj g⁻¹)
    (LinearMap.ext fun x => by simp [conj, mul_assoc])
    (LinearMap.ext fun x => by simp [conj, mul_assoc])
  rw [ht]
  refine InvariantTensor.map_sum_tmul (B := B) hC.symm (fun x => ?_) (fun x => ?_) f (hB g)
  · rw [Fintype.sum_sum_type]
    simp only [z, z', Sum.elim_inl, Sum.elim_inr, map_neg, neg_smul, Finset.sum_neg_distrib,
      ← sub_eq_add_neg]
    exact h x
  · rw [Fintype.sum_sum_type]
    simp only [z, z', Sum.elim_inl, Sum.elim_inr, smul_neg, Finset.sum_neg_distrib,
      ← sub_eq_add_neg]
    exact h x

end MathlibExt.CasimirDecomposition
