import Mathlib.RingTheory.IsTensorProduct
import Mathlib.RingTheory.Trace.Basic
import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.RingTheory.TensorProduct.Free

/-!
# Integral closures commute with separable algebraic extensions of the constants

Let `K / k` be a separable algebraic field extension and `A → B` any map of commutative
`k`-algebras. If `B' = K ⊗ B`, an element of `B'` is integral over `A` exactly when it is a
`K`-combination of elements of `B` that are integral over `A`.

For finite `K / k` the reason is the trace: if `z = ∑ xᵢ ⊗ bᵢ` for a basis `b` of `K / k`, then
`xᵢ` is the trace of `bᵢ* z`, `b*` the dual basis, that is, the sum of the conjugates
`σ(bᵢ*) σ(z)`, each of which is integral. A general `K` is the union of its finite subextensions.
-/

set_option autoImplicit false

open TensorProduct

namespace ConstExt

variable {k : Type*} [Field k] {A B : Type*} [CommRing A] [CommRing B] [Algebra k A]
  [Algebra k B] [Algebra A B] [IsScalarTower k A B]

section finite

variable {K : Type*} [Field K] [Algebra k K]

/-- The coordinates of an integral element of `B ⊗ K` in a basis of `K / k` are integral. -/
theorem isIntegral_coord [FiniteDimensional k K] [Algebra.IsSeparable k K] {ι : Type*}
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι k K) (x : ι → B)
    (h : IsIntegral A (∑ i, x i ⊗ₜ[k] b i : B ⊗[k] K)) (i : ι) : IsIntegral A (x i) := by
  let Ω := AlgebraicClosure k
  let d := (Algebra.traceForm k K).dualBasis (traceForm_nondegenerate k K) b
  let φ : (K →ₐ[k] Ω) → (B ⊗[k] K →ₐ[A] B ⊗[k] Ω) := fun σ =>
    Algebra.TensorProduct.map (AlgHom.id A B) σ
  have key : (algebraMap B (B ⊗[k] Ω)) (x i) =
      ∑ σ : K →ₐ[k] Ω, ((1 : B) ⊗ₜ[k] σ (d i)) * φ σ (∑ j, x j ⊗ₜ[k] b j) := by
    have h1 : ∀ σ : K →ₐ[k] Ω, ((1 : B) ⊗ₜ[k] σ (d i)) * φ σ (∑ j, x j ⊗ₜ[k] b j) =
        ∑ j, x j ⊗ₜ[k] σ (d i * b j) := by
      intro σ
      rw [map_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp [φ]
    simp_rw [h1]
    rw [Finset.sum_comm]
    have h2 : ∀ j, ∑ σ : K →ₐ[k] Ω, x j ⊗ₜ[k] σ (d i * b j) =
        if j = i then x i ⊗ₜ[k] (1 : Ω) else 0 := by
      intro j
      rw [← TensorProduct.tmul_sum, ← trace_eq_sum_embeddings Ω]
      have := LinearMap.BilinForm.apply_dualBasis_left
        (traceForm_nondegenerate k K) b i j
      rw [Algebra.traceForm_apply] at this
      rw [this]
      split_ifs with hji
      · rw [hji, map_one]
      · rw [map_zero, tmul_zero]
    simp_rw [h2]
    simp [Algebra.TensorProduct.algebraMap_apply]
  have hint : IsIntegral A ((algebraMap B (B ⊗[k] Ω)) (x i)) := by
    rw [key]
    refine IsIntegral.sum _ fun σ _ => IsIntegral.mul ?_ (h.map (φ σ))
    have : IsIntegral k ((Algebra.TensorProduct.includeRight : Ω →ₐ[k] B ⊗[k] Ω) (σ (d i))) :=
      ((Algebra.IsIntegral.isIntegral (d i)).map σ).map _
    exact this.tower_top
  refine (isIntegral_algHom_iff (IsScalarTower.toAlgHom A B (B ⊗[k] Ω)) ?_).1 hint
  exact Algebra.TensorProduct.includeLeft_injective (S := B) (algebraMap k Ω).injective

end finite

variable {K : Type*} [Field K] [Algebra k K] [Algebra.IsAlgebraic k K]

/-- Every element of `B ⊗ K` lives over a finite subextension of `K / k`. -/
theorem exists_finite_subext (z : B ⊗[k] K) : ∃ E : IntermediateField k K,
    FiniteDimensional k E ∧ ∃ w : B ⊗[k] E,
      Algebra.TensorProduct.map (AlgHom.id B B) E.val w = z := by
  induction z using TensorProduct.induction_on with
  | zero => exact ⟨⊥, inferInstance, 0, map_zero _⟩
  | tmul x y =>
    refine ⟨IntermediateField.adjoin k {y},
      IntermediateField.adjoin.finiteDimensional (Algebra.IsIntegral.isIntegral y),
      x ⊗ₜ ⟨y, IntermediateField.mem_adjoin_simple_self k y⟩, by simp⟩
  | add z₁ z₂ h₁ h₂ =>
    obtain ⟨E₁, _, w₁, rfl⟩ := h₁
    obtain ⟨E₂, _, w₂, rfl⟩ := h₂
    refine ⟨E₁ ⊔ E₂, inferInstance,
      Algebra.TensorProduct.map (AlgHom.id B B) (IntermediateField.inclusion le_sup_left) w₁ +
      Algebra.TensorProduct.map (AlgHom.id B B) (IntermediateField.inclusion le_sup_right) w₂, ?_⟩
    rw [map_add, ← AlgHom.comp_apply, ← AlgHom.comp_apply, ← Algebra.TensorProduct.map_comp,
      ← Algebra.TensorProduct.map_comp]
    rfl

omit [Algebra.IsAlgebraic k K] in
theorem map_val_injective (E : IntermediateField k K) :
    Function.Injective (Algebra.TensorProduct.map (AlgHom.id B B) E.val) := by
  have : Function.Injective (LinearMap.lTensor B E.val.toLinearMap) :=
    Module.Flat.lTensor_preserves_injective_linearMap _ E.val.injective
  exact this

variable (k K) in
/-- **Integral closures commute with separable algebraic extensions of the constants.**
In `B' = K ⊗ B`, every element integral over `A` is a `K`-combination of elements of `B` that
are integral over `A`. -/
theorem mem_span_of_isIntegral [Algebra.IsSeparable k K] {B' : Type*} [CommRing B']
    [Algebra k B'] [Algebra B B'] [Algebra K B'] [Algebra A B'] [IsScalarTower k B B']
    [IsScalarTower k K B'] [IsScalarTower A B B'] [Algebra.IsPushout k K B B'] {z : B'}
    (hz : IsIntegral A z) :
    z ∈ Submodule.span K (algebraMap B B' '' {b | IsIntegral A b}) := by
  haveI : Algebra.IsPushout k B K B' := Algebra.IsPushout.symm inferInstance
  let e := Algebra.IsPushout.equiv k B K B'
  obtain ⟨E, _, w, hw⟩ := exists_finite_subext (e.symm z)
  have hwi : IsIntegral A w := by
    refine (isIntegral_algHom_iff ((Algebra.TensorProduct.map (AlgHom.id B B) E.val).restrictScalars
      A) (map_val_injective E)).1 ?_
    change IsIntegral A (Algebra.TensorProduct.map (AlgHom.id B B) E.val w)
    rw [hw]
    exact hz.map (e.symm.toAlgHom.restrictScalars A)
  let b := Module.finBasis k E
  obtain ⟨x, rfl⟩ : ∃ x : Fin _ → B, w = ∑ i, x i ⊗ₜ[k] b i := by
    let c := Algebra.TensorProduct.basis B b
    refine ⟨fun i => c.repr w i, ?_⟩
    conv_lhs => rw [← c.sum_repr w]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [c, Algebra.TensorProduct.basis_apply, TensorProduct.smul_tmul']
  have hx := isIntegral_coord b x hwi
  have : z = ∑ i, (b i : K) • algebraMap B B' (x i) := by
    rw [← e.apply_symm_apply z, ← hw, map_sum, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp [e, Algebra.IsPushout.equiv_tmul, Algebra.smul_def, mul_comm]
  rw [this]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, hx i, rfl⟩)

variable (k K) in
/-- The converse: a `K`-combination of elements integral over `A` is integral over `A`. -/
theorem isIntegral_of_mem_span {B' : Type*} [CommRing B']
    [Algebra k B'] [Algebra B B'] [Algebra K B'] [Algebra A B'] [IsScalarTower k B B']
    [IsScalarTower k K B'] [IsScalarTower A B B'] {z : B'}
    (hz : z ∈ Submodule.span K (algebraMap B B' '' {b | IsIntegral A b})) : IsIntegral A z := by
  haveI : IsScalarTower k A B' := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k B B', IsScalarTower.algebraMap_apply k A B,
      IsScalarTower.algebraMap_apply A B B']
  induction hz using Submodule.span_induction with
  | mem x hx => obtain ⟨b, hb, rfl⟩ := hx; exact hb.map (IsScalarTower.toAlgHom A B B')
  | zero => exact isIntegral_zero
  | add x y _ _ hx hy => exact hx.add hy
  | smul c x _ hx =>
    rw [Algebra.smul_def]
    refine IsIntegral.mul ?_ hx
    have : IsIntegral k (algebraMap K B' c) :=
      (Algebra.IsIntegral.isIntegral (R := k) c).map (IsScalarTower.toAlgHom k K B')
    exact this.tower_top

end ConstExt
