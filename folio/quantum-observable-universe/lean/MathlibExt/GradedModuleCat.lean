/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Tactic.Group

/-!
# Modules graded by a finite commutative group

An object of `GradedModuleCat R G` is an `R`-module `X` with projections `X.proj g : X → X`, one for
each `g : G`, that are orthogonal idempotents with sum the identity. So `X` is the direct sum of the
images `X_g`. A morphism is a linear map commuting with the projections.

The tensor product has degree `g` part `⨁ X_a ⊗ Y_{a⁻¹ g}`, the unit is `R` in degree `1`, and the
braiding is the flip, which is homogeneous because `G` is commutative. Forgetting the grading is a
faithful strong monoidal functor.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct

universe w

/-- An `R`-module graded by a finite group `G`. -/
structure GradedModuleCat (R : Type w) [CommRing R] (G : Type) [Fintype G] [DecidableEq G] where
  /-- The underlying module. -/
  mod : ModuleCat.{w} R
  /-- The projection onto degree `g`. -/
  proj : G → mod →ₗ[R] mod
  proj_proj : ∀ (g h : G) (x : mod), proj g (proj h x) = if g = h then proj h x else 0
  sum_proj : ∀ x : mod, ∑ g, proj g x = x

namespace GradedModuleCat

variable {R : Type w} [CommRing R] {G : Type} [Fintype G] [DecidableEq G]

/-- A linear map that preserves degree. -/
@[ext]
structure Hom (X Y : GradedModuleCat R G) where
  hom : X.mod ⟶ Y.mod
  comm : ∀ (g : G) (x : X.mod), hom.hom (X.proj g x) = Y.proj g (hom.hom x)

instance : Category (GradedModuleCat R G) where
  Hom := Hom
  id X := ⟨𝟙 X.mod, fun _ _ => rfl⟩
  comp f g := ⟨f.hom ≫ g.hom, fun a x => by
    change g.hom.hom (f.hom.hom _) = _
    rw [f.comm, g.comm]; rfl⟩

@[ext] theorem hom_ext {X Y : GradedModuleCat R G} {f g : X ⟶ Y} (h : f.hom = g.hom) : f = g :=
  Hom.ext h

@[simp] theorem id_hom (X : GradedModuleCat R G) : Hom.hom (𝟙 X) = 𝟙 X.mod := rfl
@[simp] theorem comp_hom {X Y Z : GradedModuleCat R G} (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).hom = f.hom ≫ g.hom := rfl

/-- A homogeneous isomorphism of modules is an isomorphism of graded modules. -/
def mkIso {X Y : GradedModuleCat R G} (e : X.mod ≅ Y.mod)
    (h : ∀ (g : G) (x : X.mod), e.hom.hom (X.proj g x) = Y.proj g (e.hom.hom x)) : X ≅ Y where
  hom := ⟨e.hom, h⟩
  inv := ⟨e.inv, fun g y => by
    have hy : e.hom.hom (e.inv.hom y) = y := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom e.inv_hom_id) y
    have hx : ∀ x, e.inv.hom (e.hom.hom x) = x := fun x =>
      LinearMap.congr_fun (congrArg ModuleCat.Hom.hom e.hom_inv_id) x
    rw [← hx (X.proj g (e.inv.hom y)), h, hy]⟩
  hom_inv_id := hom_ext e.hom_inv_id
  inv_hom_id := hom_ext e.inv_hom_id

/-- The module `M` placed in degree `d`. -/
@[reducible] def single (d : G) (M : ModuleCat.{w} R) : GradedModuleCat R G where
  mod := M
  proj g := if g = d then LinearMap.id else 0
  proj_proj g h x := by
    by_cases hg : g = d <;> by_cases hh : h = d <;> simp [hg, hh]
  sum_proj x := by
    rw [Finset.sum_eq_single d (fun b _ hb => by simp [hb]) (by simp)]; simp

theorem single_proj (d g : G) (M : ModuleCat.{w} R) (x : M) :
    (single d M).proj g x = if g = d then x else 0 := by
  change (if g = d then LinearMap.id else (0 : M →ₗ[R] M)) x = _
  split_ifs <;> rfl

variable [CommGroup G]

/-- The projection onto degree `g` of a tensor product. -/
noncomputable def tProj (X Y : GradedModuleCat R G) (g : G) :
    (X.mod ⊗ Y.mod : ModuleCat.{w} R) →ₗ[R] (X.mod ⊗ Y.mod : ModuleCat.{w} R) :=
  ∑ a, TensorProduct.map (X.proj a) (Y.proj (a⁻¹ * g))

theorem tProj_tmul (X Y : GradedModuleCat R G) (g : G) (x : X.mod) (y : Y.mod) :
    tProj X Y g (x ⊗ₜ[R] y) = ∑ a, X.proj a x ⊗ₜ[R] Y.proj (a⁻¹ * g) y := by
  exact LinearMap.sum_apply _ _ _

omit [CommGroup G] in
@[elab_as_elim]
private theorem tmul_ind {X Y : GradedModuleCat R G}
    {P : (X.mod ⊗ Y.mod : ModuleCat.{w} R) → Prop}
    (t : (X.mod ⊗ Y.mod : ModuleCat.{w} R))
    (ht : ∀ (x : X.mod) (y : Y.mod), P (x ⊗ₜ[R] y))
    (ha : ∀ s t, P s → P t → P (s + t)) : P t :=
  TensorProduct.inductionOn (M := X.mod) (N := Y.mod) t ht ha

/-- The tensor product of graded modules. -/
@[reducible] noncomputable def tObj (X Y : GradedModuleCat R G) : GradedModuleCat R G where
  mod := X.mod ⊗ Y.mod
  proj := tProj X Y
  proj_proj g h t := by
    induction t using tmul_ind with
    | ht x y =>
      rw [tProj_tmul, map_sum]
      simp only [tProj_tmul, X.proj_proj, Y.proj_proj]
      by_cases hgh : g = h
      · subst hgh
        rw [if_pos rfl]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.sum_eq_single a (fun b _ hb => by rw [if_neg hb, zero_tmul]) (by simp)]
        simp
      · rw [if_neg hgh]
        refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => ?_
        by_cases hb : b = a
        · subst hb
          rw [if_neg (show ¬ b⁻¹ * g = b⁻¹ * h from fun h' => hgh (mul_left_cancel h')), tmul_zero]
        · rw [if_neg hb, zero_tmul]
    | ha s t hs ht =>
      rw [map_add, map_add, hs, ht]; split_ifs <;> simp
  sum_proj t := by
    induction t using tmul_ind with
    | ht x y =>
      simp only [tProj_tmul]
      rw [Finset.sum_comm]
      have : ∀ a, ∑ g, X.proj a x ⊗ₜ[R] Y.proj (a⁻¹ * g) y = X.proj a x ⊗ₜ[R] y := fun a => by
        rw [← tmul_sum]
        exact congrArg (X.proj a x ⊗ₜ[R] ·) ((Fintype.sum_equiv (Equiv.mulLeft a⁻¹) _
          (fun g => Y.proj g y) (fun _ => rfl)).trans (Y.sum_proj y))
      simp only [this]
      rw [← sum_tmul, X.sum_proj]
    | ha s t hs ht =>
      simp only [map_add, Finset.sum_add_distrib, hs, ht]

theorem tObj_proj_tmul (X Y : GradedModuleCat R G) (g : G) (x : X.mod) (y : Y.mod) :
    (tObj X Y).proj g (x ⊗ₜ[R] y) = ∑ a, X.proj a x ⊗ₜ[R] Y.proj (a⁻¹ * g) y := tProj_tmul X Y g x y

/-- Two linear maps out of a tensor product that commute with the projections on pure tensors. -/
theorem comm_of_tmul {X Y : GradedModuleCat R G} {Z : GradedModuleCat R G}
    (f : (X.mod ⊗ Y.mod : ModuleCat.{w} R) ⟶ Z.mod) (g : G)
    (h : ∀ x y, f.hom ((tObj X Y).proj g (x ⊗ₜ[R] y)) = Z.proj g (f.hom (x ⊗ₜ[R] y)))
    (t : (X.mod ⊗ Y.mod : ModuleCat.{w} R)) :
    f.hom ((tObj X Y).proj g t) = Z.proj g (f.hom t) := by
  induction t using tmul_ind with
  | ht x y => exact h x y
  | ha s t hs ht => rw [map_add, map_add, hs, ht, map_add, map_add]

/-- The tensor product of morphisms. -/
noncomputable def tHom {X X' Y Y' : GradedModuleCat R G} (f : X ⟶ X') (f' : Y ⟶ Y') :
    tObj X Y ⟶ tObj X' Y' :=
  ⟨f.hom ⊗ₘ f'.hom, fun g => comm_of_tmul (Z := tObj X' Y') _ g fun x y => by
    rw [tObj_proj_tmul, map_sum]
    refine Eq.trans ?_ (tObj_proj_tmul X' Y' g _ _).symm
    refine Finset.sum_congr rfl fun a _ => ?_
    change f.hom.hom _ ⊗ₜ[R] f'.hom.hom _ = _
    rw [f.comm, f'.comm]⟩

noncomputable def lUnit (X : GradedModuleCat R G) :
    tObj (single 1 (𝟙_ (ModuleCat.{w} R))) X ≅ X :=
  mkIso (λ_ X.mod) fun g => comm_of_tmul (Z := X) _ g fun r x => by
    rw [tObj_proj_tmul, Finset.sum_eq_single 1
      (fun b _ hb => by rw [single_proj, if_neg hb, zero_tmul]) (by simp), single_proj, if_pos rfl]
    rw [inv_one, one_mul]
    exact (map_smul (X.proj g) (r : R) x).symm

noncomputable def rUnit (X : GradedModuleCat R G) :
    tObj X (single 1 (𝟙_ (ModuleCat.{w} R))) ≅ X :=
  mkIso (ρ_ X.mod) fun g => comm_of_tmul (Z := X) _ g fun x r => by
    rw [tObj_proj_tmul, Finset.sum_eq_single g
      (fun b _ hb => by
        rw [single_proj, if_neg (fun h => hb (inv_mul_eq_one.1 h)), tmul_zero]) (by simp),
      single_proj, if_pos (inv_mul_cancel g)]
    exact (map_smul (X.proj g) (r : R) x).symm

theorem assoc_comm (X Y Z : GradedModuleCat R G) (g : G) (x : X.mod) (y : Y.mod) (z : Z.mod) :
    (α_ X.mod Y.mod Z.mod).hom.hom ((tObj (tObj X Y) Z).proj g ((x ⊗ₜ[R] y) ⊗ₜ[R] z)) =
      (tObj X (tObj Y Z)).proj g (x ⊗ₜ[R] (y ⊗ₜ[R] z)) := by
  refine (congrArg _ (tObj_proj_tmul (tObj X Y) Z g _ _)).trans ?_
  refine Eq.trans ?_ (tObj_proj_tmul X (tObj Y Z) g _ _).symm
  simp only [tProj_tmul, sum_tmul, tmul_sum, map_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  refine Fintype.sum_equiv (Equiv.mulLeft b⁻¹) _ _ fun a => ?_
  change X.proj b x ⊗ₜ[R] (Y.proj (b⁻¹ * a) y ⊗ₜ[R] Z.proj (a⁻¹ * g) z) =
    X.proj b x ⊗ₜ[R] (Y.proj (b⁻¹ * a) y ⊗ₜ[R] Z.proj ((b⁻¹ * a)⁻¹ * (b⁻¹ * g)) z)
  rw [show (b⁻¹ * a)⁻¹ * (b⁻¹ * g) = a⁻¹ * g by group]

noncomputable def assoc (X Y Z : GradedModuleCat R G) :
    tObj (tObj X Y) Z ≅ tObj X (tObj Y Z) :=
  mkIso (α_ X.mod Y.mod Z.mod) fun g => comm_of_tmul (Z := tObj X (tObj Y Z)) _ g fun t z => by
    change (α_ X.mod Y.mod Z.mod).hom.hom ((tObj (tObj X Y) Z).proj g (t ⊗ₜ[R] z)) =
      (tObj X (tObj Y Z)).proj g ((α_ X.mod Y.mod Z.mod).hom.hom (t ⊗ₜ[R] z))
    induction t using tmul_ind with
    | ht x y => exact assoc_comm X Y Z g x y z
    | ha s t hs ht =>
      rw [add_tmul, map_add, map_add, hs, ht, map_add, map_add]

noncomputable def braid (X Y : GradedModuleCat R G) : tObj X Y ≅ tObj Y X :=
  mkIso (β_ X.mod Y.mod) fun g => comm_of_tmul (Z := tObj Y X) _ g fun x y => by
    rw [tObj_proj_tmul, map_sum]
    refine Eq.trans ?_ (tObj_proj_tmul Y X g y x).symm
    refine Fintype.sum_equiv ((Equiv.inv G).trans (Equiv.mulRight g)) _ _ fun a => ?_
    change Y.proj (a⁻¹ * g) y ⊗ₜ[R] X.proj a x =
      Y.proj (a⁻¹ * g) y ⊗ₜ[R] X.proj ((a⁻¹ * g)⁻¹ * g) x
    rw [show (a⁻¹ * g)⁻¹ * g = a by rw [mul_inv_rev, inv_inv, mul_comm g⁻¹, mul_assoc,
      inv_mul_cancel, mul_one]]

noncomputable instance : MonoidalCategory (GradedModuleCat R G) where
  tensorObj := tObj
  tensorHom := tHom
  whiskerLeft X _ _ f := tHom (𝟙 X) f
  whiskerRight f Y := tHom f (𝟙 Y)
  tensorUnit := single 1 (𝟙_ (ModuleCat.{w} R))
  associator := assoc
  leftUnitor := lUnit
  rightUnitor := rUnit
  tensorHom_def f g := hom_ext (by
    simp only [tHom, comp_hom, id_hom]; simp [MonoidalCategory.tensorHom_def])
  id_tensorHom_id X Y := hom_ext (MonoidalCategory.id_tensorHom_id X.mod Y.mod)
  tensorHom_comp_tensorHom f g h k :=
    hom_ext (MonoidalCategory.tensorHom_comp_tensorHom f.hom g.hom h.hom k.hom)
  whiskerLeft_id X Y := hom_ext (MonoidalCategory.id_tensorHom_id X.mod Y.mod)
  id_whiskerRight X Y := hom_ext (MonoidalCategory.id_tensorHom_id X.mod Y.mod)
  associator_naturality f g h := hom_ext (MonoidalCategory.associator_naturality f.hom g.hom h.hom)
  leftUnitor_naturality {X Y} f := hom_ext (by
    have := MonoidalCategory.leftUnitor_naturality f.hom
    rw [← id_tensorHom] at this; exact this)
  rightUnitor_naturality f := hom_ext (by
    have := MonoidalCategory.rightUnitor_naturality f.hom
    rw [← tensorHom_id] at this; exact this)
  pentagon W X Y Z := hom_ext (by
    have := MonoidalCategory.pentagon W.mod X.mod Y.mod Z.mod
    rw [← id_tensorHom, ← tensorHom_id] at this; exact this)
  triangle X Y := hom_ext (by
    have := MonoidalCategory.triangle X.mod Y.mod
    rw [← id_tensorHom, ← tensorHom_id] at this; exact this)

theorem whiskerLeft_hom (X : GradedModuleCat R G) {Y Z : GradedModuleCat R G} (f : Y ⟶ Z) :
    (X ◁ f).hom = X.mod ◁ f.hom := id_tensorHom _ _
theorem whiskerRight_hom {Y Z : GradedModuleCat R G} (f : Y ⟶ Z) (X : GradedModuleCat R G) :
    (f ▷ X).hom = f.hom ▷ X.mod := tensorHom_id _ _

noncomputable instance : SymmetricCategory (GradedModuleCat R G) where
  braiding := braid
  braiding_naturality_right X _ _ f := hom_ext (by
    rw [comp_hom, comp_hom, whiskerLeft_hom, whiskerRight_hom]
    exact BraidedCategory.braiding_naturality_right X.mod f.hom)
  braiding_naturality_left f Z := hom_ext (by
    rw [comp_hom, comp_hom, whiskerLeft_hom, whiskerRight_hom]
    exact BraidedCategory.braiding_naturality_left f.hom Z.mod)
  hexagon_forward X Y Z := hom_ext (by
    simp only [comp_hom, whiskerLeft_hom, whiskerRight_hom]
    exact BraidedCategory.hexagon_forward X.mod Y.mod Z.mod)
  hexagon_reverse X Y Z := hom_ext (by
    simp only [comp_hom, whiskerLeft_hom, whiskerRight_hom]
    exact BraidedCategory.hexagon_reverse X.mod Y.mod Z.mod)
  symmetry X Y := hom_ext (SymmetricCategory.symmetry X.mod Y.mod)

/-! ### Modules concentrated in degree `1` -/

/-- All of `X` has degree `1`. -/
def DegOne (X : GradedModuleCat R G) : Prop :=
  ∀ (g : G) (x : X.mod), X.proj g x = if g = 1 then x else 0

namespace DegOne

theorem single (M : ModuleCat.{w} R) : DegOne (GradedModuleCat.single (1 : G) M) :=
  fun g x => single_proj 1 g M x

theorem tensor {X Y : GradedModuleCat R G} (hX : DegOne X) (hY : DegOne Y) :
    DegOne (X ⊗ Y) := by
  intro g t
  change (tObj X Y).proj g t = _
  induction t using tmul_ind with
  | ht x y =>
    rw [tObj_proj_tmul, Finset.sum_eq_single 1
      (fun a _ ha => by rw [hX, if_neg ha, zero_tmul]) (by simp),
      hX, if_pos rfl, inv_one, one_mul, hY]
    split_ifs
    · rfl
    · exact tmul_zero _ _
  | ha s t hs ht =>
    rw [map_add, hs, ht]
    split_ifs
    · rfl
    · exact add_zero _

end DegOne

/-- A linear map between modules concentrated in degree `1` is homogeneous. -/
def homOfDegOne {X Y : GradedModuleCat R G} (hX : DegOne X) (hY : DegOne Y)
    (f : X.mod ⟶ Y.mod) : X ⟶ Y :=
  ⟨f, fun g x => by
    rw [hX, hY]
    split_ifs
    · rfl
    · exact map_zero _⟩

/-- The degree of `m ⊗ x` is the degree of `x` when `m` has degree `1`. -/
theorem single_one_tObj_proj (M : ModuleCat.{w} R) (X : GradedModuleCat R G) (g : G) (m : M)
    (x : X.mod) :
    (tObj (single 1 M) X).proj g (m ⊗ₜ[R] x : (M ⊗ X.mod : ModuleCat.{w} R)) =
      (m ⊗ₜ[R] X.proj g x : (M ⊗ X.mod : ModuleCat.{w} R)) := by
  refine (tObj_proj_tmul (single 1 M) X g m x).trans ?_
  rw [Finset.sum_eq_single 1
    (fun a _ ha => by rw [single_proj, if_neg ha]; exact zero_tmul _ _)
    (by simp), single_proj, if_pos rfl, inv_one, one_mul]

omit [CommGroup G] in
/-- A homogeneous map that is an isomorphism of modules is an isomorphism of graded modules. -/
theorem isIso_of_hom {X Y : GradedModuleCat R G} (f : X ⟶ Y) (h : IsIso f.hom) : IsIso f :=
  (mkIso (asIso f.hom) f.comm).isIso_hom

variable (R G) in
/-- Forgetting the grading. -/
def forget : GradedModuleCat R G ⥤ ModuleCat.{w} R where
  obj X := X.mod
  map f := f.hom

instance : (forget R G).Faithful where
  map_injective h := hom_ext h

noncomputable instance : (forget R G).Monoidal :=
  Functor.CoreMonoidal.toMonoidal
    { εIso := Iso.refl _
      μIso := fun _ _ => Iso.refl _
      μIso_hom_natural_left := fun f X => by
        simp only [Iso.refl_hom, Category.comp_id, Category.id_comp]
        exact (whiskerRight_hom f X).symm
      μIso_hom_natural_right := fun X f => by
        simp only [Iso.refl_hom, Category.comp_id, Category.id_comp]
        exact (whiskerLeft_hom X f).symm
      associativity := fun X Y Z => by
        simp only [Iso.refl_hom]
        erw [MonoidalCategory.id_whiskerRight, MonoidalCategory.whiskerLeft_id, Category.id_comp,
          Category.id_comp]
      left_unitality := fun X => by
        simp only [Iso.refl_hom]
        erw [MonoidalCategory.id_whiskerRight, Category.id_comp, Category.id_comp]
        rfl
      right_unitality := fun X => by
        simp only [Iso.refl_hom]
        erw [MonoidalCategory.whiskerLeft_id, Category.id_comp, Category.id_comp]
        rfl }

end GradedModuleCat
