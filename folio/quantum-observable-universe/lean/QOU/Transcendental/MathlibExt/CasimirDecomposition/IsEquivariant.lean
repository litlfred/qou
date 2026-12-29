import QOU.Transcendental.MathlibExt.CasimirDecomposition.FormOfIsInvariant

/-!
# Exact and coexact forms with values in an orthogonal representation, step 4 of 14: `isEquivariant`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.isEquivariant`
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

/-- The element of the Hilbert space that belongs to a form with smooth values. -/
noncomputable def ofInvariant (b : Module.Basis β ℝ P) (θ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π)
    (hθ : IsInvariant a θ) : Forms π b n fun k => (a k : P →ₗ[ℝ] P) :=
  ofForm ((smoothVectors π).subtype.compAlternatingMap θ) fun k v => congrArg Subtype.val (hθ k v)

variable (π b n a) in
/-- The differentials of smooth forms. -/
def exact : Submodule ℝ (Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P)) where
  carrier := {F | ∃ φ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π, IsInvariant a φ ∧
    ∀ x, F.1 x = formD φ fun i => b (x i)}
  zero_mem' := ⟨0, fun k v => (map_zero (restrict π (k : Aˣ))).symm, fun x => by
    rw [formD_apply]
    simp only [AlternatingMap.zero_apply, lie_zero, smul_zero, Finset.sum_const_zero]
    rfl⟩
  add_mem' := by
    rintro F G ⟨φ, hφ, h⟩ ⟨ψ, hψ, h'⟩
    refine ⟨φ + ψ, fun k v => ?_, fun x => ?_⟩
    · rw [AlternatingMap.add_apply, AlternatingMap.add_apply, map_add, hφ, hψ]
    · refine (congrArg₂ (· + ·) (h x) (h' x)).trans ?_
      simp only [formD_apply, AlternatingMap.add_apply, lie_add, smul_add, Finset.sum_add_distrib]
      rfl
  smul_mem' := by
    rintro c F ⟨φ, hφ, h⟩
    refine ⟨c • φ, fun k v => ?_, fun x => ?_⟩
    · rw [AlternatingMap.smul_apply, AlternatingMap.smul_apply, map_smul, hφ]
    · refine (congrArg (c • ·) (h x)).trans ?_
      simp only [formD_apply, AlternatingMap.smul_apply, lie_smul]
      rw [← Submodule.coe_smul, Finset.smul_sum]
      exact congrArg Subtype.val (Finset.sum_congr rfl fun i _ => smul_comm _ _ _)

variable (π b n a) in
/-- The codifferentials of smooth forms. -/
def coexact : Submodule ℝ (Forms π b n fun k => (a k : P →ₗ[ℝ] P)) where
  carrier := {F | ∃ ψ : P [⋀^Fin (n + 1)]→ₗ[ℝ] smoothVectors π, IsInvariant a ψ ∧
    ∀ x, F.1 x = formDelta b ψ fun i => b (x i)}
  zero_mem' := ⟨0, fun k v => (map_zero (restrict π (k : Aˣ))).symm, fun x => by
    rw [formDelta_apply]
    simp only [AlternatingMap.zero_apply, lie_zero, Finset.sum_const_zero, neg_zero]
    rfl⟩
  add_mem' := by
    rintro F G ⟨φ, hφ, h⟩ ⟨ψ, hψ, h'⟩
    refine ⟨φ + ψ, fun k v => ?_, fun x => ?_⟩
    · rw [AlternatingMap.add_apply, AlternatingMap.add_apply, map_add, hφ, hψ]
    · refine (congrArg₂ (· + ·) (h x) (h' x)).trans ?_
      simp only [formDelta_apply, AlternatingMap.add_apply, lie_add, Finset.sum_add_distrib,
          neg_add]
      rfl
  smul_mem' := by
    rintro c F ⟨φ, hφ, h⟩
    refine ⟨c • φ, fun k v => ?_, fun x => ?_⟩
    · rw [AlternatingMap.smul_apply, AlternatingMap.smul_apply, map_smul, hφ]
    · refine (congrArg (c • ·) (h x)).trans ?_
      simp only [formDelta_apply, AlternatingMap.smul_apply, lie_smul]
      rw [← Submodule.coe_smul, smul_neg, Finset.smul_sum]

variable {K : LieSubalgebra ℝ A} {B : LinearMap.BilinForm ℝ A} {α : Type*} [Fintype α] {y : α → A}

/-- A form that is equivariant under the group is equivariant under the Lie algebra. -/
theorem isEquivariant [FiniteDimensional ℝ P] (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x)
    (hK : ∀ x ∈ K, ∃ k : ℝ → U, k 0 = 1 ∧ HasDerivAt (fun t => ((k t : Aˣ) : A)) x 0 ∧
      HasDerivAt (fun t => (↑(k t : Aˣ)⁻¹ : A)) (-x) 0)
    {θ : P [⋀^Fin n]→ₗ[ℝ] smoothVectors π} (hθ : IsInvariant a θ) : IsEquivariant K θ := by
  intro x hx v u hu
  obtain ⟨k, hk₀, hk, hk'⟩ := hK x hx
  have h := lieHom_eq_sum_update (π := π)
    ((smoothVectors π).subtype.compAlternatingMap θ).toMultilinearMap (fun v => (θ v).2)
    (k := fun t => (k t : Aˣ)) (congrArg Subtype.val hk₀) hk hk'
    (fun t z hz => by
      have h₁ := (a (k t) ⟨z, hz⟩).2
      rw [ha] at h₁
      exact h₁)
    (fun t w => (congrArg (fun w' => (θ w' : H)) (funext fun i =>
      (Subtype.ext (ha (k t) (w i)).symm))).trans (congrArg Subtype.val (hθ (k t) w))) v u hu
  refine Subtype.ext (h.trans ?_)
  rw [AddSubmonoidClass.coe_finset_sum]
  rfl

end MathlibExt.CasimirDecomposition
