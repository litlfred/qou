/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Functor.KanExtension.Pointwise
import Mathlib.CategoryTheory.Limits.Shapes.ZeroMorphisms
import Mathlib.CategoryTheory.Linear.Basic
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
are a category `C` with an automorphism `ζ` of its identity functor, and a `D_q`-module is a
functor `F` from `C` to `R`-modules for which `F (ζ x)` is multiplication by `q` at every `x`.

The functors here take values in any category `D` that is linear over the commutative ring `R`; the
category of `R`-modules is the case of the paper. That sheaves on `P` are functors on exit paths is
topology and is not formalised here.

## Main definitions

* `IsTwisted ζ q`, `DqMod D ζ q`: the twisted functors and their category.

## Main results

* `IsTwisted.zpow_smul_eq`: if `ζ x ^ n = 1`, then `q ^ n` acts as `1` on `F x`.
* `IsTwisted.isZero`: if in addition `q ^ n - 1` is a unit, then `F x = 0`.
* `restrict_isEquivalence`: if every object outside an open part is of that kind, the twisted
  functors on `C` are those on the open part.
* `evalAt_isEquivalence`: if the open part is one object whose endomorphisms are the powers of the
  loop, the twisted functors are the objects of `D`.
* `descend_isEquivalence`: at `q = 1` the twisted functors are all functors on the category in which
  the loop has been made trivial.
* `descendOrders_isEquivalence`: if some powers of the loop are made trivial, the twisted functors
  are those on which the same powers of `q` act as `1`.
* `torus_isEquivalence`: the case of a torus, the automorphic side of `MathlibExt.BettiTorus`.

## References

* D. Ben-Zvi, D. Nadler, *Betti geometric Langlands*, section 4.10. [benzvi-nadler2016-betti]
-/

set_option autoImplicit false

universe u w v₁ u₁ v₂ u₂ v₃ u₃

open CategoryTheory CategoryTheory.Limits

namespace QOU.QGeometricLanglands.DqModule

variable {R : Type u} [CommRing R]
variable {D : Type u₃} [Category.{v₃} D] [Preadditive D] [Linear R D]

section Definition

variable {C : Type u₁} [Category.{v₁} C]

/-- A functor to an `R`-linear category is twisted if the loop `ζ` acts as multiplication by `q`. -/
def IsTwisted (ζ : 𝟭 C ≅ 𝟭 C) (q : Rˣ) : ObjectProperty (C ⥤ D) := fun F =>
  ∀ x : C, F.map (ζ.hom.app x) = (q : R) • 𝟙 (F.obj x)

variable (D) in
/-- The category of `D_q`-modules for a category `C` with a central loop `ζ`. -/
-- Ref: [benzvi-nadler2016-betti] section 4.10
abbrev DqMod (ζ : 𝟭 C ≅ 𝟭 C) (q : Rˣ) := (IsTwisted (D := D) ζ q).FullSubcategory

/-- The loop at the object `x`. -/
def loopAt (ζ : 𝟭 C ≅ 𝟭 C) (x : C) : Aut x := .of (ζ.app x)

variable {ζ : 𝟭 C ≅ 𝟭 C} {q : Rˣ} {F : C ⥤ D}

theorem IsTwisted.inv (hF : IsTwisted ζ q F) (x : C) :
    F.map (ζ.inv.app x) = ((q⁻¹ : Rˣ) : R) • 𝟙 (F.obj x) := by
  have h : F.map (ζ.hom.app x) ≫ F.map (ζ.inv.app x) = 𝟙 _ := by
    rw [← F.map_comp, Iso.hom_inv_id_app]
    exact F.map_id _
  have h1 : (q : R) • F.map (ζ.inv.app x) = 𝟙 _ := by
    rw [hF x, Linear.smul_comp] at h
    exact (congrArg _ (Category.id_comp _)).symm.trans h
  exact (by rw [← mul_smul, Units.inv_mul, one_smul] :
    F.map (ζ.inv.app x) = ((q⁻¹ : Rˣ) : R) • ((q : R) • F.map (ζ.inv.app x))).trans
      (congrArg _ h1)

/-- The `n`-th power of the loop acts as `q ^ n`. -/
theorem IsTwisted.zpow (hF : IsTwisted ζ q F) (x : C) (n : ℤ) :
    F.map (loopAt ζ x ^ n).asIso.hom = ((q ^ n : Rˣ) : R) • 𝟙 (F.obj x) := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one, Aut.mul_asIso, Iso.trans_hom, F.map_comp, ih, Units.val_mul,
      mul_smul, Linear.comp_smul]
    congr 1
    exact (Category.comp_id _).trans (hF x)
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one, Aut.mul_asIso, Iso.trans_hom, F.map_comp, ih, Units.val_mul,
      mul_smul, Linear.comp_smul]
    congr 1
    exact (Category.comp_id _).trans (hF.inv x)

/-- If the `n`-th power of the loop is trivial at `x`, then `q ^ n` acts as `1` there. -/
theorem IsTwisted.zpow_smul_eq (hF : IsTwisted ζ q F) {x : C} {n : ℤ} (h : loopAt ζ x ^ n = 1) :
    ((q ^ n : Rˣ) : R) • 𝟙 (F.obj x) = 𝟙 (F.obj x) := by
  rw [← hF.zpow, h]
  simp

/-- If moreover `q ^ n - 1` is a unit, a `D_q`-module vanishes at `x`. -/
theorem IsTwisted.isZero (hF : IsTwisted ζ q F) {x : C} {n : ℤ} (h : loopAt ζ x ^ n = 1)
    (hq : IsUnit (((q ^ n : Rˣ) : R) - 1)) : IsZero (F.obj x) := by
  refine (IsZero.iff_id_eq_zero _).2 (hq.smul_eq_zero.1 ?_)
  rw [sub_smul, hF.zpow_smul_eq h, one_smul, sub_self]

/-- Change of the ring along `f : R → R'`, for example the one that puts `q = 1`: if the action of
`R` comes from that of `R'`, the `D_{f q}`-modules over `R'` are the `D_q`-modules over `R`. -/
theorem isTwisted_map_iff {R' : Type*} [CommRing R'] [Linear R' D] (f : R →+* R')
    (hf : ∀ (r : R) (X : D), r • 𝟙 X = f r • 𝟙 X) :
    IsTwisted ζ (Units.map f.toMonoidHom q) F ↔ IsTwisted ζ q F :=
  forall_congr' fun x => by rw [hf]; rfl

end Definition

/-! ### Restriction to an open part -/

section Restrict

variable {C : Type u₁} {U : Type u₂} [Category.{v₁} C] [Category.{v₂} U] (j : U ⥤ C)

/-- The loop of `C` restricts to the loop of `U`. -/
def Compatible (ζU : 𝟭 U ≅ 𝟭 U) (ζ : 𝟭 C ≅ 𝟭 C) : Prop :=
  ∀ a, j.map (ζU.hom.app a) = ζ.hom.app (j.obj a)

variable {j} {ζU : 𝟭 U ≅ 𝟭 U} {ζ : 𝟭 C ≅ 𝟭 C} (hj : Compatible j ζU ζ) (q : Rˣ)

variable (D) in
/-- Restriction of `D_q`-modules along `j`. -/
def restrict : DqMod D ζ q ⥤ DqMod D ζU q :=
  ObjectProperty.lift _ ((IsTwisted ζ q).ι ⋙ (Functor.whiskeringLeft _ _ _).obj j) fun F a => by
    change F.obj.map (j.map (ζU.hom.app a)) = _
    rw [hj a]
    exact F.property (j.obj a)

/-- The part `j` is open, and outside it every object carries a power of the loop that is trivial
although `q` to that power minus `1` is a unit. -/
structure IsSupport (j : U ⥤ C) (ζ : 𝟭 C ≅ 𝟭 C) (q : Rˣ) : Prop where
  /-- An exit path that starts in the open part stays there. -/
  isOpen : ∀ (a : U) (y : C), (j.obj a ⟶ y) → j.essImage y
  /-- Outside the open part the loop has finite order `n` and `q ^ n - 1` is a unit. -/
  outside : ∀ y : C, ¬ j.essImage y →
    ∃ n : ℤ, loopAt ζ y ^ n = 1 ∧ IsUnit (((q ^ n : Rˣ) : R) - 1)

variable {q} (hs : IsSupport j ζ q)

include hs in
theorem IsSupport.isZero {F : C ⥤ D} (hF : IsTwisted ζ q F) {y : C} (hy : ¬ j.essImage y) :
    IsZero (F.obj y) := by
  obtain ⟨n, h, hq⟩ := hs.outside y hy
  exact hF.isZero h hq

include hs in
theorem restrict_faithful : (restrict D hj q).Faithful where
  map_injective {F G f g} h := by
    ext y : 3
    by_cases hy : j.essImage y
    · obtain ⟨a, ⟨e⟩⟩ := hy
      have h1 : f.hom.app (j.obj a) = g.hom.app (j.obj a) :=
        congrArg (fun k : (restrict D hj q).obj F ⟶ (restrict D hj q).obj G => k.hom.app a) h
      rw [← cancel_epi (F.obj.map e.hom), f.hom.naturality, g.hom.naturality, h1]
    · exact (hs.isZero F.property hy).eq_of_src _ _

section Extension

variable [j.Full] [j.Faithful] (N : U ⥤ D) [j.HasPointwiseLeftKanExtension N]

/-- The unit of the extension is an isomorphism on the open part. -/
instance isIso_unit_app (a : U) : IsIso ((j.leftKanExtensionUnit N).app a) :=
  (Functor.isPointwiseLeftKanExtensionOfIsLeftKanExtension _ (j.leftKanExtensionUnit N) (j.obj a)).isIso_hom_app

omit [Linear R D] [j.Full] [j.Faithful] in
include hs in
/-- The extension is zero outside the open part. -/
theorem isZero_extension {y : C} (hy : ¬ j.essImage y) :
    IsZero ((j.leftKanExtension N).obj y) := by
  have hemp : IsEmpty (CostructuredArrow j y) := ⟨fun c => hy (hs.isOpen c.left y c.hom)⟩
  exact (isColimitEquivIsInitialOfIsEmpty _ _
    (Functor.isPointwiseLeftKanExtensionOfIsLeftKanExtension _ (j.leftKanExtensionUnit N) y)).isZero

end Extension

variable [∀ N : U ⥤ D, j.HasPointwiseLeftKanExtension N]

include hs in
theorem restrict_full [j.Full] [j.Faithful] : (restrict D hj q).Full where
  map_surjective {F G} α := by
    let η := j.leftKanExtensionUnit (j ⋙ F.obj)
    let c : j.leftKanExtension (j ⋙ F.obj) ⟶ F.obj :=
      (j.leftKanExtension (j ⋙ F.obj)).descOfIsLeftKanExtension η F.obj (𝟙 _)
    have hc : ∀ a, η.app a ≫ c.app (j.obj a) = 𝟙 _ := fun a =>
      Functor.descOfIsLeftKanExtension_fac_app _ η F.obj (𝟙 _) a
    have hi : ∀ y, IsIso (c.app y) := fun y => by
      by_cases hy : j.essImage y
      · obtain ⟨a, ⟨e⟩⟩ := hy
        have h1 : IsIso (c.app (j.obj a)) := by
          have : c.app (j.obj a) = inv (η.app a) := (IsIso.inv_eq_of_hom_inv_id (hc a)).symm
          rw [this]; infer_instance
        exact (NatTrans.isIso_app_iff_of_iso c e).1 h1
      · exact (isZero_extension hs _ hy).isIso (hs.isZero F.property hy) _
    have : IsIso c := NatIso.isIso_of_isIso_app c
    let d := (j.leftKanExtension (j ⋙ F.obj)).descOfIsLeftKanExtension η G.obj α.hom
    refine ⟨ObjectProperty.homMk (inv c ≫ d), ?_⟩
    ext a : 3
    have h1 : inv (c.app (j.obj a)) = η.app a := IsIso.inv_eq_of_inv_hom_id (hc a)
    change (inv c ≫ d).app (j.obj a) = α.hom.app a
    rw [NatTrans.comp_app, NatIso.isIso_inv_app, h1]
    exact Functor.descOfIsLeftKanExtension_fac_app _ η G.obj α.hom a

include hs in
theorem restrict_essSurj [j.Full] [j.Faithful] : (restrict D hj q).EssSurj where
  mem_essImage N := by
    let E := j.leftKanExtension N.obj
    let η : N.obj ⟶ j ⋙ E := j.leftKanExtensionUnit N.obj
    have hE : IsTwisted ζ q E := fun y => by
      by_cases hy : j.essImage y
      · obtain ⟨a, ⟨e⟩⟩ := hy
        let t : N.obj.obj a ≅ E.obj y := asIso (η.app a) ≪≫ E.mapIso e
        have h1 : t.hom ≫ E.map (ζ.hom.app y) = N.obj.map (ζU.hom.app a) ≫ t.hom := by
          have h2 := η.naturality (ζU.hom.app a)
          have h3 := ζ.hom.naturality e.hom
          simp only [Functor.comp_map, hj a, Functor.id_map, Functor.id_obj] at h2 h3
          simp only [t, Iso.trans_hom, asIso_hom, Functor.mapIso_hom, Category.assoc]
          rw [← E.map_comp, h3, E.map_comp, ← Category.assoc, ← Category.assoc]
          congr 1
          exact h2.symm
        rw [← cancel_epi t.hom, h1, N.property a]
        exact (Linear.smul_comp _ _ _ _ _ _).trans
          ((congrArg _ ((Category.id_comp _).trans (Category.comp_id _).symm)).trans
            (Linear.comp_smul _ _ _ _ _ _).symm)
      · exact (isZero_extension hs N.obj hy).eq_of_src _ _
    have : IsIso η := NatIso.isIso_of_isIso_app η
    exact ⟨⟨E, hE⟩, ⟨(IsTwisted ζU q).isoMk (asIso η).symm⟩⟩

include hs in
/-- **Support.** If every object outside an open part `j` has a power `n` of the loop that is
trivial while `q ^ n - 1` is a unit, restriction to the open part is an equivalence. -/
theorem restrict_isEquivalence [j.Full] [j.Faithful] : (restrict D hj q).IsEquivalence where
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

theorem loopFunctor_compatible : Compatible (loopFunctor ζ o) loopGen.{w} ζ := fun a => by
  change (loopAt ζ o ^ (1 : ℤ)).asIso.hom = _
  rw [zpow_one]
  rfl

variable (D) in
/-- The value of a twisted functor on the loops. -/
def evalGen (q : Rˣ) : DqMod D loopGen.{w} q ⥤ D :=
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

instance evalGen_isEquivalence (q : Rˣ) : (evalGen.{u, w} D q).IsEquivalence where
  faithful := ⟨fun {F G f g} h => by ext x : 3; exact h⟩
  full := ⟨fun {F G} g => ⟨ObjectProperty.homMk (SingleObj.natTrans g fun a => by
    have hF := F.property.zpow (SingleObj.star _) a.down.toAdd
    have hG := G.property.zpow (SingleObj.star _) a.down.toAdd
    rw [loopGen_zpow] at hF hG
    refine (congrArg (· ≫ g) hF).trans (Eq.trans ?_ (congrArg (g ≫ ·) hG).symm)
    exact (Linear.smul_comp _ _ _ _ _ _).trans
      ((congrArg _ ((Category.id_comp _).trans (Category.comp_id _).symm)).trans
        (Linear.comp_smul _ _ _ _ _ _).symm)), rfl⟩⟩
  essSurj := ⟨fun M => by
    let ρ : Loops.{w} →* End M :=
      { toFun := fun a => .of (((q ^ a.down.toAdd : Rˣ) : R) • 𝟙 M)
        map_one' := by ext; simp
        map_mul' := fun a b => by
          ext
          simp [zpow_add, mul_smul, Linear.comp_smul] }
    refine ⟨⟨SingleObj.functor ρ, fun x => ?_⟩, ⟨Iso.refl _⟩⟩
    change ((q ^ (1 : ℤ) : Rˣ) : R) • 𝟙 M = _
    rw [zpow_one]
    rfl⟩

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

variable (D) in
/-- The value of a `D_q`-module at `o`. -/
def evalAt (ζ : 𝟭 C ≅ 𝟭 C) (o : C) (q : Rˣ) : DqMod D ζ q ⥤ D :=
  (IsTwisted ζ q).ι ⋙ (evaluation _ _).obj o

/-- **One open point.** Under the hypotheses of `IsPointSupport` the value at `o` is an equivalence
from the `D_q`-modules with values in `D` to `D`. -/
theorem evalAt_isEquivalence [HasColimitsOfSize.{w, w} D] (h : IsPointSupport ζ o q) :
    (evalAt D ζ o q).IsEquivalence := by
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
  have := restrict_isEquivalence (D := D) (loopFunctor_compatible ζ o) hs
  exact Functor.isEquivalence_trans (restrict D (loopFunctor_compatible ζ o) q) (evalGen D q)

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

variable (R D) in
/-- A functor on the category without the loop is a twisted functor for `q = 1`. -/
def descend : (Base ζ ⥤ D) ⥤ DqMod D ζ (1 : Rˣ) :=
  ObjectProperty.lift _ ((Functor.whiskeringLeft _ _ _).obj (baseFunctor ζ)) fun F x => by
    have h : (baseFunctor ζ).map (ζ.hom.app x) = 𝟙 _ := by
      rw [← (baseFunctor ζ).map_id]
      exact (CategoryTheory.Quotient.sound _ (by simp [loopRel])).symm
    change F.map ((baseFunctor ζ).map (ζ.hom.app x)) = _
    rw [h, F.map_id]
    simp

/-- **The value at `q = 1`.** The twisted functors for `q = 1` are all functors on the category in
which the loop is trivial. -/
instance descend_isEquivalence : (descend R D ζ).IsEquivalence where
  faithful :=
    have : (descend R D ζ ⋙ (IsTwisted ζ 1).ι).Faithful :=
      inferInstanceAs ((Functor.whiskeringLeft _ _ _).obj (baseFunctor ζ)).Faithful
    Functor.Faithful.of_comp _ (IsTwisted ζ 1).ι
  full :=
    have : (descend R D ζ ⋙ (IsTwisted ζ 1).ι).Full :=
      inferInstanceAs ((Functor.whiskeringLeft _ _ _).obj (baseFunctor ζ)).Full
    Functor.Full.of_comp_faithful _ (IsTwisted ζ 1).ι
  essSurj := ⟨fun F => by
    refine ⟨CategoryTheory.Quotient.lift (loopRel ζ) F.obj fun x y f g h => ?_,
      ⟨(IsTwisted ζ 1).isoMk (CategoryTheory.Quotient.lift.isLift _ _ _)⟩⟩
    rw [show g = f ≫ ζ.hom.app y from h, F.obj.map_comp, F.property y, Units.val_one, one_smul]
    exact (Category.comp_id _).symm⟩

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
  NatIso.ofComponents (fun x => (orderFunctor ζ S).mapIso (ζ.app x.as)) fun {x y} f => by
    obtain ⟨f, rfl⟩ := (orderFunctor ζ S).map_surjective (X := x.as) (Y := y.as) f
    change (orderFunctor ζ S).map f ≫ (orderFunctor ζ S).map (ζ.hom.app y.as) =
      (orderFunctor ζ S).map (ζ.hom.app x.as) ≫ (orderFunctor ζ S).map f
    rw [← Functor.map_comp, ← Functor.map_comp]
    exact congrArg _ (ζ.hom.naturality f)

variable (D) in
/-- The scalars `q ^ n` with `n` in `S` act as `1`. -/
def KillsOrders (q : Rˣ) : ObjectProperty (DqMod D ζ q) := fun F =>
  ∀ x, ∀ n ∈ S x, ((q ^ n : Rˣ) : R) • 𝟙 (F.obj.obj x) = 𝟙 _

variable (D) in
/-- Composition with the projection to the quotient. -/
def descendOrders (q : Rˣ) : DqMod D (quotLoop ζ S) q ⥤ (KillsOrders D ζ S q).FullSubcategory :=
  ObjectProperty.lift _ (ObjectProperty.lift _ ((IsTwisted (quotLoop ζ S) q).ι ⋙
    (Functor.whiskeringLeft _ _ _).obj (orderFunctor ζ S))
      fun F x => F.property ((orderFunctor ζ S).obj x))
    fun F x n hn => by
      have h0 : IsTwisted ζ q (orderFunctor ζ S ⋙ F.obj) :=
        fun x => F.property ((orderFunctor ζ S).obj x)
      have h : (orderFunctor ζ S).map (loopAt ζ x ^ n).asIso.hom = 𝟙 _ := by
        rw [← (orderFunctor ζ S).map_id]
        exact (CategoryTheory.Quotient.sound _ ⟨n, hn, (Category.id_comp _).symm⟩).symm
      refine (h0.zpow x n).symm.trans ?_
      change F.obj.map ((orderFunctor ζ S).map _) = _
      rw [h, F.obj.map_id]
      rfl

/-- The twisted functors on the quotient are the twisted functors on `C` on which `q ^ n` acts as
`1` for the listed `n`. -/
instance descendOrders_isEquivalence (q : Rˣ) : (descendOrders D ζ S q).IsEquivalence where
  faithful := ⟨fun {F G f g} h => by
    ext x : 3
    exact congrArg (fun k : (descendOrders D ζ S q).obj F ⟶ (descendOrders D ζ S q).obj G =>
      k.hom.hom.app x.as) h⟩
  full := ⟨fun {F G} g => ⟨ObjectProperty.homMk
    (CategoryTheory.Quotient.natTransLift (orderRel ζ S) g.hom.hom), rfl⟩⟩
  essSurj := ⟨fun F => by
    have H : ∀ (x y : C) (f g : x ⟶ y), orderRel ζ S f g → F.obj.obj.map f = F.obj.obj.map g := by
      rintro x y f g ⟨n, hn, rfl⟩
      rw [F.obj.obj.map_comp, F.obj.property.zpow y n, F.property y n hn, Category.comp_id]
    exact ⟨⟨CategoryTheory.Quotient.lift (orderRel ζ S) F.obj.obj H,
      fun x => F.obj.property x.as⟩, ⟨(KillsOrders D ζ S q).isoMk ((IsTwisted ζ q).isoMk
        (CategoryTheory.Quotient.lift.isLift _ _ H))⟩⟩⟩

end Orders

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

/-- The category of a torus in degree `l`: the Heisenberg group with the powers `κ l m` of the loop
made trivial, because the cocharacter `m` acts on the line bundle with weight `κ l m`. -/
abbrev TorusDegree {Λ : Type*} [AddCommGroup Λ] (κ : Λ →+ Λ →+ ℤ) (l : Λ) :=
  WithOrders (heisLoop c) fun _ => Set.range (κ l)

/-- **The torus case.** In degree `l` the `D_q`-modules are the representations of the Heisenberg
group on which the loop acts as `q` and every `q ^ κ l m` acts as `1`. These are the conditions
`TwLoc.central` and `IsAutomorphic` of the automorphic side in `MathlibExt.BettiTorus`. -/
theorem torus_isEquivalence {Λ : Type*} [AddCommGroup Λ] (κ : Λ →+ Λ →+ ℤ) (l : Λ) (q : Rˣ) :
    (descendOrders D (heisLoop c) (fun _ => Set.range (κ l)) q).IsEquivalence :=
  inferInstance

end Torus

/-- **`D_q`-modules as twisted functors.** Let `C` be a category with a central loop `ζ`.
1. If the `n`-th power of the loop is trivial at `x`, then `q ^ n` acts as `1` on every `D_q`-module
   at `x`; if `q ^ n - 1` is a unit, every `D_q`-module vanishes at `x`.
2. If `C` has one open point `o` in the sense of `IsPointSupport`, the value at `o` is an
   equivalence from the `D_q`-modules with values in `D` to `D`.
3. At `q = 1` the `D_q`-modules are all functors on the category without the loop. -/
theorem dqModule_main [HasColimitsOfSize.{w, w} D] {C : Type w} [Category.{w} C] (ζ : 𝟭 C ≅ 𝟭 C)
    (q : Rˣ) :
    (∀ F : DqMod D ζ q, ∀ (x : C) (n : ℤ), loopAt ζ x ^ n = 1 →
      ((q ^ n : Rˣ) : R) • 𝟙 (F.obj.obj x) = 𝟙 _ ∧
      (IsUnit (((q ^ n : Rˣ) : R) - 1) → IsZero (F.obj.obj x))) ∧
    (∀ o : C, IsPointSupport ζ o q → (evalAt D ζ o q).IsEquivalence) ∧
    (descend R D ζ).IsEquivalence :=
  ⟨fun F _ _ h => ⟨F.property.zpow_smul_eq h, F.property.isZero h⟩,
    fun _ h => evalAt_isEquivalence h, inferInstance⟩

end QOU.QGeometricLanglands.DqModule
