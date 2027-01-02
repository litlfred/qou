import MathlibExt.LinearTensorUnit
import MathlibExt.LinearTensorFibre
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.TensorProduct.Tower

set_option autoImplicit false

/-!
# Pairs whose first member is the unit object

Additions to the fibre functor of `LinTensor R C D` (`MathlibExt.LinearTensorFibre`).

* `finite_snd`, `projective_snd`: if `R` is a direct summand of the module of `Z`, and the module of `(Z, X)` is finite or
  projective, so is that of `X`.
* `formOf_inr_nondeg`: a bilinear form without kernel on the module of `A` stays without kernel on that of `(𝟙, A)`.
* `formOf_inr_injective`: the same, for the maps to the dual modules.
* `prodBraided`, `prodBalanced`: the braiding and the twist of the category `C × D`.
* `pairF`: the strictly monoidal functor `C × D ⥤ LinTensor R C D`.
-/

open CategoryTheory MonoidalCategory TensorProduct

namespace MathlibExt

universe w v₁ v₂ u₁ u₂

namespace LinTensor

variable {R : Type w} [CommRing R] {C : Type u₁} [Category.{v₁} C] [Preadditive C] [Linear R C] {D : Type u₂} [Category.{v₂} D]
  [Preadditive D] [Linear R D] (F : C ⥤ ModuleCat.{w} R) (G : D ⥤ ModuleCat.{w} R) [F.Additive] [F.Linear R] [G.Additive]
  [G.Linear R]

section Retract


variable {F} {Z : C} (i : 𝟙_ (ModuleCat.{w} R) ⟶ F.obj Z) (r : F.obj Z ⟶ 𝟙_ (ModuleCat.{w} R)) (h : i ≫ r = 𝟙 _) (X : D)

omit [Preadditive C] [Linear R C] [Preadditive D] [Linear R D] [F.Additive] [F.Linear R] [G.Additive] [G.Linear R] in
include h in
/-- The module of `X` is a direct summand of the tensor product. -/
theorem retract_snd : ((λ_ (G.obj X)).inv ≫ i ▷ G.obj X) ≫ (r ▷ G.obj X ≫ (λ_ (G.obj X)).hom) = 𝟙 (G.obj X) := by
  rw [Category.assoc, ← comp_whiskerRight_assoc, h, id_whiskerRight, Category.id_comp, Iso.inv_hom_id]

include h in
/-- If `R` is a direct summand of the module of `Z` and the module of `(Z, X)` is finite, so is that of `X`. -/
theorem finite_snd (hf : Module.Finite R ((fibre F G).obj ⟨Z, X⟩)) : Module.Finite R (G.obj X) :=
  letI : Module.Finite R ((F.obj Z : Type w) ⊗[R] (G.obj X : Type w)) := hf
  Module.Finite.of_surjective (r ▷ G.obj X ≫ (λ_ (G.obj X)).hom).hom fun x =>
    ⟨((λ_ (G.obj X)).inv ≫ i ▷ G.obj X).hom x, congrArg (fun f => f.hom x) (retract_snd G i r h X)⟩

include h in
theorem projective_snd (hf : Module.Projective R ((fibre F G).obj ⟨Z, X⟩)) : Module.Projective R (G.obj X) :=
  letI : Module.Projective R ((F.obj Z : Type w) ⊗[R] (G.obj X : Type w)) := hf
  Module.Projective.of_split ((λ_ (G.obj X)).inv ≫ i ▷ G.obj X).hom
    (r ▷ G.obj X ≫ (λ_ (G.obj X)).hom).hom (congrArg (fun f => f.hom) (retract_snd G i r h X))

end Retract

variable (R) in
/-- Every module that `F` takes has `R` as a direct summand. -/
def UnitSummand (F : C ⥤ ModuleCat.{w} R) : Prop :=
  ∀ Z, ∃ (i : 𝟙_ (ModuleCat.{w} R) ⟶ F.obj Z) (r : F.obj Z ⟶ 𝟙_ (ModuleCat.{w} R)), i ≫ r = 𝟙 _

section Pairing

variable [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [MonoidalCategory D] [MonoidalPreadditive D]
  [MonoidalLinear R D] [F.Monoidal] [G.Monoidal]

/-- The bilinear form on the module of `A` given by a morphism `A ⊗ A ⟶ 𝟙`. -/
noncomputable def formOf {E : Type*} [Category E] [MonoidalCategory E] (H : E ⥤ ModuleCat.{w} R) [H.Monoidal] {A : E}
    (p : A ⊗ A ⟶ 𝟙_ E) : H.obj A ⊗ H.obj A ⟶ 𝟙_ (ModuleCat.{w} R) :=
  Functor.LaxMonoidal.μ H A A ≫ H.map p ≫ (Functor.Monoidal.εIso H).inv

theorem formOf_inr {A : D} (p : A ⊗ A ⟶ 𝟙_ D) (a b : G.obj A) :
    (formOf (fibre F G) (A := inr R C A) (pure (X := inr R C A ⊗ inr R C A) (Y := 𝟙_ (LinTensor R C D)) (λ_ (𝟙_ C)).hom p)).hom
      (((Functor.LaxMonoidal.ε F).hom (1 : R) ⊗ₜ[R] a) ⊗ₜ[R] ((Functor.LaxMonoidal.ε F).hom (1 : R) ⊗ₜ[R] b)) =
    (formOf G p).hom (a ⊗ₜ[R] b) := by
  let t : F.obj (𝟙_ C) := (Functor.LaxMonoidal.ε F).hom (1 : R)
  have h1 : (F.map (λ_ (𝟙_ C)).hom).hom ((Functor.LaxMonoidal.μ F (𝟙_ C) (𝟙_ C)).hom (t ⊗ₜ[R] t)) = t :=
    (congrArg (fun f => f.hom ((1 : R) ⊗ₜ[R] t)) (Functor.LaxMonoidal.left_unitality F (𝟙_ C))).symm.trans (one_smul R t)
  have h2 : (Functor.OplaxMonoidal.η F).hom t = (1 : R) := congrArg (fun f => f.hom (1 : R)) (Functor.Monoidal.ε_η F)
  let y := (G.map p).hom ((Functor.LaxMonoidal.μ G A A).hom (a ⊗ₜ[R] b))
  change (Functor.OplaxMonoidal.η F).hom ((F.map (λ_ (𝟙_ C)).hom).hom ((Functor.LaxMonoidal.μ F (𝟙_ C) (𝟙_ C)).hom (t ⊗ₜ[R] t))) •
    (Functor.OplaxMonoidal.η G).hom y = (Functor.OplaxMonoidal.η G).hom y
  rw [h1, h2]
  exact one_smul R _

/-- A form without kernel on `A` stays without kernel on `(𝟙, A)`. -/
theorem formOf_inr_nondeg {A : D} (p : A ⊗ A ⟶ 𝟙_ D)
    (hp : ∀ a, (∀ b, (formOf G p).hom (a ⊗ₜ[R] b) = (0 : R)) → a = 0) (x : (fibre F G).obj (inr R C A))
    (hx : ∀ y, (formOf (fibre F G) (A := inr R C A)
      (pure (X := inr R C A ⊗ inr R C A) (Y := 𝟙_ (LinTensor R C D)) (λ_ (𝟙_ C)).hom p)).hom (x ⊗ₜ[R] y) = (0 : R)) :
    x = 0 := by
  let e : G.obj A ≅ (fibre F G).obj (inr R C A) := (λ_ (G.obj A)).symm ≪≫ whiskerRightIso (Functor.Monoidal.εIso F) (G.obj A)
  have he : ∀ a, e.hom.hom a = (Functor.LaxMonoidal.ε F).hom (1 : R) ⊗ₜ[R] a := fun a => rfl
  have h3 : e.hom.hom (e.inv.hom x) = x := congrArg (fun f => f.hom x) e.inv_hom_id
  have h4 : e.inv.hom x = 0 := hp _ fun b => by
    rw [← formOf_inr F G p, ← he, ← he, h3]
    exact hx _
  rw [← h3, h4, map_zero]

/-- The same for the maps `A → Hom(A, R)` given by the two forms. -/
theorem formOf_inr_injective {A : D} (p : A ⊗ A ⟶ 𝟙_ D) {p' : (inr R C A ⊗ inr R C A : LinTensor R C D) ⟶ 𝟙_ (LinTensor R C D)}
    (hp' : p' = pure (X := inr R C A ⊗ inr R C A) (Y := 𝟙_ (LinTensor R C D)) (λ_ (𝟙_ C)).hom p)
    (Φ : G.obj A →ₗ[R] (G.obj A →ₗ[R] (𝟙_ (ModuleCat.{w} R)))) (hΦ : ∀ a b, Φ a b = (formOf G p).hom (a ⊗ₜ[R] b))
    (h : Function.Injective Φ)
    (Ψ : (fibre F G).obj (inr R C A) →ₗ[R] ((fibre F G).obj (inr R C A) →ₗ[R] (𝟙_ (ModuleCat.{w} R))))
    (hΨ : ∀ x y, Ψ x y = (formOf (fibre F G) p').hom (x ⊗ₜ[R] y)) : Function.Injective Ψ := by
  subst hp'
  refine (injective_iff_map_eq_zero Ψ).2 fun x hx => formOf_inr_nondeg F G p (fun a ha => ?_) x fun y => ?_
  · exact (injective_iff_map_eq_zero Φ).1 h a (LinearMap.ext fun b => (hΦ a b).trans (ha b))
  · exact (hΨ x y).symm.trans (LinearMap.congr_fun hx y)

/-- A basis of the module of an object is carried to every isomorphic object. -/
noncomputable def basisOfIso {E : Type*} [Category E] (H : E ⥤ ModuleCat.{w} R) {X Y : E} (e : X ≅ Y) {ι : Type*}
    (b : Module.Basis ι R (H.obj X)) : Module.Basis ι R (H.obj Y) := b.map (H.mapIso e).toLinearEquiv

end Pairing

end LinTensor

/-! ### The category of pairs, with its braiding and twist -/

section Product

variable (C : Type u₁) [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C] (D : Type u₂) [Category.{v₂} D]
  [MonoidalCategory D] [BraidedCategory D]

/-- The braiding of pairs. -/
instance prodBraided : BraidedCategory (C × D) where
  braiding X Y := Iso.prod (β_ X.1 Y.1) (β_ X.2 Y.2)
  braiding_naturality_right _ _ _ f :=
    Prod.ext (BraidedCategory.braiding_naturality_right _ f.1) (BraidedCategory.braiding_naturality_right _ f.2)
  braiding_naturality_left f _ :=
    Prod.ext (BraidedCategory.braiding_naturality_left f.1 _) (BraidedCategory.braiding_naturality_left f.2 _)
  hexagon_forward _ _ _ := Prod.ext (BraidedCategory.hexagon_forward _ _ _) (BraidedCategory.hexagon_forward _ _ _)
  hexagon_reverse _ _ _ := Prod.ext (BraidedCategory.hexagon_reverse _ _ _) (BraidedCategory.hexagon_reverse _ _ _)

/-- The twist of pairs. -/
instance prodBalanced [BalancedCategory C] [BalancedCategory D] : BalancedCategory (C × D) where
  twist X := (BalancedCategory.twist X.1, BalancedCategory.twist X.2)
  twist_isIso X := (Iso.prod (BalancedCategory.twistIso X.1) (BalancedCategory.twistIso X.2)).isIso_hom
  twist_unit := Prod.ext BalancedCategory.twist_unit BalancedCategory.twist_unit
  twist_naturality f := Prod.ext (BalancedCategory.twist_naturality f.1) (BalancedCategory.twist_naturality f.2)
  twist_tensor _ _ := Prod.ext (BalancedCategory.twist_tensor _ _) (BalancedCategory.twist_tensor _ _)

end Product

namespace LinTensor

variable (R : Type w) [CommRing R] (C : Type u₁) [Category.{v₁} C] [Preadditive C] [Linear R C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear R C] (D : Type u₂) [Category.{v₂} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
  [MonoidalPreadditive D] [MonoidalLinear R D]

/-- The functor from the pairs to the tensor product of the two categories. -/
noncomputable def pairF : C × D ⥤ LinTensor R C D where
  obj X := ⟨X.1, X.2⟩
  map {X Y} f := pure (X := (⟨X.1, X.2⟩ : LinTensor R C D)) (Y := ⟨Y.1, Y.2⟩) f.1 f.2
  map_id _ := rfl
  map_comp {X Y Z} f g := (pure_comp (X := (⟨X.1, X.2⟩ : LinTensor R C D)) (Y := ⟨Y.1, Y.2⟩) (Z := ⟨Z.1, Z.2⟩)
    f.1 f.2 g.1 g.2).symm

/-- `pairF` is strictly monoidal. -/
noncomputable def pairCore : (pairF R C D).CoreMonoidal where
  εIso := Iso.refl (𝟙_ (LinTensor R C D))
  μIso X Y := Iso.refl ((⟨X.1, X.2⟩ : LinTensor R C D) ⊗ ⟨Y.1, Y.2⟩)
  μIso_hom_natural_left {X Y} f Z := by
    refine (Category.comp_id ((pairF R C D).map f ▷ (pairF R C D).obj Z)).trans
      (Eq.trans ?_ (Category.id_comp ((pairF R C D).map (f ▷ Z))).symm)
    exact pure_whiskerRight ..
  μIso_hom_natural_right {X Y} Z f := by
    refine (Category.comp_id ((pairF R C D).obj Z ◁ (pairF R C D).map f)).trans
      (Eq.trans ?_ (Category.id_comp ((pairF R C D).map (Z ◁ f))).symm)
    exact whiskerLeft_pure ..
  associativity X Y Z := by
    change 𝟙 ((⟨X.1, X.2⟩ : LinTensor R C D) ⊗ ⟨Y.1, Y.2⟩) ▷ (⟨Z.1, Z.2⟩ : LinTensor R C D) ≫ 𝟙 _ ≫ (α_ _ _ _).hom =
      (α_ _ _ _).hom ≫ (⟨X.1, X.2⟩ : LinTensor R C D) ◁ 𝟙 ((⟨Y.1, Y.2⟩ : LinTensor R C D) ⊗ ⟨Z.1, Z.2⟩) ≫ 𝟙 _
    rw [id_whiskerRight, whiskerLeft_id, Category.id_comp, Category.id_comp, Category.comp_id, Category.comp_id]
  left_unitality X := by
    change (λ_ (⟨X.1, X.2⟩ : LinTensor R C D)).hom = 𝟙 (𝟙_ (LinTensor R C D)) ▷ _ ≫ 𝟙 _ ≫ (λ_ _).hom
    rw [id_whiskerRight, Category.id_comp, Category.id_comp]
  right_unitality X := by
    change (ρ_ (⟨X.1, X.2⟩ : LinTensor R C D)).hom = _ ◁ 𝟙 (𝟙_ (LinTensor R C D)) ≫ 𝟙 _ ≫ (ρ_ _).hom
    rw [whiskerLeft_id, Category.id_comp, Category.id_comp]

noncomputable instance : (pairF R C D).Monoidal := (pairCore R C D).toMonoidal

end LinTensor

end MathlibExt
