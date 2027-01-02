import QOU.Transcendental.MathlibExt.CasimirDecomposition.MapTensor

/-!
# Exact and coexact forms with values in an orthogonal representation, step 11 of 14: `casimirForm_mem`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.casimirForm_mem`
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

/-- The Casimir operator maps a smooth form to the sum of a differential and a codifferential. -/
theorem casimirForm_mem (hC : IsCasimirFamily B K P y fun i => (b i : A))
    (hB : ∀ (k : Aˣ) x z, B (conj k x) (conj k z) = B x z)
    (ha : ∀ (k : U) x, (a k x : A) = conj (k : Aˣ) x)
    (hK : ∀ x ∈ K, ∃ k : ℝ → U, k 0 = 1 ∧ HasDerivAt (fun t => ((k t : Aˣ) : A)) x 0 ∧
      HasDerivAt (fun t => (↑(k t : Aˣ)⁻¹ : A)) (-x) 0)
    (ht : ∀ g : Aˣ, TensorProduct.map (conj g) (conj g) (tensor b y) = tensor b y)
    (F : smooth π b (n + 1) fun k => (a k : P →ₗ[ℝ] P)) :
    (casimirForm (tensor b y) ht F : Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P)) ∈
      exact π b n a ⊔ coexact π b (n + 1) a := by
  have hθ := formOf_isInvariant F
  have h₁ := isInvariant_formD ha (isInvariant_formDelta hC hB ha hθ)
  have h₂ := isInvariant_formDelta hC hB ha (isInvariant_formD ha hθ)
  have h₃ : ofInvariant b _ h₁ ∈ exact π b n a := ⟨_, isInvariant_formDelta hC hB ha hθ, fun _ =>
      rfl⟩
  have h₄ : ofInvariant b _ h₂ ∈ coexact π b (n + 1) a := ⟨_, isInvariant_formD ha hθ, fun _ => rfl⟩
  have h := hC.formD_formDelta (isEquivariant ha hK hθ)
  have h₅ : (casimirForm (tensor b y) ht F : Forms π b (n + 1) fun k => (a k : P →ₗ[ℝ] P)) =
      -(ofInvariant b _ h₁ + ofInvariant b _ h₂) := by
    refine Subtype.ext (PiLp.ext fun x => ?_)
    have h₆ : (ofInvariant b _ h₁).1 x + (ofInvariant b _ h₂).1 x =
        -(casimir (smoothVectors π) (R := ℝ) y (fun i => (b i : A))
          (formOf F fun i => b (x i)) : smoothVectors π).1 :=
      congrArg Subtype.val (DFunLike.congr_fun h fun i => b (x i))
    refine Eq.trans ?_ (neg_eq_iff_eq_neg.2 h₆).symm
    rw [casimirForm_apply, quad_tensor, ← formOf_basis]
  rw [h₅]
  exact neg_mem (add_mem (Submodule.mem_sup_left h₃) (Submodule.mem_sup_right h₄))

end MathlibExt.CasimirDecomposition
