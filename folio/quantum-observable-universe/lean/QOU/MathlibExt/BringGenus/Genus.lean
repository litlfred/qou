import QOU.MathlibExt.BringGenus.Model
import QOU.MathlibExt.ConstantField.Main
import Mathlib.NumberTheory.Cyclotomic.Basic

/-!
# Bring's curve over any field in which `10 ≠ 0`

The fifth root of unity is removed by descent.

* `IsBring.baseChange`: an algebraic extension `K` of the constants keeps `IsBring`.
* `IsBring.closed'`: `k` is algebraically closed in `F`. The uniqueness of the model over
  `K = k(ζ₅)` extends every `τ ∈ Gal(K/k)` to an automorphism fixing `F`.
* `IsBring.genus_eq`: **`genus k F = 4` and `dim L(0) = 1`**, for every `x` that makes `F` a finite
  separable extension of `k(x)`.
* `IsBring.exists_equiv'`: the curve has one one-dimensional component over `k`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial TensorProduct

universe u v w

namespace RiemannRoch

/-! ### Transport -/

theorem BringEq.map {F L : Type*} [Field F] [Field L] {z : Fin 5 → F} (h : BringEq z)
    (φ : F →+* L) : BringEq fun i => φ (z i) where
  e1 := by simpa only [map_sum, map_zero] using congrArg φ h.e1
  e2 := by
    simpa only [bringE2, map_add, map_mul, map_zero] using congrArg φ h.e2
  e3 := by
    simpa only [bringE3, map_add, map_mul, map_zero] using congrArg φ h.e3

/-- Two homomorphisms that agree on `k` and on the ratios agree. -/
theorem IsBring.hom_ext {k F L : Type*} [Field k] [Field F] [Algebra k F] [Field L]
    {z : Fin 5 → F} (h : IsBring k z) (φ ψ : F →+* L)
    (hk : ∀ c, φ (algebraMap k F c) = ψ (algebraMap k F c))
    (hz : ∀ i j, φ (z i / z j) = ψ (z i / z j)) (f : F) : φ f = ψ f := by
  have hf : f ∈ IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) :=
    h.gen ▸ IntermediateField.mem_top
  induction hf using IntermediateField.adjoin_induction with
  | mem x hx => obtain ⟨⟨i, j⟩, rfl⟩ := hx; exact hz i j
  | algebraMap c => exact hk c
  | add x y _ _ hx hy => rw [map_add, map_add, hx, hy]
  | inv x _ hx => rw [map_inv₀, map_inv₀, hx]
  | mul x y _ _ hx hy => rw [map_mul, map_mul, hx, hy]

/-- Transport along an isomorphism that is `τ` on the constants. -/
theorem IsBring.twist {K L L' : Type*} [Field K] [Field L] [Algebra K L] [Field L'] [Algebra K L']
    (e : L ≃+* L') (τ : K ≃+* K) (he : ∀ c, e (algebraMap K L c) = algebraMap K L' (τ c))
    {z : Fin 5 → L} (h : IsBring K z) : IsBring K fun i => e (z i) where
  eqs := h.eqs.map (e : L →+* L')
  gen := by
    rw [eq_top_iff]
    rintro y -
    obtain ⟨f, rfl⟩ := e.surjective y
    have hf : f ∈ IntermediateField.adjoin K (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) :=
      h.gen ▸ IntermediateField.mem_top
    induction hf using IntermediateField.adjoin_induction with
    | mem x hx =>
      obtain ⟨⟨i, j⟩, rfl⟩ := hx
      exact IntermediateField.subset_adjoin K _ ⟨(i, j), (map_div₀ e _ _).symm⟩
    | algebraMap c => rw [he]; exact IntermediateField.algebraMap_mem _ _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | inv x _ hx => rw [map_inv₀]; exact inv_mem hx
    | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy
  trans := by
    obtain ⟨i, j, hij⟩ := h.trans
    refine ⟨i, j, fun hc => hij ?_⟩
    rw [← map_div₀] at hc
    exact (isAlgebraic_ringHom_iff_of_comp_eq τ (e : L →+* L') e.injective
      (RingHom.ext fun c => (he c).symm)).1 hc

theorem exists_twist {K : Type*} {L : Type u} [Field K] [Field L] [Algebra K L] (τ : K ≃+* K) :
    ∃ (L' : Type u) (_ : Field L') (_ : Algebra K L') (e : L ≃+* L'),
      ∀ c, e (algebraMap K L c) = algebraMap K L' (τ c) := by
  refine ⟨L, inferInstance, ((algebraMap K L).comp (τ.symm : K →+* K)).toAlgebra,
    RingEquiv.refl L, fun c => ?_⟩
  exact congrArg (algebraMap K L) (τ.symm_apply_apply c).symm

/-! ### Change of constants -/

section descent

variable {k : Type u} [Field k] {F : Type v} [Field F] [Algebra k F] {z : Fin 5 → F}
variable {K : Type w} [Field K] [Algebra k K]

theorem IsBring.baseChange [Algebra.IsAlgebraic k K] (h : IsBring k z) {L : Type*} [Field L]
    [Algebra k L] [Algebra K L] [Algebra F L] [IsScalarTower k K L] [IsScalarTower k F L]
    (hL : ∀ S : IntermediateField K L, (∀ f, algebraMap F L f ∈ S) → S = ⊤) :
    IsBring K fun i => algebraMap F L (z i) where
  eqs := h.eqs.map (algebraMap F L)
  gen := by
    refine hL _ fun f => ?_
    have hf : f ∈ IntermediateField.adjoin k (Set.range fun p : Fin 5 × Fin 5 => z p.1 / z p.2) :=
      h.gen ▸ IntermediateField.mem_top
    induction hf using IntermediateField.adjoin_induction with
    | mem x hx =>
      obtain ⟨⟨i, j⟩, rfl⟩ := hx
      exact IntermediateField.subset_adjoin K _ ⟨(i, j), (map_div₀ (algebraMap F L) _ _).symm⟩
    | algebraMap c =>
      rw [← IsScalarTower.algebraMap_apply k F L, IsScalarTower.algebraMap_apply k K L]
      exact IntermediateField.algebraMap_mem _ _
    | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
    | inv x _ hx => rw [map_inv₀]; exact inv_mem hx
    | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy
  trans := by
    obtain ⟨i, j, hij⟩ := h.trans
    refine ⟨i, j, fun hc => hij ?_⟩
    rw [← map_div₀] at hc
    exact (isAlgebraic_algebraMap_iff (algebraMap F L).injective).1 (hc.restrictScalars k)

variable (k F K) in
/-- A field generated by `K` and `F`. -/
theorem exists_compositum : ∃ (L : Type (max w v)) (_ : Field L) (_ : Algebra k L) (_ : Algebra K L)
    (_ : Algebra F L) (_ : IsScalarTower k K L) (_ : IsScalarTower k F L),
    ∀ S : IntermediateField K L, (∀ f, algebraMap F L f ∈ S) → S = ⊤ := by
  obtain ⟨M, hM⟩ := Ideal.exists_maximal (K ⊗[k] F)
  letI : Field (K ⊗[k] F ⧸ M) := Ideal.Quotient.field M
  let π : K ⊗[k] F →ₐ[k] K ⊗[k] F ⧸ M := Ideal.Quotient.mkₐ k M
  letI i1 : Algebra K (K ⊗[k] F ⧸ M) :=
    (π.comp Algebra.TensorProduct.includeLeft).toRingHom.toAlgebra
  letI i2 : Algebra F (K ⊗[k] F ⧸ M) :=
    (π.comp Algebra.TensorProduct.includeRight).toRingHom.toAlgebra
  refine ⟨K ⊗[k] F ⧸ M, inferInstance, inferInstance, i1, i2,
    IsScalarTower.of_algebraMap_eq fun c =>
      ((π.comp Algebra.TensorProduct.includeLeft).commutes c).symm,
    IsScalarTower.of_algebraMap_eq fun c =>
      ((π.comp Algebra.TensorProduct.includeRight).commutes c).symm, fun S hS => ?_⟩
  rw [eq_top_iff]
  rintro y -
  obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective y
  change π y ∈ S
  induction y with
  | zero => rw [map_zero]; exact zero_mem S
  | add a b ha hb => rw [map_add]; exact add_mem ha hb
  | tmul a b =>
    have : a ⊗ₜ[k] b = (a ⊗ₜ[k] (1 : F)) * ((1 : K) ⊗ₜ[k] b) := by
      rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]
    rw [this, map_mul]
    exact mul_mem (IntermediateField.algebraMap_mem S a) (hS b)

/-- Descent of the field of constants along a Galois extension containing `ζ₅`. -/
theorem IsBring.closed_of_galois [FiniteDimensional k K] [IsGalois k K] (h : IsBring k z) {ζ : K}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : K) ≠ 0) (h5 : (5 : K) ≠ 0) (f : F)
    (hf : IsAlgebraic k f) : f ∈ Set.range (algebraMap k F) := by
  obtain ⟨L, _, _, _, _, _, _, hL⟩ := exists_compositum k F K
  have hB : IsBring K fun i => algebraMap F L (z i) := h.baseChange hL
  have hf' : IsAlgebraic K (algebraMap F L f) :=
    ((isAlgebraic_algebraMap_iff (algebraMap F L).injective).2 hf).tower_top K
  obtain ⟨c, hc⟩ := hB.closed hζ h2 h5 _ hf'
  have hfix : ∀ τ : K ≃ₐ[k] K, τ c = c := fun τ => by
    obtain ⟨L', _, _, e, he⟩ := exists_twist (L := L) (τ : K ≃+* K)
    obtain ⟨ψ, hψ⟩ := hB.exists_equiv (hB.twist e _ he) hζ h2 h5
    have key := h.hom_ext ((e : L →+* L').comp (algebraMap F L))
      ((ψ : L →+* L').comp (algebraMap F L)) (fun a => ?_) (fun i j => ?_) f
    · have key' : e (algebraMap F L f) = ψ (algebraMap F L f) := key
      rw [← hc, he, ψ.commutes] at key'
      exact (algebraMap K L').injective key'
    · change e (algebraMap F L (algebraMap k F a)) = ψ (algebraMap F L (algebraMap k F a))
      rw [← IsScalarTower.algebraMap_apply k F L, IsScalarTower.algebraMap_apply k K L, he,
        ψ.commutes]
      exact congrArg _ (τ.commutes a)
    · change e (algebraMap F L (z i / z j)) = ψ (algebraMap F L (z i / z j))
      rw [map_div₀ (algebraMap F L), hψ, map_div₀ e]
  obtain ⟨a, rfl⟩ := (IsGalois.mem_range_algebraMap_iff_fixed c).2 hfix
  refine ⟨a, (algebraMap F L).injective ?_⟩
  rw [← hc, ← IsScalarTower.algebraMap_apply k F L, ← IsScalarTower.algebraMap_apply k K L]

/-- The cyclotomic field supplies the root of unity. -/
theorem exists_galois_zeta (k : Type u) [Field k] (h5 : (5 : k) ≠ 0) :
    ∃ (K : Type u) (_ : Field K) (_ : Algebra k K) (_ : FiniteDimensional k K) (_ : IsGalois k K)
      (ζ : K), IsPrimitiveRoot ζ 5 := by
  haveI : NeZero ((5 : ℕ) : k) := ⟨by exact_mod_cast h5⟩
  haveI : IsGalois k (CyclotomicField 5 k) := IsCyclotomicExtension.isGalois {5} k _
  haveI : FiniteDimensional k (CyclotomicField 5 k) :=
    IsCyclotomicExtension.finiteDimensional {5} k _
  obtain ⟨ζ, hζ⟩ := IsCyclotomicExtension.exists_isPrimitiveRoot k (CyclotomicField 5 k)
    (Set.mem_singleton 5) (by norm_num)
  exact ⟨CyclotomicField 5 k, inferInstance, inferInstance, inferInstance, inferInstance, ζ, hζ⟩

theorem ofNat_ne_zero_of {n : ℕ} [n.AtLeastTwo] (h : (OfNat.ofNat n : k) ≠ 0) :
    (OfNat.ofNat n : K) ≠ 0 := by
  have := (_root_.map_ne_zero (algebraMap k K)).2 h; rwa [map_ofNat] at this

/-- **`k` is algebraically closed in the function field of Bring's curve.** -/
theorem IsBring.closed' (h : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) (f : F)
    (hf : IsAlgebraic k f) : f ∈ Set.range (algebraMap k F) := by
  obtain ⟨K, _, _, _, _, ζ, hζ⟩ := exists_galois_zeta k h5
  exact h.closed_of_galois hζ (ofNat_ne_zero_of h2) (ofNat_ne_zero_of h5) f hf

/-- **Uniqueness over `k`.** -/
theorem IsBring.exists_equiv' (h : IsBring k z) {F₂ : Type*} [Field F₂] [Algebra k F₂]
    {z₂ : Fin 5 → F₂} (h₂ : IsBring k z₂) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ ψ : F ≃ₐ[k] F₂, ∀ i j, ψ (z i / z j) = z₂ i / z₂ j := by
  obtain ⟨K, _, _, _, _, ζ, hζ⟩ := exists_galois_zeta k h5
  haveI : Algebra.IsAlgebraic k K := Algebra.IsAlgebraic.of_finite k K
  obtain ⟨L, _, _, _, _, _, _, hL⟩ := exists_compositum k F K
  obtain ⟨L₂, _, _, _, _, _, _, hL₂⟩ := exists_compositum k F₂ K
  have hB : IsBring K fun i => algebraMap F L (z i) := h.baseChange hL
  have hB₂ : IsBring K fun i => algebraMap F₂ L₂ (z₂ i) := h₂.baseChange hL₂
  obtain ⟨ψ, hψ⟩ := hB.exists_equiv hB₂ hζ (ofNat_ne_zero_of h2) (ofNat_ne_zero_of h5)
  let φ : F →ₐ[k] L₂ := (ψ.toAlgHom.restrictScalars k).comp (IsScalarTower.toAlgHom k F L)
  let φ₂ : F₂ →ₐ[k] L₂ := IsScalarTower.toAlgHom k F₂ L₂
  have hφ : ∀ i j, φ (z i / z j) = φ₂ (z₂ i / z₂ j) := fun i j => by
    change ψ (algebraMap F L (z i / z j)) = algebraMap F₂ L₂ (z₂ i / z₂ j)
    rw [map_div₀ (algebraMap F L), hψ, map_div₀ (algebraMap F₂ L₂)]
  have hr : φ.fieldRange = φ₂.fieldRange := by
    rw [AlgHom.fieldRange_eq_map, AlgHom.fieldRange_eq_map, ← h.gen, ← h₂.gen,
      IntermediateField.adjoin_map, IntermediateField.adjoin_map, ← Set.range_comp,
      ← Set.range_comp]
    congr 2
    funext p
    exact hφ p.1 p.2
  let e₁ := AlgEquiv.ofInjectiveField φ
  let e₂ := AlgEquiv.ofInjectiveField φ₂
  refine ⟨(e₁.trans (IntermediateField.equivOfEq hr)).trans e₂.symm, fun i j => ?_⟩
  change e₂.symm _ = _
  rw [AlgEquiv.symm_apply_eq]
  exact Subtype.ext (hφ i j)

attribute [local instance] Algebra.TensorProduct.rightAlgebra in
/-- **Bring's curve has genus 4 over every field in which `10 ≠ 0`**, whatever coordinate `x`
makes `F` a finite separable extension of `k(x)`, and its constants are `k`. -/
theorem IsBring.genus_eq [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
    [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F] (h : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    genus k F = 4 ∧ constDeg k F = 1 := by
  have hcl := h.closed' h2 h5
  constructor
  · obtain ⟨K, _, _, _, hG, ζ, hζ⟩ := exists_galois_zeta k h5
    haveI : Algebra.IsAlgebraic k K := Algebra.IsAlgebraic.of_finite k K
    haveI : Algebra.IsSeparable k K := hG.to_isSeparable
    letI : Field (K ⊗[k] F) := (ConstExt.isField_tensor K hcl).toField
    obtain ⟨_, _, _, _, _, _, _, -, hg, -⟩ := ConstExt.exists_functionField k F K (K ⊗[k] F)
    have hB : IsBring K fun i => algebraMap F (K ⊗[k] F) (z i) := h.baseChange fun S hS => by
      rw [eq_top_iff]
      rintro y -
      induction y with
      | zero => exact zero_mem S
      | add a b ha hb => exact add_mem ha hb
      | tmul a b =>
        have : a ⊗ₜ[k] b = (a ⊗ₜ[k] (1 : F)) * ((1 : K) ⊗ₜ[k] b) := by
          rw [Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]
        rw [this]
        exact mul_mem (IntermediateField.algebraMap_mem S a) (hS b)
    obtain ⟨x, t, hm, -⟩ := hB.exists_model hζ (ofNat_ne_zero_of h2) (ofNat_ne_zero_of h5)
    exact hg.symm.trans (genus_eq_of_model hm hζ (ofNat_ne_zero_of h2) (ofNat_ne_zero_of h5)
      AlgEquiv.refl).1
  · rw [constDeg_eq]
    refine IntermediateField.finrank_eq_one_iff.2 (eq_bot_iff.2 fun f hf => ?_)
    exact IntermediateField.mem_bot.2 (hcl f (mem_algebraicClosure_iff.1 hf))

end descent

end RiemannRoch
