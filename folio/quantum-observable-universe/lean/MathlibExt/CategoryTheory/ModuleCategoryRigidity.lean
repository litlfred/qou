/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Frederick Leitner
-/
import Mathlib.CategoryTheory.Monoidal.Action.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.CategoryTheory.EssentialImage
import Mathlib.Algebra.Group.PUnit
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Linear functors out of a cyclic module category

Let `C` be a monoidal category acting on `D` and `E`, and let `d₀ : D` be such that `c ↦ c ⊙ₗ d₀`
is full and essentially surjective: `D` is *cyclic* on `d₀`. A linear functor `D ⥤ E` is then
determined by its value on `d₀`.

* `Cyclic.homEquiv`: linear natural transformations `F ⟶ G` are the morphisms `F d₀ ⟶ G d₀`.
* `Cyclic.existsUnique_iso`: an isomorphism `F d₀ ≅ G d₀` extends to exactly one linear natural
  isomorphism `F ≅ G`. So a linear functor with a chosen value on `d₀` is unique up to a unique
  isomorphism.

* `existsUnique_iso_of_normalised`: two linear equivalences `D ≌ C` that send `d₀` to the unit are
  isomorphic by exactly one linear isomorphism that respects the normalisation.

The choice of the value on `d₀` cannot be dropped. In the category `WeightLine R Λ` of free lines
over a commutative ring `R` with a weight in an abelian group `Λ` (the characters of a torus),
tensoring with a line of weight `l` is linear and does not change the underlying line. It is
isomorphic to the identity only for `l = 0`:

* `WeightLine.exists_linear_fibre_compatible_not_iso`.

In geometric Langlands the category is that of quasi-coherent sheaves on the stack of local
systems, the action is the Hecke (spectral) action, and the normalisation is the Whittaker one
[gaitsgory-raskin2024-glc1, Section 0.1.5]. The statements here are about ordinary categories.
-/

set_option autoImplicit false

namespace MathlibExt.ModuleCategoryRigidity

open CategoryTheory MonoidalCategory MonoidalLeftAction Functor.LaxLeftLinear
  Functor.OplaxLeftLinear Functor.LeftLinear

universe v₁ v₂ v₃ u₁ u₂ u₃

section Cyclic

variable (C : Type u₁) [Category.{v₁} C] [MonoidalCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalLeftAction C D]
variable {E : Type u₃} [Category.{v₃} E] [MonoidalLeftAction C E]

/-- The orbit functor `c ↦ c ⊙ₗ d₀`. -/
@[simps] def orbit (d₀ : D) : C ⥤ D where
  obj c := c ⊙ₗ d₀
  map f := f ⊵ₗ d₀

/-- `D` is cyclic on `d₀` if the orbit functor of `d₀` is full and essentially surjective. -/
class Cyclic (d₀ : D) : Prop where
  full : (orbit C d₀).Full
  essSurj : (orbit C d₀).EssSurj

/-- A natural transformation of linear functors is linear if it commutes with the action. -/
def IsLinear {F G : D ⥤ E} [F.LeftLinear C] [G.LeftLinear C] (α : F ⟶ G) : Prop :=
  ∀ (c : C) (d : D), μₗ F c d ≫ α.app (c ⊙ₗ d) = c ⊴ₗ α.app d ≫ μₗ G c d

variable {C}
variable {F G H : D ⥤ E} [F.LeftLinear C] [G.LeftLinear C] [H.LeftLinear C]

theorem IsLinear.id : IsLinear C (𝟙 F) := fun c d => by simp

theorem IsLinear.comp {α : F ⟶ G} {β : G ⟶ H} (hα : IsLinear C α) (hβ : IsLinear C β) :
    IsLinear C (α ≫ β) := fun c d => by
  rw [NatTrans.comp_app, NatTrans.comp_app, ← Category.assoc, hα, Category.assoc, hβ,
    actionHomRight_comp, Category.assoc]

namespace Cyclic

variable (d₀ : D)

/-- The value at `c ⊙ₗ d₀` of the linear transformation with value `φ` at `d₀`. -/
def orbitApp (φ : F.obj d₀ ⟶ G.obj d₀) (c : C) : F.obj (c ⊙ₗ d₀) ⟶ G.obj (c ⊙ₗ d₀) :=
  δₗ F c d₀ ≫ c ⊴ₗ φ ≫ μₗ G c d₀

theorem orbitApp_naturality (φ : F.obj d₀ ⟶ G.obj d₀) {c c' : C} (f : c ⟶ c') :
    F.map (f ⊵ₗ d₀) ≫ orbitApp d₀ φ c' = orbitApp d₀ φ c ≫ G.map (f ⊵ₗ d₀) := by
  simp only [orbitApp, Category.assoc]
  rw [δₗ_naturality_left_assoc, ← μₗ_naturality_left, action_exchange_assoc]

variable [hc : Cyclic C d₀]

omit hc in
theorem app_eq {α : F ⟶ G} (hα : IsLinear C α) (c : C) :
    α.app (c ⊙ₗ d₀) = orbitApp d₀ (α.app d₀) c := by
  rw [orbitApp, ← hα, δₗ_comp_μₗ_assoc]

/-- Two linear transformations that agree at `d₀` are equal. -/
theorem ext {α β : F ⟶ G} (hα : IsLinear C α) (hβ : IsLinear C β)
    (h : α.app d₀ = β.app d₀) : α = β := by
  ext d
  haveI := hc.essSurj
  let e : (orbit C d₀).obj ((orbit C d₀).objPreimage d) ≅ d := (orbit C d₀).objObjPreimageIso d
  rw [← cancel_epi (F.map e.hom), α.naturality, β.naturality]
  congr 1
  exact (app_eq d₀ hα _).trans ((congrArg (orbitApp d₀ · _) h).trans (app_eq d₀ hβ _).symm)

variable (C) in
/-- The object of `C` that is sent to `d`. -/
noncomputable def pre (d : D) : C :=
  haveI := hc.essSurj; (orbit C d₀).objPreimage d

variable (C) in
/-- The isomorphism `pre d ⊙ₗ d₀ ≅ d`. -/
noncomputable def preIso (d : D) : pre C d₀ d ⊙ₗ d₀ ≅ d :=
  haveI := hc.essSurj; (orbit C d₀).objObjPreimageIso d

theorem orbitApp_naturality' (φ : F.obj d₀ ⟶ G.obj d₀) {c c' : C} (g : c ⊙ₗ d₀ ⟶ c' ⊙ₗ d₀) :
    F.map g ≫ orbitApp d₀ φ c' = orbitApp d₀ φ c ≫ G.map g := by
  haveI := hc.full
  obtain ⟨f, rfl⟩ := (orbit C d₀).map_surjective (X := c) (Y := c') g
  exact orbitApp_naturality d₀ φ f

variable (C) in
/-- The linear transformation with value `φ` at `d₀`. -/
noncomputable def extend (φ : F.obj d₀ ⟶ G.obj d₀) : F ⟶ G where
  app d := F.map (preIso C d₀ d).inv ≫ orbitApp d₀ φ (pre C d₀ d) ≫ G.map (preIso C d₀ d).hom
  naturality d d' g := by
    have h := orbitApp_naturality' (C := C) (F := F) (G := G) d₀ φ
      ((preIso C d₀ d).hom ≫ g ≫ (preIso C d₀ d').inv)
    rw [← cancel_epi (F.map (preIso C d₀ d).hom)]
    simp only [Functor.map_comp, Category.assoc] at h
    rw [reassoc_of% h]
    simp [← Functor.map_comp, ← Functor.map_comp_assoc]

theorem extend_app_orbit (φ : F.obj d₀ ⟶ G.obj d₀) (c : C) :
    (extend C d₀ φ).app (c ⊙ₗ d₀) = orbitApp d₀ φ c := by
  have h := orbitApp_naturality' (C := C) (F := F) (G := G) d₀ φ (preIso C d₀ (c ⊙ₗ d₀)).hom
  change F.map _ ≫ orbitApp d₀ φ _ ≫ G.map _ = _
  rw [← h, ← Functor.map_comp_assoc, Iso.inv_hom_id, Functor.map_id, Category.id_comp]

/-- The extension at any `d`, computed from any isomorphism `c ⊙ₗ d₀ ≅ d`. -/
theorem extend_app (φ : F.obj d₀ ⟶ G.obj d₀) {c : C} {d : D} (e : c ⊙ₗ d₀ ≅ d) :
    (extend C d₀ φ).app d = F.map e.inv ≫ orbitApp d₀ φ c ≫ G.map e.hom := by
  rw [← extend_app_orbit, ← NatTrans.naturality, ← Functor.map_comp_assoc, Iso.inv_hom_id,
    Functor.map_id, Category.id_comp]

theorem extend_app_base (φ : F.obj d₀ ⟶ G.obj d₀) : (extend C d₀ φ).app d₀ = φ := by
  rw [extend_app d₀ φ (λₗ[C] d₀), orbitApp]
  have h := μₗ_unitality (C := C) G d₀
  have h' := δₗ_unitality_inv (C := C) F d₀
  simp only [Category.assoc]
  rw [← h, ← Category.assoc, ← h', MonoidalLeftAction.unit_actionHomRight]
  simp

omit hc in
theorem orbitApp_tensor (φ : F.obj d₀ ⟶ G.obj d₀) (c c' : C) :
    orbitApp d₀ φ (c ⊗ c') = F.map (αₗ c c' d₀).hom ≫ δₗ F c (c' ⊙ₗ d₀) ≫
      c ⊴ₗ orbitApp d₀ φ c' ≫ μₗ G c (c' ⊙ₗ d₀) ≫ G.map (αₗ c c' d₀).inv := by
  have h := δₗ_associativity F c c' d₀
  have h' := μₗ_associativity_inv G c c' d₀
  simp only [orbitApp, actionHomRight_comp, Category.assoc]
  rw [h', ← reassoc_of% h]
  simp

theorem extend_isLinear (φ : F.obj d₀ ⟶ G.obj d₀) : IsLinear C (extend C d₀ φ) := by
  intro c d
  let e := preIso C d₀ d
  let e' : (c ⊗ pre C d₀ d) ⊙ₗ d₀ ≅ c ⊙ₗ d :=
    αₗ c (pre C d₀ d) d₀ ≪≫ ⟨c ⊴ₗ e.hom, c ⊴ₗ e.inv, by simp [← actionHomRight_comp],
      by simp [← actionHomRight_comp]⟩
  rw [extend_app d₀ φ e', extend_app d₀ φ e, orbitApp_tensor]
  simp only [e', Iso.trans_inv, Iso.trans_hom, Functor.map_comp, Category.assoc,
    actionHomRight_comp, μₗ_naturality_right]
  simp [← Functor.map_comp_assoc]

variable (C F G) in
/-- **Linear transformations out of a cyclic module category** are the morphisms at the
generator. -/
noncomputable def homEquiv :
    {α : F ⟶ G // IsLinear C α} ≃ (F.obj d₀ ⟶ G.obj d₀) where
  toFun α := α.1.app d₀
  invFun φ := ⟨extend C d₀ φ, extend_isLinear d₀ φ⟩
  left_inv α := Subtype.ext (ext d₀ (extend_isLinear d₀ _) α.2 (extend_app_base d₀ _))
  right_inv φ := extend_app_base d₀ φ

variable (C) in
/-- **Rigidity with a normalisation.** An isomorphism of the values at the generator extends to
exactly one linear natural isomorphism. -/
theorem existsUnique_iso (e : F.obj d₀ ≅ G.obj d₀) :
    ∃! η : F ≅ G, IsLinear C η.hom ∧ η.hom.app d₀ = e.hom := by
  refine ⟨⟨extend C d₀ e.hom, extend C d₀ e.inv, ?_, ?_⟩,
    ⟨extend_isLinear d₀ _, extend_app_base d₀ _⟩, fun η h => Iso.ext ?_⟩
  · refine ext d₀ ((extend_isLinear d₀ _).comp (extend_isLinear d₀ _)) IsLinear.id ?_
    simp [extend_app_base]
  · refine ext d₀ ((extend_isLinear d₀ _).comp (extend_isLinear d₀ _)) IsLinear.id ?_
    simp [extend_app_base]
  · exact ext d₀ h.1 (extend_isLinear d₀ _) (h.2.trans (extend_app_base d₀ _).symm)

variable (C F G) in
/-- Linear functors out of `D` are linearly isomorphic exactly when their values at the generator
are isomorphic. -/
theorem nonempty_iso_iff :
    (∃ η : F ≅ G, IsLinear C η.hom) ↔ Nonempty (F.obj d₀ ≅ G.obj d₀) :=
  ⟨fun ⟨η, _⟩ => ⟨η.app d₀⟩, fun ⟨e⟩ =>
    let ⟨η, h, _⟩ := existsUnique_iso C d₀ e
    ⟨η, h.1⟩⟩

end Cyclic

/-- If `L` is linear and sends `d₀` to the unit, then it sends `c ⊙ₗ d₀` to `c`. -/
def orbitCompIso (L : D ⥤ C) [L.LeftLinear C] {d₀ : D} (e : L.obj d₀ ≅ 𝟙_ C) :
    orbit C d₀ ⋙ L ≅ 𝟭 C := NatIso.ofComponents
  (fun c => (μₗIso L c d₀).symm ≪≫ whiskerLeftIso c e ≪≫ ρ_ c) fun {c c'} f => by
    have h : f ▷ L.obj d₀ ≫ c' ◁ e.hom = c ◁ e.hom ≫ f ▷ 𝟙_ C :=
      (whisker_exchange f e.hom).symm
    change L.map (f ⊵ₗ d₀) ≫ δₗ L c' d₀ ≫ c' ◁ e.hom ≫ (ρ_ c').hom =
      (δₗ L c d₀ ≫ c ◁ e.hom ≫ (ρ_ c).hom) ≫ f
    rw [δₗ_naturality_left_assoc]
    change δₗ L c d₀ ≫ f ▷ L.obj d₀ ≫ _ = _
    rw [reassoc_of% h, rightUnitor_naturality, Category.assoc, Category.assoc]

/-- If a linear equivalence sends `d₀` to the unit, the orbit functor of `d₀` is an equivalence. -/
theorem orbit_isEquivalence (L : D ≌ C) [L.functor.LeftLinear C] {d₀ : D}
    (e : L.functor.obj d₀ ≅ 𝟙_ C) : (orbit C d₀).IsEquivalence := by
  haveI : (orbit C d₀ ⋙ L.functor).IsEquivalence :=
    Functor.isEquivalence_of_iso (orbitCompIso L.functor e).symm
  exact Functor.isEquivalence_of_comp_right (orbit C d₀) L.functor

/-- A linear equivalence `L : D ≌ C` makes `D` cyclic on any object that `L` sends to the unit. -/
theorem cyclic_of_equivalence (L : D ≌ C) [L.functor.LeftLinear C] {d₀ : D}
    (e : L.functor.obj d₀ ≅ 𝟙_ C) : Cyclic C d₀ :=
  haveI := orbit_isEquivalence L e
  ⟨inferInstance, inferInstance⟩

/-- **Uniqueness of a normalised linear equivalence.** Let `L` and `L'` be linear equivalences from
`D` to `C`, and let both be normalised: `e` and `e'` identify their values at `d₀` with the unit.
Then there is exactly one linear isomorphism `L ≅ L'` that respects `e` and `e'`. -/
-- Ref: [gaitsgory-raskin2024-glc1]
theorem existsUnique_iso_of_normalised (L L' : D ≌ C) [L.functor.LeftLinear C]
    [L'.functor.LeftLinear C] {d₀ : D} (e : L.functor.obj d₀ ≅ 𝟙_ C)
    (e' : L'.functor.obj d₀ ≅ 𝟙_ C) :
    ∃! η : L.functor ≅ L'.functor, IsLinear C η.hom ∧ η.hom.app d₀ ≫ e'.hom = e.hom := by
  haveI := cyclic_of_equivalence L e
  have h (η : L.functor ≅ L'.functor) :
      η.hom.app d₀ ≫ e'.hom = e.hom ↔ η.hom.app d₀ = (e ≪≫ e'.symm).hom :=
    (Iso.eq_comp_inv e').symm
  simp only [h]
  exact Cyclic.existsUnique_iso C d₀ _

end Cyclic

/-! ### Free lines with a weight -/

/-- The free line of weight `wt` over `R`; for `Λ = ℤⁿ` these are the characters of a torus of
rank `n`. -/
@[ext] structure WeightLine (R : Type u₁) (Λ : Type u₂) where
  /-- The weight. -/
  wt : Λ

namespace WeightLine

variable {R : Type u₁} [CommRing R] {Λ : Type u₂} {Λ' : Type u₃}

/-- A morphism of weighted lines is a scalar, which is zero if the weights differ. -/
@[ext] structure Hom (m n : WeightLine R Λ) where
  /-- The scalar. -/
  val : R
  /-- Weights are preserved. -/
  prop : m.wt ≠ n.wt → val = 0

@[simps] instance : Category (WeightLine R Λ) where
  Hom := Hom
  id m := ⟨1, fun h => absurd rfl h⟩
  comp {m n k} f g := ⟨f.val * g.val, fun h => by
    by_cases h1 : m.wt = n.wt
    · rw [g.prop (h1 ▸ h), mul_zero]
    · rw [f.prop h1, zero_mul]⟩
  id_comp f := Hom.ext (one_mul _)
  comp_id f := Hom.ext (mul_one _)
  assoc f g h := Hom.ext (mul_assoc _ _ _)

@[ext] theorem hom_ext {m n : WeightLine R Λ} {f g : m ⟶ n} (h : f.val = g.val) : f = g :=
  Hom.ext h

/-- Lines of equal weight are isomorphic. -/
@[simps] def isoOfEq {m n : WeightLine R Λ} (h : m.wt = n.wt) : m ≅ n where
  hom := ⟨1, fun h' => absurd h h'⟩
  inv := ⟨1, fun h' => absurd h.symm h'⟩
  hom_inv_id := hom_ext (one_mul _)
  inv_hom_id := hom_ext (one_mul _)

/-- Isomorphic lines have equal weight, over a nontrivial ring. -/
theorem wt_eq_of_iso [Nontrivial R] {m n : WeightLine R Λ} (e : m ≅ n) : m.wt = n.wt := by
  by_contra h
  have h1 : e.hom.val * e.inv.val = 1 := congrArg Hom.val e.hom_inv_id
  rw [e.hom.prop h, zero_mul] at h1
  exact zero_ne_one h1

variable [AddCommGroup Λ] [AddCommGroup Λ']

@[simps] instance : MonoidalCategoryStruct (WeightLine R Λ) where
  tensorObj m n := ⟨m.wt + n.wt⟩
  whiskerLeft m _ _ f := ⟨f.val, fun h => f.prop fun h' => h (congrArg (m.wt + ·) h')⟩
  whiskerRight f n := ⟨f.val, fun h => f.prop fun h' => h (congrArg (· + n.wt) h')⟩
  tensorHom {m₁ n₁ m₂ n₂} f g := ⟨f.val * g.val, fun h => by
    by_cases h1 : m₁.wt = n₁.wt
    · rw [g.prop fun h2 => h (congrArg₂ (· + ·) h1 h2), mul_zero]
    · rw [f.prop h1, zero_mul]⟩
  tensorUnit := ⟨0⟩
  associator m n k := isoOfEq (add_assoc _ _ _)
  leftUnitor m := isoOfEq (zero_add _)
  rightUnitor m := isoOfEq (add_zero _)

instance : MonoidalCategory (WeightLine R Λ) where
  tensorHom_def _ _ := hom_ext rfl
  id_tensorHom_id _ _ := hom_ext (one_mul _)
  tensorHom_comp_tensorHom _ _ _ _ := hom_ext (mul_mul_mul_comm _ _ _ _)
  whiskerLeft_id _ _ := hom_ext rfl
  id_whiskerRight _ _ := hom_ext rfl
  associator_naturality _ _ _ := hom_ext (by simp [mul_assoc])
  leftUnitor_naturality _ := hom_ext (by simp)
  rightUnitor_naturality _ := hom_ext (by simp)
  pentagon _ _ _ _ := hom_ext (by simp)
  triangle _ _ := hom_ext (by simp)

/-- Change of weights along `f`. For `f = 0` this is the fibre functor, which forgets the
weight. -/
@[simps] def mapWt (f : Λ →+ Λ') : WeightLine R Λ ⥤ WeightLine R Λ' where
  obj m := ⟨f m.wt⟩
  map φ := ⟨φ.val, fun h => φ.prop fun h' => h (congrArg f h')⟩

instance (f : Λ →+ Λ') : (mapWt (R := R) f).Monoidal :=
  Functor.CoreMonoidal.toMonoidal
    { εIso := isoOfEq (map_zero f).symm
      μIso := fun m n => isoOfEq (map_add f m.wt n.wt).symm
      μIso_hom_natural_left := fun _ _ => hom_ext (by simp)
      μIso_hom_natural_right := fun _ _ => hom_ext (by simp)
      associativity := fun _ _ _ => hom_ext (by simp)
      left_unitality := fun _ => hom_ext (by simp)
      right_unitality := fun _ => hom_ext (by simp) }

instance (f : Λ →+ Λ') : (mapWt (R := R) f).Faithful where
  map_injective {m n} a b h := by
    have h' : ((mapWt f).map a).val = ((mapWt f).map b).val := congrArg Hom.val h
    exact hom_ext h'

/-- Tensoring with the line of weight `l`. -/
@[simps] def twist (l : Λ) : WeightLine R Λ ≌ WeightLine R Λ where
  functor := { obj := fun m => ⟨m.wt + l⟩
               map := fun f => ⟨f.val, fun h => f.prop fun h' => h (congrArg (· + l) h')⟩ }
  inverse := { obj := fun m => ⟨m.wt - l⟩
               map := fun f => ⟨f.val, fun h => f.prop fun h' => h (congrArg (· - l) h')⟩ }
  unitIso := NatIso.ofComponents (fun m => isoOfEq (add_sub_cancel_right _ _).symm)
    fun _ => hom_ext (by simp)
  counitIso := NatIso.ofComponents (fun m => isoOfEq (sub_add_cancel _ _))
    fun _ => hom_ext (by simp)
  functor_unitIso_comp _ := hom_ext (by simp)

instance (l : Λ) : (twist (R := R) l).functor.LeftLinear (WeightLine R Λ) where
  μₗ c d := (isoOfEq (add_assoc c.wt d.wt l).symm).hom
  δₗ c d := (isoOfEq (add_assoc c.wt d.wt l).symm).inv
  μₗ_naturality_left _ _ := hom_ext (by simp [actionHomLeft])
  μₗ_naturality_right _ _ _ _ := hom_ext (by simp [actionHomRight])
  μₗ_associativity _ _ _ := hom_ext (by simp [actionHomRight, actionAssocIso])
  μₗ_unitality _ := hom_ext (by simp [actionUnitIso])
  δₗ_naturality_left _ _ := hom_ext (by simp [actionHomLeft])
  δₗ_naturality_right _ _ _ _ := hom_ext (by simp [actionHomRight])
  δₗ_associativity _ _ _ := hom_ext (by simp [actionHomRight, actionAssocIso])
  δₗ_unitality_inv _ := hom_ext (by simp [actionUnitIso])
  μₗ_comp_δₗ _ _ := Iso.hom_inv_id _
  δₗ_comp_μₗ _ _ := Iso.inv_hom_id _

/-- **Linearity and the fibre functor do not determine an equivalence.** For `l ≠ 0` the twist by
`l` is a linear self-equivalence of the category of weighted lines. Composed with the fibre
functor it is isomorphic to the fibre functor. But it is not isomorphic to the identity. -/
-- Ref: [leitner2026]
theorem exists_linear_fibre_compatible_not_iso [Nontrivial R] {l : Λ} (hl : l ≠ 0) :
    ∃ T : WeightLine R Λ ≌ WeightLine R Λ,
      Nonempty (T.functor.LeftLinear (WeightLine R Λ)) ∧
      Nonempty (T.functor ⋙ mapWt (0 : Λ →+ PUnit.{1}) ≅ mapWt (R := R) (0 : Λ →+ PUnit.{1})) ∧
      IsEmpty (T.functor ≅ 𝟭 (WeightLine R Λ)) := by
  refine ⟨twist l, ⟨inferInstance⟩,
    ⟨NatIso.ofComponents (fun m => isoOfEq rfl) fun _ => hom_ext (by simp)⟩, ⟨fun e => hl ?_⟩⟩
  have h := wt_eq_of_iso (e.app ⟨0⟩)
  simpa using h

end WeightLine

end MathlibExt.ModuleCategoryRigidity
