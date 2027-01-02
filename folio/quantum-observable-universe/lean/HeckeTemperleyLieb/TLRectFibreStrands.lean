import HeckeTemperleyLieb.KaroubiTLEquivalence
import HeckeTemperleyLieb.TLRectBraided
import HeckeTemperleyLieb.TLRectFibreMonoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Temperley–Lieb category has a fibre functor of rank two that sees its loop value and its crossing

For a unit `A` of a commutative ring `K` and `δ = -(A² + A⁻²)`, the Temperley–Lieb category is braided by the Kauffman crossing
(`kaufBraided`). This file gives it a monoidal functor to the `K`-modules (`strandFibre`), and shows that the object with one
strand satisfies the hypotheses of the theorems on maps between strands: its module is free of rank two, the cup and the cap
satisfy a snake identity, the loop value is `δ`, and the cap is an eigenvector of the crossing (`strandFibre_hypotheses`).

* `wordTensor`: the isomorphism between the tensor product of the functions on words of `a` and of `b` letters and the functions on
  words of `a + b` letters.
* `TPComod.forget`: the monoidal functor from the comodules `(K²)^{⊗n}` to their modules.
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory MonoidalCategory RTL TensorProduct Functor.LaxMonoidal Functor.OplaxMonoidal
open QOU.HeckeTemperleyLieb.TLRect

section Forget

variable {K : Type u} [CommRing K]

/-- The functions on words of `a + b` letters are the tensor product of the functions on words of `a` and of `b` letters. -/
noncomputable def wordTensor (K : Type u) [CommRing K] (a b : ℕ) :
    ((Fin a → Fin 2) → K) ⊗[K] ((Fin b → Fin 2) → K) ≃ₗ[K] ((Fin (a + b) → Fin 2) → K) :=
  ((Pi.basisFun K (Fin a → Fin 2)).tensorProduct (Pi.basisFun K (Fin b → Fin 2))).equivFun ≪≫ₗ
    LinearEquiv.funCongrLeft K K (Fin.appendEquiv a b).symm

theorem wordTensor_tmul {a b : ℕ} (v : (Fin a → Fin 2) → K) (w : (Fin b → Fin 2) → K) (x : Fin (a + b) → Fin 2) :
    wordTensor K a b (v ⊗ₜ w) x = v (wl x) * w (wr x) := by
  have h : (Fin.appendEquiv a b).symm x = (wl x, wr x) :=
    (Equiv.symm_apply_eq _).2 (append_wl_wr x).symm
  simp [wordTensor, LinearEquiv.funCongrLeft_apply, LinearMap.funLeft_apply, h, mul_comm]

/-- The tensor product of two maps on words is their tensor product. -/
theorem tensLin_wordTensor {n m n' m' : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (G : ((Fin n' → Fin 2) → K) →ₗ[K] ((Fin m' → Fin 2) → K)) (v : (Fin n → Fin 2) → K) (w : (Fin n' → Fin 2) → K) :
    tensLin F G (wordTensor K n n' (v ⊗ₜ w)) = wordTensor K m m' (F v ⊗ₜ G w) := by
  funext x
  rw [wordTensor_tmul, tensLin, ofCoeff_apply, sum_words, apply_eq_sum F, apply_eq_sum G, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun y' _ => ?_
  rw [wordTensor_tmul, wl_append, wr_append]
  ring

variable {p : Kˣ}

/-- The functions on the empty word are the scalars. -/
noncomputable def wordUnit (K : Type u) [CommRing K] : K ≃ₗ[K] ((Fin 0 → Fin 2) → K) := (LinearEquiv.funUnique (Fin 0 → Fin 2) K K).symm

theorem wordUnit_apply (r : K) (x : Fin 0 → Fin 2) : wordUnit K r x = r := rfl

/-- The module of a comodule `(K²)^{⊗n}`. -/
noncomputable def TPComod.forget (K : Type u) [CommRing K] (p : Kˣ) : TPComod K p ⥤ ModuleCat.{u} K where
  obj X := ModuleCat.of K ((Fin X.n → Fin 2) → K)
  map f := ModuleCat.ofHom f.1

noncomputable def TPComod.forgetCore : (TPComod.forget K p).CoreMonoidal where
  εIso := (wordUnit K).toModuleIso
  μIso X Y := (wordTensor K X.n Y.n).toModuleIso
  μIso_hom_natural_left f X' := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun v w => ?_
    exact (tensLin_wordTensor f.1 LinearMap.id v w).symm
  μIso_hom_natural_right X' f := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun v w => ?_
    exact (tensLin_wordTensor LinearMap.id f.1 v w).symm
  associativity X Y Z := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext_threefold fun u v w => ?_
    have h : ((TPComod.forget K p).map (α_ X Y Z).hom).hom = reidx (Nat.add_assoc X.n Y.n Z.n) := by
      rw [TPComod.associator_hom]; exact TPComod.eqToHom_val _
    change ((TPComod.forget K p).map (α_ X Y Z).hom).hom (wordTensor K (X.n + Y.n) Z.n (wordTensor K X.n Y.n (u ⊗ₜ v) ⊗ₜ w)) =
      wordTensor K X.n (Y.n + Z.n) (u ⊗ₜ wordTensor K Y.n Z.n (v ⊗ₜ w))
    rw [h]
    funext x
    change wordTensor K (X.n + Y.n) Z.n (wordTensor K X.n Y.n (u ⊗ₜ v) ⊗ₜ w) (x ∘ Fin.cast _) = _
    rw [wordTensor_tmul, wordTensor_tmul, wordTensor_tmul, wordTensor_tmul, mul_assoc]
    congr 2
    congr 1; funext i; simp only [wr, Function.comp]; congr 1; ext; simp; omega
  left_unitality X := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun r v => ?_
    have h : ((TPComod.forget K p).map (λ_ X).hom).hom = reidx (Nat.zero_add X.n) := by
      rw [TPComod.leftUnitor_hom]; exact TPComod.eqToHom_val _
    change r • v = ((TPComod.forget K p).map (λ_ X).hom).hom (wordTensor K 0 X.n (wordUnit K r ⊗ₜ v))
    rw [h]
    funext x
    change r * v x = wordTensor K 0 X.n (wordUnit K r ⊗ₜ v) (x ∘ Fin.cast _)
    rw [wordTensor_tmul, wordUnit_apply]
    congr 2
    funext i; simp only [wr, Function.comp]; congr 1; ext; simp
  right_unitality X := by
    apply ModuleCat.hom_ext
    refine TensorProduct.ext' fun v r => ?_
    have h : ((TPComod.forget K p).map (ρ_ X).hom).hom = reidx (Nat.add_zero X.n) := by
      rw [TPComod.rightUnitor_hom]; exact TPComod.eqToHom_val _
    change r • v = ((TPComod.forget K p).map (ρ_ X).hom).hom (wordTensor K X.n 0 (v ⊗ₜ wordUnit K r))
    rw [h]
    funext x
    change r * v x = wordTensor K X.n 0 (v ⊗ₜ wordUnit K r) (x ∘ Fin.cast _)
    rw [wordTensor_tmul, wordUnit_apply, mul_comm]
    rfl

noncomputable instance : (TPComod.forget K p).Monoidal := TPComod.forgetCore.toMonoidal

instance : (TPComod.forget K p).Additive where map_add := rfl

instance : (TPComod.forget K p).Linear K where map_smul _ _ := rfl

instance : (TPComod.forget K p).Faithful where
  map_injective h := Subtype.ext (congrArg ModuleCat.Hom.hom h)

end Forget

section Strands

variable {K : Type u} [CommRing K] (A : Kˣ) {δ : K} (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

include hδ in
theorem strand_loop : δ = -((A : K) ^ 2 + Ring.inverse ((A : K) ^ 2)) := by
  rw [hδ, ← Units.val_pow_eq_pow_val A 2, Ring.inverse_unit, ← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

/-- The monoidal functor from the Temperley–Lieb category to the modules. -/
noncomputable def strandFibre : TLCat K δ ⥤ ModuleCat.{u} K :=
  rhoC (q := (A : K) ^ 2) (p := (A ^ 2)⁻¹) (A.isUnit.pow 2) (strand_loop A hδ)
    (by rw [← Units.val_pow_eq_pow_val, Ring.inverse_unit]) ⋙ TPComod.forget K _

noncomputable instance : (strandFibre A hδ).Monoidal := by unfold strandFibre; infer_instance

noncomputable instance : (strandFibre A hδ).Additive := by unfold strandFibre; infer_instance

noncomputable instance : (strandFibre A hδ).Linear K := by unfold strandFibre; infer_instance

instance : (strandFibre A hδ).Faithful := by
  haveI := rhoC_faithful (q := (A : K) ^ 2) (p := (A ^ 2)⁻¹) (A.isUnit.pow 2) (strand_loop A hδ)
    (by rw [← Units.val_pow_eq_pow_val, Ring.inverse_unit])
  unfold strandFibre; infer_instance

/-- The two basis vectors of the module of one strand. -/
noncomputable def strandBasis : Module.Basis (Fin 2) K ((strandFibre A hδ).obj (obj δ 1)) :=
  (Pi.basisFun K (Fin 1 → Fin 2)).reindex (Equiv.funUnique (Fin 1) (Fin 2))

/-- One strand in the Temperley–Lieb category, with the Kauffman crossing: the cup and the cap satisfy a snake identity, the loop
is the scalar `δ`, and the cap is an eigenvector of the crossing. -/
theorem strandFibre_hypotheses :
    letI := kaufBraided A hδ
    (η_ (obj δ 1) (obj δ 1)) ▷ obj δ 1 ≫ (α_ _ _ _).hom ≫ obj δ 1 ◁ (ε_ (obj δ 1) (obj δ 1)) =
        (λ_ (obj δ 1)).hom ≫ (ρ_ (obj δ 1)).inv ∧
      (η_ (obj δ 1) (obj δ 1)) ≫ (ε_ (obj δ 1) (obj δ 1)) = δ • 𝟙 (𝟙_ (TLCat K δ)) ∧
      (β_ (obj δ 1) (obj δ 1)).hom ≫ (ε_ (obj δ 1) (obj δ 1)) = (-((A⁻¹ : Kˣ) : K) ^ 3) • (ε_ (obj δ 1) (obj δ 1)) := by
  letI := kaufBraided A hδ
  have hl : (η_ (obj δ 1) (obj δ 1)) ≫ (ε_ (obj δ 1) (obj δ 1)) = δ • 𝟙 (𝟙_ (TLCat K δ)) := cupH_capH 0
  refine ⟨ExactPairing.evaluation_coevaluation _ _, hl, ?_⟩
  have hb : (β_ (obj δ 1) (obj δ 1)).hom = (A : K) • 𝟙 (obj δ 1 ⊗ obj δ 1) +
      ((A⁻¹ : Kˣ) : K) • ((ε_ (obj δ 1) (obj δ 1)) ≫ (η_ (obj δ 1) (obj δ 1))) := by
    refine (kaufBraided_one_one A hδ).trans ?_
    have hU : Uh (δ := δ) 2 0 (by omega) = capH 0 ≫ cupH 0 := by rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]
    rw [kauf, hU]
    rfl
  rw [hb, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.id_comp, Category.assoc, hl, Linear.comp_smul,
    Category.comp_id, smul_smul, ← add_smul]
  congr 1
  rw [hδ]
  linear_combination -(A : K) * A.mul_inv

end Strands

end QOU.HeckeTemperleyLieb.TLRectFibre
