import QOU.Transcendental.MathlibExt.CasimirDecomposition.IsInvariantFormDelta

/-!
# Exact and coexact forms with values in an orthogonal representation, step 8 of 14: `inner_exact_coexact`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.inner_exact_coexact`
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

/-- The differentials are orthogonal to the codifferentials. -/
theorem inner_exact_coexact (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ)
    (hC : IsCasimirFamily B K P y fun i => (b i : A)) (hKP : IsCompl K.toSubmodule P)
    (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x)
    (hK : ∀ x ∈ K, ∃ k : ℝ → U, k 0 = 1 ∧ HasDerivAt (fun t => ((k t : Aˣ) : A)) x 0 ∧
      HasDerivAt (fun t => (↑(k t : Aˣ)⁻¹ : A)) (-x) 0)
    {F G : Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P)} (hF : F ∈ exact π b n a)
    (hG : G ∈ coexact π b (n + 1) a) : ⟪F, G⟫_ℝ = 0 := by
  obtain ⟨φ, hφ, h⟩ := hF
  obtain ⟨ψ, hψ, h'⟩ := hG
  have h₁ := EquivariantFormAdjoint.sum_formD (g := bilinFormOfRealInner (F := smoothVectors π))
    (e := b) (fun x u w => inner_lieHom_left hπ (x : A) u w) (formD φ) ψ
  rw [EquivariantFormD.formD_formD
    ⟨hKP, hC.lie_KP, hC.lie_PP, fun g => g.elim, fun g => g.elim⟩ (isEquivariant ha hK hφ)] at h₁
  simp only [AlternatingMap.zero_apply, map_zero, LinearMap.zero_apply, Finset.sum_const_zero] at h₁
  refine Eq.trans ?_ ((eq_zero_or_eq_zero_of_smul_eq_zero h₁.symm).resolve_left (Nat.succ_ne_zero _))
  refine (PiLp.inner_apply _ _).trans (Finset.sum_congr rfl fun x _ => ?_)
  rw [h, h']
  rfl

end MathlibExt.CasimirDecomposition
