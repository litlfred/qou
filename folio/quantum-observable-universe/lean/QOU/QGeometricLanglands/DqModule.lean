/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.CategoryTheory.Functor.KanExtension.Adjunction
import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory
import Mathlib.CategoryTheory.Quotient
import Mathlib.CategoryTheory.SingleObj
import MathlibExt.QuantumLanglands.BettiTorus

/-!
# `D_q`-modules as twisted representations of a category

A `D_q`-module on the stack `Bun_G` is a sheaf on the complement `P` of the zero section of the
determinant line bundle, with monodromy `q` along the fibres. A sheaf that is locally constant on
strata is a functor on the category of exit paths of `P`. The loop around the fibre is an
automorphism of every object of that category, and it commutes with every exit path. So the data
are a category `C` with an automorphism `ζ` of its identity functor, and a `D_q`-module is a functor
`F` from `C` to `R`-modules for which `F (ζ x)` is multiplication by `q` at every object `x`.

This file contains the statements about such functors. That sheaves on `P` are functors on exit
paths is topology and is not formalised here.

## Main definitions

* `IsTwisted ζ q`, `DqMod ζ q`: the twisted functors and their category.

## Main results

* `zpow_smul_eq`: if `ζ x ^ n = 1`, then `q ^ n` acts as `1` on `F x`.
* `subsingleton_of_isUnit`: if in addition `q ^ n - 1` is a unit, then `F x = 0`.
* `restrict_isEquivalence`: if every object outside an open part is of that kind, the twisted
  functors on `C` are those on the open part.
* `evalLoop_isEquivalence`: if the open part is one object whose endomorphisms are the powers of the
  loop, the twisted functors are the `R`-modules.
* `descend_isEquivalence`: at `q = 1` the twisted functors are all functors on the category in which
  the loop has been made trivial.
* `torus_equivalence`: for a torus they are, in each degree, the automorphic side of the
  correspondence for a torus in `MathlibExt.BettiTorus`.
* `changeRing`: a ring homomorphism `R → R'` induces a functor of the twisted functors.

## References

* D. Ben-Zvi, D. Nadler, *Betti geometric Langlands*, section 4.10. [benzvi-nadler2016-betti]
-/

set_option autoImplicit false

universe u w v₁ u₁ u₂

open CategoryTheory CategoryTheory.Limits

namespace QOU.QGeometricLanglands.DqModule

variable {R : Type u} [CommRing R]

section Definition

variable {C : Type u₁} [Category.{v₁} C]

/-- A functor to `R`-modules is twisted if the loop `ζ` acts as multiplication by `q`. -/
def IsTwisted (ζ : 𝟭 C ≅ 𝟭 C) (q : Rˣ) : ObjectProperty (C ⥤ ModuleCat.{w} R) := fun F =>
  ∀ (x : C) (m : F.obj x), (F.map (ζ.hom.app x)).hom m = (q : R) • m

/-- The category of `D_q`-modules for a category `C` with a central loop `ζ`. -/
-- Ref: [benzvi-nadler2016-betti] section 4.10
abbrev DqMod (ζ : 𝟭 C ≅ 𝟭 C) (q : Rˣ) := (IsTwisted.{u, w} (C := C) ζ q).FullSubcategory

/-- The loop at the object `x`. -/
def loopAt (ζ : 𝟭 C ≅ 𝟭 C) (x : C) : Aut x := .of (ζ.app x)

variable {ζ : 𝟭 C ≅ 𝟭 C} {q : Rˣ} {F : C ⥤ ModuleCat.{w} R}

theorem IsTwisted.inv (hF : IsTwisted ζ q F) (x : C) (m : F.obj x) :
    (F.map (ζ.inv.app x)).hom m = ((q⁻¹ : Rˣ) : R) • m := by
  have h := hF x ((F.map (ζ.inv.app x)).hom m)
  have h2 : (F.map (ζ.hom.app x)).hom ((F.map (ζ.inv.app x)).hom m) = m := by
    rw [← LinearMap.comp_apply, ← ModuleCat.hom_comp, ← F.map_comp, ← NatTrans.comp_app,
      ζ.inv_hom_id]
    simp
  rw [h2] at h
  conv_rhs => rw [h]
  rw [← mul_smul, Units.inv_mul, one_smul]

/-- The `n`-th power of the loop acts as `q ^ n`. -/
theorem IsTwisted.zpow (hF : IsTwisted ζ q F) (x : C) (n : ℤ) (m : F.obj x) :
    (F.map (loopAt ζ x ^ n).asIso.hom).hom m = ((q ^ n : Rˣ) : R) • m := by
  induction n using Int.induction_on generalizing m with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one, Aut.mul_asIso, Iso.trans_hom, F.map_comp, ModuleCat.hom_comp,
      LinearMap.comp_apply, ih, Units.val_mul, mul_smul]
    congr 1
    exact hF x m
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one, Aut.mul_asIso, Iso.trans_hom, F.map_comp, ModuleCat.hom_comp,
      LinearMap.comp_apply, ih, Units.val_mul, mul_smul]
    congr 1
    exact hF.inv x m

/-- If the `n`-th power of the loop is trivial at `x`, then `q ^ n` acts as `1` there. -/
theorem IsTwisted.zpow_smul_eq (hF : IsTwisted ζ q F) {x : C} {n : ℤ} (h : loopAt ζ x ^ n = 1)
    (m : F.obj x) : ((q ^ n : Rˣ) : R) • m = m := by
  rw [← hF.zpow, h]
  simp

/-- If moreover `q ^ n - 1` is a unit, a `D_q`-module vanishes at `x`. -/
theorem IsTwisted.subsingleton_of_isUnit (hF : IsTwisted ζ q F) {x : C} {n : ℤ}
    (h : loopAt ζ x ^ n = 1) (hq : IsUnit (((q ^ n : Rˣ) : R) - 1)) : Subsingleton (F.obj x) := by
  refine subsingleton_of_forall_eq 0 fun m => hq.smul_eq_zero.1 ?_
  rw [sub_smul, hF.zpow_smul_eq h, one_smul, sub_self]

end Definition

/-! ### Restriction to an open part -/

section Restrict

variable {C : Type u₁} {U : Type u₂} [Category.{w} C] [Category.{w} U] (j : U ⥤ C)

/-- The loop of `C` restricts to the loop of `U`. -/
def Compatible (ζU : 𝟭 U ≅ 𝟭 U) (ζ : 𝟭 C ≅ 𝟭 C) : Prop :=
  ∀ a, j.map (ζU.hom.app a) = ζ.hom.app (j.obj a)

variable {j} {ζU : 𝟭 U ≅ 𝟭 U} {ζ : 𝟭 C ≅ 𝟭 C} (hj : Compatible j ζU ζ) (q : Rˣ)

/-- Restriction of `D_q`-modules along `j`. -/
def restrict : DqMod.{u, w} ζ q ⥤ DqMod.{u, w} ζU q :=
  ObjectProperty.lift _ ((IsTwisted ζ q).ι ⋙ (Functor.whiskeringLeft _ _ _).obj j) fun F a m => by
    change (F.obj.map (j.map (ζU.hom.app a))).hom m = _
    rw [hj a]
    exact F.property (j.obj a) m

/-- The part `j` is open, and outside it every object carries a power of the loop that is trivial
although `q` to that power minus `1` is a unit. -/
structure IsSupport (j : U ⥤ C) (ζ : 𝟭 C ≅ 𝟭 C) (q : Rˣ) : Prop where
  /-- An exit path that starts in the open part stays there. -/
  isOpen : ∀ (a : U) (y : C), (j.obj a ⟶ y) → j.essImage y
  /-- Outside the open part the loop has finite order `n` and `q ^ n - 1` is a unit. -/
  outside : ∀ y : C, ¬ j.essImage y → ∃ n : ℤ, loopAt ζ y ^ n = 1 ∧ IsUnit (((q ^ n : Rˣ) : R) - 1)

variable {q} (hs : IsSupport j ζ q)

include hs in
theorem IsSupport.subsingleton {F : C ⥤ ModuleCat.{w} R} (hF : IsTwisted ζ q F) {y : C}
    (hy : ¬ j.essImage y) : Subsingleton (F.obj y) := by
  obtain ⟨n, h, hq⟩ := hs.outside y hy
  exact hF.subsingleton_of_isUnit h hq

include hs in
theorem restrict_faithful : (restrict hj q).Faithful where
  map_injective {F G f g} h := by
    ext y : 3
    by_cases hy : j.essImage y
    · obtain ⟨a, ⟨e⟩⟩ := hy
      have h1 : f.hom.app (j.obj a) = g.hom.app (j.obj a) :=
        congrArg (fun k : (restrict hj q).obj F ⟶ (restrict hj q).obj G => k.hom.app a) h
      rw [← cancel_epi (F.obj.map e.hom), f.hom.naturality, g.hom.naturality, h1]
    · have := hs.subsingleton F.property hy
      ext m
      rw [Subsingleton.elim m 0, map_zero, map_zero]

open Classical in
/-- Extension of a map from the open part: zero outside. -/
noncomputable def extendApp {F G : C ⥤ ModuleCat.{w} R} (α : j ⋙ F ⟶ j ⋙ G) (y : C) :
    F.obj y ⟶ G.obj y :=
  if hy : j.essImage y then
    F.map hy.getIso.inv ≫ α.app hy.witness ≫ G.map hy.getIso.hom
  else 0

theorem extendApp_eq [j.Full] {F G : C ⥤ ModuleCat.{w} R} (α : j ⋙ F ⟶ j ⋙ G) (a : U) :
    extendApp α (j.obj a) = α.app a := by
  have hy : j.essImage (j.obj a) := j.obj_mem_essImage a
  rw [extendApp, dite_eq_left hy]
  have h := α.naturality (j.preimage hy.getIso.hom)
  simp only [Functor.comp_map, j.map_preimage] at h
  rw [← h, ← Category.assoc, ← F.map_comp, Iso.inv_hom_id, F.map_id, Category.id_comp]

theorem extendApp_naturality [j.Full] {F G : C ⥤ ModuleCat.{w} R} (α : j ⋙ F ⟶ j ⋙ G) {x y : C}
    (hx : j.essImage x) (hy : j.essImage y) (f : x ⟶ y) :
    F.map f ≫ extendApp α y = extendApp α x ≫ G.map f := by
  rw [extendApp, extendApp, dite_eq_left hx, dite_eq_left hy]
  have h := α.naturality (j.preimage (hx.getIso.hom ≫ f ≫ hy.getIso.inv))
  simp only [Functor.comp_map, j.map_preimage, F.map_comp, G.map_comp, Category.assoc] at h
  rw [← cancel_epi (F.map hx.getIso.hom), ← cancel_mono (G.map hy.getIso.inv)]
  simp only [Category.assoc, ← G.map_comp, ← F.map_comp_assoc, Iso.hom_inv_id,
    G.map_id, F.map_id, Category.id_comp] at h ⊢
  exact h

include hs in
theorem restrict_full [j.Full] : (restrict hj q).Full where
  map_surjective {F G} α := by
    let β : F.obj ⟶ G.obj :=
      { app := extendApp α.hom
        naturality := fun x y f => by
          by_cases hx : j.essImage x
          · obtain ⟨a, ⟨e⟩⟩ := id hx
            exact extendApp_naturality α.hom hx (hs.isOpen a y (e.hom ≫ f)) f
          · have := hs.subsingleton F.property hx
            ext m
            rw [Subsingleton.elim m 0, map_zero, map_zero] }
    refine ⟨ObjectProperty.homMk β, ?_⟩
    ext a : 3
    exact extendApp_eq α.hom a

include hs in
theorem restrict_essSurj [j.Full] [j.Faithful]
    [∀ N : U ⥤ ModuleCat.{w} R, j.HasPointwiseLeftKanExtension N] : (restrict hj q).EssSurj where
  mem_essImage N := by
    let E := j.leftKanExtension N.obj
    let η : N.obj ⟶ j ⋙ E := j.leftKanExtensionUnit N.obj
    have hη : ∀ a, IsIso (η.app a) := fun a => by
      exact ((j.isPointwiseLeftKanExtensionLeftKanExtensionUnit N.obj) (j.obj a)).isIso_hom_app
    have hE : IsTwisted ζ q E := fun y m => by
      by_cases hy : j.essImage y
      · obtain ⟨a, ⟨e⟩⟩ := hy
        let t : N.obj.obj a ≅ E.obj y := asIso (η.app a) ≪≫ E.mapIso e
        have ht : ∀ k, (E.map (ζ.hom.app y)).hom (t.hom.hom k) =
            t.hom.hom ((N.obj.map (ζU.hom.app a)).hom k) := fun k => by
          have h1 : t.hom ≫ E.map (ζ.hom.app y) = N.obj.map (ζU.hom.app a) ≫ t.hom := by
            have h2 := η.naturality (ζU.hom.app a)
            have h3 := ζ.hom.naturality e.hom
            simp only [Functor.comp_map, hj a, Functor.id_map, Functor.id_obj] at h2 h3
            simp only [t, Iso.trans_hom, asIso_hom, Functor.mapIso_hom, Category.assoc]
            rw [← E.map_comp, h3, E.map_comp, ← Category.assoc, ← Category.assoc]
            congr 1
            exact h2.symm
          exact congrArg (fun k' : N.obj.obj a ⟶ E.obj y => k'.hom k) h1
        have hm : t.hom.hom (t.inv.hom m) = m :=
          congrArg (fun k' : E.obj y ⟶ E.obj y => k'.hom m) t.inv_hom_id
        rw [← hm, ht, N.property a, map_smul]
      · have hemp : IsEmpty (CostructuredArrow j y) :=
          ⟨fun c => hy (hs.isOpen c.left y c.hom)⟩
        have hz : IsZero (E.obj y) := by
          have hc := (j.isPointwiseLeftKanExtensionLeftKanExtensionUnit N.obj) y
          exact ((isColimitEquivIsInitialOfIsEmpty _ _ hc)).isZero
        have hsub : Subsingleton (E.obj y) := ModuleCat.subsingleton_of_isZero hz
        exact hsub.elim _ _
    have : IsIso η := NatIso.isIso_of_isIso_app η
    exact ⟨⟨E, hE⟩, ⟨(IsTwisted ζU q).isoMk (asIso η).symm⟩⟩

include hs in
/-- **Support.** If every object outside an open part `j` has a power `n` of the loop that is
trivial while `q ^ n - 1` is a unit, restriction to the open part is an equivalence. -/
theorem restrict_isEquivalence [j.Full] [j.Faithful]
    [∀ N : U ⥤ ModuleCat.{w} R, j.HasPointwiseLeftKanExtension N] :
    (restrict hj q).IsEquivalence where
  faithful := restrict_faithful hj hs
  full := restrict_full hj hs
  essSurj := restrict_essSurj hj hs

end Restrict
/-! ### An open part with one object -/

section Eval

/-- The group generated by the loop, in the universe `w`. -/
abbrev Loops := ULift.{w} (Multiplicative ℤ)

/-- The generator of the loops as an automorphism of the identity functor. -/
def loopGen : 𝟭 (SingleObj Loops.{w}) ≅ 𝟭 (SingleObj Loops.{w}) :=
  NatIso.ofComponents (fun _ =>
    { hom := (⟨Multiplicative.ofAdd 1⟩ : Loops)
      inv := (⟨Multiplicative.ofAdd (-1)⟩ : Loops)
      hom_inv_id := rfl
      inv_hom_id := rfl }) fun _ => mul_comm (G := Loops) _ _

variable {C : Type w} [Category.{w} C] (ζ : 𝟭 C ≅ 𝟭 C) (o : C)

/-- The powers of the loop at the object `o`. -/
def loopFunctor : SingleObj Loops.{w} ⥤ C :=
  SingleObj.functor ((Aut.toEnd.comp (zpowersHom (Aut o) (loopAt ζ o))).comp
    (MulEquiv.ulift (α := Multiplicative ℤ)).toMonoidHom)

theorem loopFunctor_map (a : Loops.{w}) :
    (loopFunctor ζ o).map (X := SingleObj.star _) (Y := SingleObj.star _) a =
      (loopAt ζ o ^ a.down.toAdd).asIso.hom := rfl

theorem loopFunctor_compatible : Compatible (loopFunctor ζ o) loopGen.{w} ζ := fun a => by
  change (loopAt ζ o ^ (1 : ℤ)).asIso.hom = _
  rw [zpow_one]
  rfl

/-- The fibre of a twisted functor on the loops. -/
def evalGen (q : Rˣ) : DqMod.{u, w} loopGen.{w} q ⥤ ModuleCat.{w} R :=
  (IsTwisted loopGen q).ι ⋙ (evaluation _ _).obj (SingleObj.star _)

theorem loopGen_zpow (n : ℤ) :
    (loopAt loopGen.{w} (SingleObj.star _) ^ n).asIso.hom = (⟨Multiplicative.ofAdd n⟩ : Loops) := by
  have h : ∀ x : Aut (SingleObj.star Loops.{w}), ∀ n : ℤ,
      (show Loops.{w} from (x ^ n).asIso.hom) = (show Loops.{w} from x.asIso.hom) ^ n := fun x n =>
    map_zpow ((SingleObj.toEnd Loops.{w}).symm.toMonoidHom.comp Aut.toEnd) x n
  refine (h _ n).trans (ULift.down_injective ?_)
  change (Multiplicative.ofAdd (1 : ℤ)) ^ n = _
  rw [← ofAdd_zsmul]
  simp

instance evalGen_isEquivalence (q : Rˣ) : (evalGen.{u, w} q).IsEquivalence where
  faithful := ⟨fun {F G f g} h => by ext x : 3; exact h⟩
  full := ⟨fun {F G} g => ⟨ObjectProperty.homMk (SingleObj.natTrans g fun a => by
    ext m
    have hF := F.property.zpow (SingleObj.star _) a.down.toAdd m
    have hG := G.property.zpow (SingleObj.star _) a.down.toAdd (g.hom m)
    rw [loopGen_zpow] at hF hG
    change g.hom ((F.obj.map _).hom m) = (G.obj.map _).hom (g.hom m)
    exact ((congrArg g.hom hF).trans (map_smul g.hom _ _)).trans hG.symm), rfl⟩⟩
  essSurj := ⟨fun M => by
    let ρ : Loops.{w} →* End M :=
      { toFun := fun a => .of (ModuleCat.ofHom
          (((q ^ a.down.toAdd : Rˣ) : R) • (LinearMap.id : M →ₗ[R] M)))
        map_one' := by ext m; simp
        map_mul' := fun a b => by
          ext m
          simp [zpow_add, mul_smul] }
    refine ⟨⟨SingleObj.functor ρ, fun x m => ?_⟩, ⟨Iso.refl _⟩⟩
    change ((q ^ (1 : ℤ) : Rˣ) : R) • m = _
    rw [zpow_one]⟩

/-- The open part consists of one object `o` whose endomorphisms are the powers of the loop, and all
these powers are different. Every other object has a power `n` of the loop that is trivial while
`q ^ n - 1` is a unit. -/
structure IsPointSupport (q : Rˣ) : Prop where
  /-- Every endomorphism of `o` is a power of the loop. -/
  full : ∀ f : o ⟶ o, ∃ n : ℤ, (loopAt ζ o ^ n).asIso.hom = f
  /-- The loop at `o` has infinite order. -/
  free : ∀ n : ℤ, loopAt ζ o ^ n = 1 → n = 0
  /-- An exit path that starts at `o` ends at an object isomorphic to `o`. -/
  isOpen : ∀ y : C, (o ⟶ y) → Nonempty (o ≅ y)
  /-- At every other object the loop has finite order `n` and `q ^ n - 1` is a unit. -/
  outside : ∀ y : C, IsEmpty (o ≅ y) →
    ∃ n : ℤ, loopAt ζ y ^ n = 1 ∧ IsUnit (((q ^ n : Rˣ) : R) - 1)

variable {ζ o} {q : Rˣ}

/-- The fibre of a `D_q`-module at `o`. -/
def evalAt (ζ : 𝟭 C ≅ 𝟭 C) (o : C) (q : Rˣ) : DqMod.{u, w} ζ q ⥤ ModuleCat.{w} R :=
  (IsTwisted ζ q).ι ⋙ (evaluation _ _).obj o

/-- **One open point.** Under the hypotheses of `IsPointSupport` the fibre at `o` is an equivalence
from the `D_q`-modules to the `R`-modules. -/
theorem evalLoop_isEquivalence (h : IsPointSupport ζ o q) :
    (evalAt.{u, w} ζ o q).IsEquivalence := by
  have hfull : (loopFunctor ζ o).Full := ⟨fun {x y} f => by
    obtain ⟨n, hn⟩ := h.full f
    exact ⟨(⟨Multiplicative.ofAdd n⟩ : Loops), hn⟩⟩
  have hfaith : (loopFunctor ζ o).Faithful := ⟨fun {x y a b} hab => by
    have h1 : loopAt ζ o ^ (a : Loops).down.toAdd = loopAt ζ o ^ (b : Loops).down.toAdd := by
      apply Aut.isoEquiv.injective
      exact Iso.ext hab
    have h2 := h.free _ (by rw [zpow_sub, h1, mul_inv_cancel] :
      loopAt ζ o ^ ((a : Loops).down.toAdd - (b : Loops).down.toAdd) = 1)
    exact ULift.down_injective (Multiplicative.toAdd.injective (sub_eq_zero.1 h2))⟩
  have hs : IsSupport (loopFunctor.{w} ζ o) ζ q :=
    { isOpen := fun _ y f => (h.isOpen y f).elim fun e => ⟨SingleObj.star Loops.{w}, ⟨e⟩⟩
      outside := fun y hy => h.outside y ⟨fun e => hy ⟨SingleObj.star Loops.{w}, ⟨e⟩⟩⟩ }
  have := restrict_isEquivalence (loopFunctor_compatible ζ o) hs
  exact Functor.isEquivalence_trans (restrict (loopFunctor_compatible ζ o) q) (evalGen.{u, w} q)

end Eval

/-! ### The value at `q = 1` -/

section Classical

variable {C : Type u₁} [Category.{v₁} C] (ζ : 𝟭 C ≅ 𝟭 C)

/-- Two paths are related if they differ by the loop. -/
def loopRel : HomRel C := fun _ y f g => g = f ≫ ζ.hom.app y

/-- The category in which the loop has been made trivial: the exit paths of `Bun_G` itself. -/
abbrev Base := CategoryTheory.Quotient (loopRel ζ)

/-- The projection to the category without the loop. -/
abbrev baseFunctor : C ⥤ Base ζ := CategoryTheory.Quotient.functor (loopRel ζ)

/-- A functor on the category without the loop is a twisted functor for `q = 1`. -/
def descend : (Base ζ ⥤ ModuleCat.{w} R) ⥤ DqMod.{u, w} ζ (1 : Rˣ) :=
  ObjectProperty.lift _ ((Functor.whiskeringLeft _ _ _).obj (baseFunctor ζ))
    fun F x m => by
      have h : (baseFunctor ζ).map (ζ.hom.app x) = 𝟙 _ := by
        rw [← (baseFunctor ζ).map_id]
        exact (CategoryTheory.Quotient.sound _ (by simp [loopRel])).symm
      change (F.map ((baseFunctor ζ).map (ζ.hom.app x))).hom m = _
      rw [h, F.map_id]
      simp

/-- **The value at `q = 1`.** The twisted functors for `q = 1` are all functors on the category in
which the loop is trivial. -/
instance descend_isEquivalence : (descend.{u, w} (R := R) ζ).IsEquivalence where
  faithful :=
    have : (descend (R := R) ζ ⋙ (IsTwisted ζ 1).ι).Faithful :=
      inferInstanceAs ((Functor.whiskeringLeft _ _ _).obj (baseFunctor ζ)).Faithful
    Functor.Faithful.of_comp _ (IsTwisted ζ 1).ι
  full :=
    have : (descend (R := R) ζ ⋙ (IsTwisted ζ 1).ι).Full :=
      inferInstanceAs ((Functor.whiskeringLeft _ _ _).obj (baseFunctor ζ)).Full
    Functor.Full.of_comp_faithful _ (IsTwisted ζ 1).ι
  essSurj := ⟨fun F => by
    refine ⟨CategoryTheory.Quotient.lift (loopRel ζ) F.obj fun x y f g h => ?_,
      ⟨(IsTwisted ζ 1).isoMk (CategoryTheory.Quotient.lift.isLift _ _ _)⟩⟩
    rw [show g = f ≫ ζ.hom.app y from h, F.obj.map_comp]
    ext m
    have := F.property y ((F.obj.map f).hom m)
    simpa using this.symm⟩

end Classical

/-! ### Loops of finite order -/

section Orders

variable {C : Type u₁} [Category.{v₁} C] (ζ : 𝟭 C ≅ 𝟭 C) (S : C → Set ℤ)

/-- Two paths are related if they differ by a power `n` of the loop with `n` in `S`. -/
def orderRel : HomRel C := fun _ y f g => ∃ n ∈ S y, g = f ≫ (loopAt ζ y ^ n).asIso.hom

/-- The category in which the powers of the loop listed in `S` have been made trivial. In the
application, automorphisms of a bundle that act on the line bundle with weight `n` have this
effect. -/
abbrev WithOrders := CategoryTheory.Quotient (orderRel ζ S)

/-- The projection to the quotient. -/
abbrev orderFunctor : C ⥤ WithOrders ζ S := CategoryTheory.Quotient.functor (orderRel ζ S)

/-- The loop of `C` on the quotient. -/
def quotLoop : 𝟭 (WithOrders ζ S) ≅ 𝟭 (WithOrders ζ S) :=
  NatIso.ofComponents
    (fun x => (orderFunctor ζ S).mapIso (ζ.app x.as)) fun {x y} f => by
      obtain ⟨f, rfl⟩ := (orderFunctor ζ S).map_surjective
        (X := x.as) (Y := y.as) f
      change (orderFunctor ζ S).map f ≫
          (orderFunctor ζ S).map (ζ.hom.app y.as) =
        (orderFunctor ζ S).map (ζ.hom.app x.as) ≫
          (orderFunctor ζ S).map f
      rw [← Functor.map_comp, ← Functor.map_comp]
      exact congrArg _ (ζ.hom.naturality f)

/-- The scalars `q ^ n` with `n` in `S` act as `1`. -/
def KillsOrders (q : Rˣ) : ObjectProperty (DqMod.{u, w} ζ q) := fun F =>
  ∀ x, ∀ n ∈ S x, ∀ m : F.obj.obj x, ((q ^ n : Rˣ) : R) • m = m

/-- Composition with the projection to the quotient. -/
def descendOrders (q : Rˣ) :
    DqMod.{u, w} (quotLoop ζ S) q ⥤ (KillsOrders.{u, w} ζ S q).FullSubcategory :=
  ObjectProperty.lift _ (ObjectProperty.lift _ ((IsTwisted (quotLoop ζ S) q).ι ⋙
    (Functor.whiskeringLeft _ _ _).obj (orderFunctor ζ S))
      fun F x m => F.property ((orderFunctor ζ S).obj x) m)
    fun F x n hn m => by
      have h0 : IsTwisted ζ q (CategoryTheory.Quotient.functor (orderRel ζ S) ⋙ F.obj) :=
        fun x m => F.property ((orderFunctor ζ S).obj x) m
      have h : (orderFunctor ζ S).map (loopAt ζ x ^ n).asIso.hom =
          𝟙 _ := by
        rw [← (orderFunctor ζ S).map_id]
        exact (CategoryTheory.Quotient.sound _ ⟨n, hn, (Category.id_comp _).symm⟩).symm
      refine (h0.zpow x n m).symm.trans ?_
      change (F.obj.map ((orderFunctor ζ S).map _)).hom m = m
      rw [h, F.obj.map_id]
      rfl

/-- The twisted functors on the quotient are the twisted functors on `C` on which `q ^ n` acts as
`1` for the listed `n`. -/
instance descendOrders_isEquivalence (q : Rˣ) : (descendOrders.{u, w} ζ S q).IsEquivalence where
  faithful := ⟨fun {F G f g} h => by
    ext x : 3
    exact congrArg (fun k : (descendOrders ζ S q).obj F ⟶ (descendOrders ζ S q).obj G =>
      k.hom.hom.app x.as) h⟩
  full := ⟨fun {F G} g => ⟨ObjectProperty.homMk
    (CategoryTheory.Quotient.natTransLift (orderRel ζ S) g.hom.hom), rfl⟩⟩
  essSurj := ⟨fun F => by
    have H : ∀ (x y : C) (f g : x ⟶ y), orderRel ζ S f g → F.obj.obj.map f = F.obj.obj.map g := by
      rintro x y f g ⟨n, hn, rfl⟩
      rw [F.obj.obj.map_comp]
      ext m
      exact ((F.obj.property.zpow y n _).trans (F.property y n hn _)).symm
    exact ⟨⟨CategoryTheory.Quotient.lift (orderRel ζ S) F.obj.obj H,
      fun x m => F.obj.property x.as m⟩, ⟨(KillsOrders ζ S q).isoMk ((IsTwisted ζ q).isoMk
        (CategoryTheory.Quotient.lift.isLift _ _ H))⟩⟩⟩

end Orders

/-! ### Change of the ring -/

section ChangeRing

variable {C : Type u₁} [Category.{v₁} C] (ζ : 𝟭 C ≅ 𝟭 C) {R' : Type u} [CommRing R']

/-- A ring homomorphism `f : R → R'` induces a functor from the `D_{f q}`-modules over `R'` to the
`D_q`-modules over `R`. For example `f` can put `q = 1`. -/
noncomputable def changeRing (f : R →+* R') (q : Rˣ) :
    DqMod.{u, w} ζ (Units.map f.toMonoidHom q) ⥤ DqMod.{u, w} ζ q :=
  ObjectProperty.lift _ ((IsTwisted ζ _).ι ⋙
    (Functor.whiskeringRight _ _ _).obj (ModuleCat.restrictScalars f)) fun F x m => F.property x m

end ChangeRing

/-! ### The torus case -/

section Torus

open MathlibExt.BettiTorus

variable {L : Type*} [AddCommGroup L] (c : L →+ L →+ ℤ)

/-- The loop around the fibre in the Heisenberg group. -/
def heisLoop : 𝟭 (SingleObj (Heis c)) ≅ 𝟭 (SingleObj (Heis c)) :=
  NatIso.ofComponents (fun _ =>
    { hom := (⟨0, 1⟩ : Heis c)
      inv := (⟨0, -1⟩ : Heis c)
      hom_inv_id := by change (⟨0, -1⟩ * ⟨0, 1⟩ : Heis c) = 1; ext <;> simp
      inv_hom_id := by change (⟨0, 1⟩ * ⟨0, -1⟩ : Heis c) = 1; ext <;> simp }) fun f => by
    have h : ∀ a : Heis c, (⟨0, 1⟩ : Heis c) * a = a * ⟨0, 1⟩ := fun a => by
      ext <;> simp [add_comm]
    exact h f

theorem heisLoop_zpow (n : ℤ) :
    (loopAt (heisLoop c) (SingleObj.star _) ^ n).asIso.hom = (⟨0, n⟩ : Heis c) := by
  have h : ∀ x : Aut (SingleObj.star (Heis c)), ∀ n : ℤ,
      (show Heis c from (x ^ n).asIso.hom) = (show Heis c from x.asIso.hom) ^ n := fun x n =>
    map_zpow ((SingleObj.toEnd (Heis c)).symm.toMonoidHom.comp Aut.toEnd) x n
  refine (h _ n).trans ?_
  let z : Multiplicative ℤ →* Heis c :=
    { toFun := fun k => ⟨0, k.toAdd⟩
      map_one' := rfl
      map_mul' := fun a b => by ext <;> simp }
  have := map_zpow z (Multiplicative.ofAdd 1) n
  rw [← ofAdd_zsmul] at this
  change (⟨0, 1⟩ : Heis c) ^ n = _
  refine this.symm.trans ?_
  simp [z]

/-- A twisted functor on the Heisenberg group is a local system with monodromy `q`. -/
def toTwLoc (q : Rˣ) : DqMod.{u, w} (heisLoop c) q ⥤ TwLoc.{u, w} q c where
  obj F :=
    { carrier := F.obj.obj (SingleObj.star _)
      mon :=
        { toFun := fun a => (F.obj.map (X := SingleObj.star _) (Y := SingleObj.star _) a).hom
          map_one' := by
            change (F.obj.map (𝟙 (SingleObj.star (Heis c)))).hom = _
            rw [F.obj.map_id]; rfl
          map_mul' := fun a b => by
            change (F.obj.map (X := SingleObj.star _) (Y := SingleObj.star _)
              (CategoryStruct.comp (X := SingleObj.star (Heis c)) (Y := SingleObj.star _)
                (Z := SingleObj.star _) b a)).hom = _
            rw [F.obj.map_comp]; rfl }
      central := fun n m => by
        have h := F.property.zpow (SingleObj.star _) n m
        rw [heisLoop_zpow] at h
        exact h }
  map f := ⟨f.hom.app _, fun a m =>
    congrArg (fun k => k.hom m)
      (f.hom.naturality (X := SingleObj.star _) (Y := SingleObj.star _) a)⟩
  map_id _ := rfl
  map_comp _ _ := rfl

/-- The `D_q`-modules for the Heisenberg group of a torus are the
local systems with monodromy `q` of `MathlibExt.BettiTorus`. -/
instance heis_isEquivalence (q : Rˣ) : (toTwLoc.{u, w} c q).IsEquivalence where
  faithful := ⟨fun {F G f g} h => by
    ext x : 3
    exact congrArg (fun k : (toTwLoc c q).obj F ⟶ (toTwLoc c q).obj G => k.hom) h⟩
  full := ⟨fun {F G} g => ⟨ObjectProperty.homMk (SingleObj.natTrans g.hom fun a => by
    ext m; exact g.comm a m), rfl⟩⟩
  essSurj := ⟨fun N => by
    let ρ : Heis c →* End N.carrier :=
      { toFun := fun a => .of (ModuleCat.ofHom (N.mon a))
        map_one' := by rw [map_one]; rfl
        map_mul' := fun a b => by rw [map_mul]; rfl }
    refine ⟨⟨SingleObj.functor ρ, fun x m => ?_⟩,
      ⟨TwLoc.mkIso (LinearEquiv.refl R N.carrier) fun a m => rfl⟩⟩
    have h := N.central 1 m
    rw [zpow_one] at h
    exact h⟩

/-- The category of a torus in degree `l`: the Heisenberg group with the powers `κ l m` of the loop
made trivial, because the cocharacter `m` acts on the line bundle with weight `κ l m`. -/
abbrev TorusDegree {Λ : Type*} [AddCommGroup Λ] (κ : Λ →+ Λ →+ ℤ) (l : Λ) :=
  WithOrders (heisLoop c) fun _ => Set.range (κ l)

/-- The condition of `MathlibExt.BettiTorus.IsAutomorphic` in one degree. -/
def AutomorphicAt {Λ : Type*} [AddCommGroup Λ] (κ : Λ →+ Λ →+ ℤ) (l : Λ) (q : Rˣ) :
    ObjectProperty (TwLoc.{u, w} q c) := fun M =>
  ∀ (m : Λ) (x : M.carrier), ((q ^ κ l m : Rˣ) : R) • x = x

/-- **The torus case.** In degree `l` the `D_q`-modules are the local systems with monodromy `q` on
which `q ^ κ l m` acts as `1` for all `m`: the automorphic side of the correspondence for a
torus. -/
theorem torus_equivalence {Λ : Type*} [AddCommGroup Λ] (κ : Λ →+ Λ →+ ℤ) (l : Λ) (q : Rˣ) :
    Nonempty (DqMod.{u, w} (quotLoop (heisLoop c) fun _ => Set.range (κ l)) q ≌
      (AutomorphicAt.{u, w} c κ l q).FullSubcategory) := by
  let T : (KillsOrders.{u, w} (heisLoop c) (fun _ => Set.range (κ l)) q).FullSubcategory ⥤
      (AutomorphicAt.{u, w} c κ l q).FullSubcategory :=
    ObjectProperty.lift _ ((KillsOrders _ _ q).ι ⋙ toTwLoc c q) fun F m x =>
      F.property (SingleObj.star _) _ ⟨m, rfl⟩ x
  have hf : ((KillsOrders.{u, w} (heisLoop c) (fun _ => Set.range (κ l)) q).ι ⋙
      toTwLoc c q).Full := Functor.Full.comp _ _
  have hg : ((KillsOrders.{u, w} (heisLoop c) (fun _ => Set.range (κ l)) q).ι ⋙
      toTwLoc c q).Faithful := Functor.Faithful.comp _ _
  have : T.IsEquivalence :=
    { faithful := ⟨fun {F G f g} h => hg.map_injective (congrArg (fun k => k.hom) h)⟩
      full := ⟨fun {F G} g => by
        obtain ⟨f, h⟩ := hf.map_surjective g.hom
        exact ⟨f, ObjectProperty.hom_ext _ h⟩⟩
      essSurj := ⟨fun N => by
        obtain ⟨F, ⟨e⟩⟩ := Functor.EssSurj.mem_essImage (F := toTwLoc.{u, w} c q) N.obj
        have hF : KillsOrders (heisLoop c) (fun _ => Set.range (κ l)) q F := by
          rintro x _ ⟨m, rfl⟩ y
          have h3 : ∀ y, e.inv.hom.hom (e.hom.hom.hom y) = y := fun y =>
            congrArg (fun k : (toTwLoc c q).obj F ⟶ (toTwLoc c q).obj F => k.hom.hom y) e.hom_inv_id
          refine (h3 _).symm.trans ((congrArg e.inv.hom.hom ?_).trans (h3 y))
          exact (e.hom.hom.hom.map_smul _ y).trans (N.property m _)
        exact ⟨⟨F, hF⟩, ⟨(AutomorphicAt c κ l q).isoMk e⟩⟩⟩ }
  exact ⟨(descendOrders (heisLoop c) _ q).asEquivalence.trans T.asEquivalence⟩

end Torus

/-- **`D_q`-modules as twisted functors.** Let `C` be a category with a central loop `ζ`.
1. If the `n`-th power of the loop is trivial at `x`, then `q ^ n` acts as `1` on every `D_q`-module
   at `x`; if `q ^ n - 1` is a unit, every `D_q`-module vanishes at `x`.
2. If `C` has one open point `o` in the sense of `IsPointSupport`, the fibre at `o` is an
   equivalence from `D_q`-modules to `R`-modules.
3. At `q = 1` the `D_q`-modules are all functors on the category without the loop. -/
theorem dqModule_main {C : Type w} [Category.{w} C] (ζ : 𝟭 C ≅ 𝟭 C) (q : Rˣ) :
    (∀ F : DqMod.{u, w} ζ q, ∀ (x : C) (n : ℤ), loopAt ζ x ^ n = 1 →
      (∀ m : F.obj.obj x, ((q ^ n : Rˣ) : R) • m = m) ∧
      (IsUnit (((q ^ n : Rˣ) : R) - 1) → Subsingleton (F.obj.obj x))) ∧
    (∀ o : C, IsPointSupport ζ o q → (evalAt.{u, w} ζ o q).IsEquivalence) ∧
    (descend.{u, w} (R := R) ζ).IsEquivalence :=
  ⟨fun F _ _ h => ⟨F.property.zpow_smul_eq h, F.property.subsingleton_of_isUnit h⟩,
    fun _ h => evalLoop_isEquivalence h, inferInstance⟩

end QOU.QGeometricLanglands.DqModule
