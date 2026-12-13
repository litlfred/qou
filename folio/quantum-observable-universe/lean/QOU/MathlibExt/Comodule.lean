import Mathlib.LinearAlgebra.TensorProduct.Associator
import QOU.MathlibExt.ConvolutionDual

/-!
# Comodules over a coalgebra

Mathlib has coalgebras and bialgebras but no comodules. This file adds the
minimum needed to talk about a coaction of the aether: left comodules, their
morphisms, the action of the convolution algebra on a comodule, and the tensor
product of two comodules over a bialgebra.

* `Comodule K A M`: a counital, coassociative coaction `δ : M → A ⊗ M`
  (Sweedler, *Hopf algebras*, §2.0; Montgomery, *Hopf algebras and their actions
  on rings*, Def. 1.6.2).
* `Comodule.act x`: the action `m ↦ (x ⊗ id)(δ m)` of a functional `x`. It is
  unital and reverses convolution, `act (y ⋆ x) = act x ∘ act y`
  (`Comodule.act_mul`), so a left comodule is a right module over the dual
  algebra (Montgomery, Lemma 1.6.4).
* `Comodule.IsHom f`: `δ ∘ f = (id ⊗ f) ∘ δ`. A comodule map commutes with the
  action of every functional (`Comodule.IsHom.comm_act`).
* `Comodule.tensor`: the tensor coaction `m ⊗ n ↦ Σ a₁ a₂ ⊗ m' ⊗ n'` over a
  bialgebra, with both comodule axioms proved (`Comodule.tensorComodule`).

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.MathlibExt

open TensorProduct Coalgebra

universe u v w

/-- A left comodule over a coalgebra `A`: a coassociative, counital coaction. -/
class Comodule (K : Type u) (A : Type v) (M : Type w) [CommRing K] [AddCommGroup A] [Module K A]
    [Coalgebra K A] [AddCommGroup M] [Module K M] where
  /-- The coaction. -/
  coact : M →ₗ[K] A ⊗[K] M
  /-- Coassociativity. -/
  coassoc : (TensorProduct.assoc K A A M).toLinearMap ∘ₗ LinearMap.rTensor M comul ∘ₗ coact =
    LinearMap.lTensor A coact ∘ₗ coact
  /-- Counitality. -/
  counit_coact : (TensorProduct.lid K M).toLinearMap ∘ₗ LinearMap.rTensor M counit ∘ₗ coact =
    LinearMap.id

namespace Comodule

variable {K : Type u} {A : Type v} [CommRing K] [AddCommGroup A] [Module K A] [Coalgebra K A]
variable {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]

/-- The action of a functional on the dual: `m ↦ (x ⊗ id)(δ m)`. -/
noncomputable def actOf (δ : M →ₗ[K] A ⊗[K] M) (x : A →ₗ[K] K) : M →ₗ[K] M :=
  (TensorProduct.lid K M).toLinearMap ∘ₗ LinearMap.rTensor M x ∘ₗ δ

/-- The action of the convolution algebra on a comodule. -/
noncomputable def act [Comodule K A M] (x : ConvDual K A) : M →ₗ[K] M :=
  actOf (coact (K := K) (A := A)) (ConvDual.toLinearMap x)

theorem act_one [Comodule K A M] : act (M := M) (1 : ConvDual K A) = LinearMap.id :=
  counit_coact

/-- A linear map between comodules is a comodule map. -/
def IsHom [Comodule K A M] [Comodule K A N] (f : M →ₗ[K] N) : Prop :=
  coact (K := K) (A := A) ∘ₗ f = LinearMap.lTensor A f ∘ₗ coact

omit [Coalgebra K A] in
/-- A map intertwining two coactions commutes with the action of every functional. -/
theorem actOf_comm (δM : M →ₗ[K] A ⊗[K] M) (δN : N →ₗ[K] A ⊗[K] N) (x : A →ₗ[K] K)
    (f : M →ₗ[K] N) (hf : δN ∘ₗ f = LinearMap.lTensor A f ∘ₗ δM) :
    f ∘ₗ actOf δM x = actOf δN x ∘ₗ f := by
  apply LinearMap.ext; intro m
  have h := LinearMap.congr_fun hf m
  simp only [LinearMap.comp_apply] at h
  simp only [actOf, LinearMap.comp_apply, LinearEquiv.coe_coe, h]
  induction δM m using TensorProduct.induction_on with
  | zero => simp
  | add t₁ t₂ h₁ h₂ => simp only [map_add, h₁, h₂]
  | tmul a m => simp

/-- **A comodule map commutes with the action of every functional.** -/
theorem IsHom.comm_act [Comodule K A M] [Comodule K A N] {f : M →ₗ[K] N} (hf : IsHom (K := K)
    (A := A) f) (x : ConvDual K A) : f ∘ₗ act x = act x ∘ₗ f :=
  actOf_comm _ _ _ f hf

/-- **The action reverses convolution:** `act (y ⋆ x) = act x ∘ act y`. -/
theorem act_mul [Comodule K A M] (x y : ConvDual K A) :
    act (M := M) (y * x) = act x ∘ₗ act y := by
  set G : A ⊗[K] (A ⊗[K] M) →ₗ[K] M :=
    (TensorProduct.lid K M).toLinearMap ∘ₗ
      LinearMap.rTensor M (LinearMap.mul' K K ∘ₗ TensorProduct.map (ConvDual.toLinearMap y)
        (ConvDual.toLinearMap x)) ∘ₗ (TensorProduct.assoc K A A M).symm.toLinearMap with hG
  have h1 : act (M := M) (y * x) =
      G ∘ₗ (TensorProduct.assoc K A A M).toLinearMap ∘ₗ LinearMap.rTensor M comul ∘ₗ
        coact (K := K) (A := A) := by
    apply LinearMap.ext; intro m
    simp only [act, actOf, hG, LinearMap.comp_apply, LinearEquiv.coe_coe]
    induction coact (K := K) (A := A) m using TensorProduct.induction_on with
    | zero => simp
    | add t₁ t₂ h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul a m =>
      simp only [LinearMap.rTensor_tmul, TensorProduct.lid_tmul]
      rw [ConvDual.toLinearMap_apply, ConvDual.mul_apply]
      induction comul (R := K) a using TensorProduct.induction_on with
      | zero => simp
      | add t₁ t₂ h₁ h₂ => simp only [map_add, add_smul, TensorProduct.add_tmul, h₁, h₂]
      | tmul b c => simp
  have h2 : G ∘ₗ LinearMap.lTensor A (coact (K := K) (A := A)) = act x ∘ₗ
      (TensorProduct.lid K M).toLinearMap ∘ₗ LinearMap.rTensor M (ConvDual.toLinearMap y) := by
    apply TensorProduct.ext'; intro a m
    simp only [act, actOf, hG, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearMap.lTensor_tmul,
      LinearMap.rTensor_tmul, TensorProduct.lid_tmul, map_smul]
    induction coact (K := K) (A := A) m using TensorProduct.induction_on with
    | zero => simp
    | add t₁ t₂ h₁ h₂ => simp only [map_add, TensorProduct.tmul_add, smul_add, h₁, h₂]
    | tmul b n => simp [mul_smul]
  rw [h1, coassoc, ← LinearMap.comp_assoc, h2]
  simp only [act, actOf, LinearMap.comp_assoc]

/-! ### Tensor products of comodules over a bialgebra -/

section Tensor

variable {A : Type v} [Ring A] [Bialgebra K A]

/-- Multiply the two coefficients: `(a ⊗ m) ⊗ (c ⊗ n) ↦ a c ⊗ (m ⊗ n)`. -/
noncomputable def mulPair (M N : Type*) [AddCommGroup M] [Module K M] [AddCommGroup N]
    [Module K N] : (A ⊗[K] M) ⊗[K] (A ⊗[K] N) →ₗ[K] A ⊗[K] (M ⊗[K] N) :=
  LinearMap.rTensor (M ⊗[K] N) (LinearMap.mul' K A) ∘ₗ
    (TensorProduct.tensorTensorTensorComm K A M A N).toLinearMap

theorem mulPair_tmul (a c : A) (m : M) (n : N) :
    mulPair (K := K) M N ((a ⊗ₜ m) ⊗ₜ (c ⊗ₜ n)) = (a * c) ⊗ₜ (m ⊗ₜ n) := by
  simp [mulPair]

/-- The tensor coaction of two coactions. -/
noncomputable def tensorCoact (δM : M →ₗ[K] A ⊗[K] M) (δN : N →ₗ[K] A ⊗[K] N) :
    M ⊗[K] N →ₗ[K] A ⊗[K] (M ⊗[K] N) :=
  mulPair M N ∘ₗ TensorProduct.map δM δN

/-- The doubled version of `mulPair`. -/
noncomputable def mulPair₂ (M N : Type*) [AddCommGroup M] [Module K M] [AddCommGroup N]
    [Module K N] :
    (A ⊗[K] (A ⊗[K] M)) ⊗[K] (A ⊗[K] (A ⊗[K] N)) →ₗ[K] A ⊗[K] (A ⊗[K] (M ⊗[K] N)) :=
  TensorProduct.map (LinearMap.mul' K A) (mulPair M N) ∘ₗ
    (TensorProduct.tensorTensorTensorComm K A (A ⊗[K] M) A (A ⊗[K] N)).toLinearMap

theorem mulPair₂_tmul (a c : A) (x : A ⊗[K] M) (y : A ⊗[K] N) :
    mulPair₂ (K := K) M N ((a ⊗ₜ x) ⊗ₜ (c ⊗ₜ y)) = (a * c) ⊗ₜ mulPair M N (x ⊗ₜ y) := by
  simp [mulPair₂]

theorem assoc_comul_mulPair (t : A ⊗[K] M) (s : A ⊗[K] N) :
    TensorProduct.assoc K A A (M ⊗[K] N) (LinearMap.rTensor _ comul (mulPair M N (t ⊗ₜ s))) =
      mulPair₂ M N (TensorProduct.assoc K A A M (LinearMap.rTensor M comul t) ⊗ₜ
        TensorProduct.assoc K A A N (LinearMap.rTensor N comul s)) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add t₁ t₂ h₁ h₂ => simp only [TensorProduct.add_tmul, map_add, h₁, h₂]
  | tmul a m =>
    induction s using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ => simp only [TensorProduct.tmul_add, map_add, h₁, h₂]
    | tmul c n =>
      rw [mulPair_tmul]
      simp only [LinearMap.rTensor_tmul, Bialgebra.comul_mul]
      induction comul (R := K) a using TensorProduct.induction_on with
      | zero => simp
      | add u₁ u₂ h₁ h₂ => simp only [add_mul, TensorProduct.add_tmul, map_add, h₁, h₂]
      | tmul a₁ a₂ =>
        induction comul (R := K) c using TensorProduct.induction_on with
        | zero => simp
        | add v₁ v₂ h₁ h₂ =>
          simp only [mul_add, TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, h₁, h₂]
        | tmul c₁ c₂ =>
          simp only [Algebra.TensorProduct.tmul_mul_tmul, TensorProduct.assoc_tmul,
            mulPair₂_tmul, mulPair_tmul]

theorem mulPair₂_lTensor (δM : M →ₗ[K] A ⊗[K] M) (δN : N →ₗ[K] A ⊗[K] N)
    (t : A ⊗[K] M) (s : A ⊗[K] N) :
    mulPair₂ M N (LinearMap.lTensor A δM t ⊗ₜ LinearMap.lTensor A δN s) =
      LinearMap.lTensor A (tensorCoact δM δN) (mulPair M N (t ⊗ₜ s)) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add t₁ t₂ h₁ h₂ => simp only [TensorProduct.add_tmul, map_add, h₁, h₂]
  | tmul a m =>
    induction s using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ => simp only [TensorProduct.tmul_add, map_add, h₁, h₂]
    | tmul c n =>
      simp only [LinearMap.lTensor_tmul, mulPair₂_tmul, mulPair_tmul, tensorCoact,
        LinearMap.comp_apply, TensorProduct.map_tmul]

theorem lid_counit_mulPair (t : A ⊗[K] M) (s : A ⊗[K] N) :
    TensorProduct.lid K (M ⊗[K] N) (LinearMap.rTensor _ counit (mulPair M N (t ⊗ₜ s))) =
      TensorProduct.lid K M (LinearMap.rTensor M counit t) ⊗ₜ
        TensorProduct.lid K N (LinearMap.rTensor N counit s) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add t₁ t₂ h₁ h₂ => simp only [TensorProduct.add_tmul, map_add, h₁, h₂]
  | tmul a m =>
    induction s using TensorProduct.induction_on with
    | zero => simp
    | add s₁ s₂ h₁ h₂ => simp only [TensorProduct.tmul_add, map_add, h₁, h₂]
    | tmul c n =>
      simp [mulPair_tmul, Bialgebra.counit_mul]
      rw [← TensorProduct.smul_tmul', smul_smul, mul_comm]

/-- **The tensor product of two comodules over a bialgebra is a comodule.** -/
noncomputable instance tensorComodule [Comodule K A M] [Comodule K A N] :
    Comodule K A (M ⊗[K] N) where
  coact := tensorCoact (coact (K := K) (A := A)) (coact (K := K) (A := A))
  coassoc := by
    apply TensorProduct.ext'; intro m n
    have hM := LinearMap.congr_fun (coassoc (K := K) (A := A) (M := M)) m
    have hN := LinearMap.congr_fun (coassoc (K := K) (A := A) (M := N)) n
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at hM hN
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, tensorCoact, TensorProduct.map_tmul]
    rw [assoc_comul_mulPair, hM, hN, mulPair₂_lTensor]
    rfl
  counit_coact := by
    apply TensorProduct.ext'; intro m n
    have hM := LinearMap.congr_fun (counit_coact (K := K) (A := A) (M := M)) m
    have hN := LinearMap.congr_fun (counit_coact (K := K) (A := A) (M := N)) n
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearMap.id_apply] at hM hN
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, tensorCoact, TensorProduct.map_tmul,
      LinearMap.id_apply]
    rw [lid_counit_mulPair, hM, hN]

end Tensor

end Comodule

end QOU.MathlibExt
