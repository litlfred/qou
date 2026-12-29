/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Frederick Leitner
-/
import MathlibExt.CategoryTheory.ModuleCategoryRigidity
import Mathlib.CategoryTheory.Yoneda

/-!
# Normalising objects of a module category

Let a monoidal category `C` act on `D`. An object `d₀ : D` is *normalising* if some linear
equivalence `D ≌ C` sends it to the unit.

* `normalising_iff`: `d₀` is normalising exactly when `c ↦ c ⊙ₗ d₀` is an equivalence. This does
  not mention an equivalence `D ≌ C`.
* `Normalising.act`, `Normalising.exists_act`, `Normalising.act_unique`: the normalising objects
  are the objects `c ⊙ₗ d₀` with `c` invertible, and `c` is unique up to isomorphism.
* `Normalising.exists_autoequivalence`: linear self-equivalences of `D` are transitive on the
  normalising objects. So if `C` has an invertible object that is not isomorphic to the unit, no
  normalising object is preserved by all linear self-equivalences: the action alone does not single
  one out.
* `normalised_iff_corepresents`: `L d₀` is the unit exactly when `d₀` corepresents the functor
  `d ↦ (𝟙_ C ⟶ L d)`. In geometric Langlands this functor is the first Whittaker coefficient
  [gaitsgory-raskin2024-glc1]. It is the extra datum that fixes the normalising object.
-/

set_option autoImplicit false

namespace MathlibExt.ModuleCategoryRigidity

open CategoryTheory MonoidalCategory MonoidalLeftAction Functor.LaxLeftLinear
  Functor.OplaxLeftLinear Functor.LeftLinear Opposite

universe v₁ v₂ v₃ v₄ u₁ u₂ u₃ u₄

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalLeftAction C D]
variable {E : Type u₃} [Category.{v₃} E] [MonoidalLeftAction C E]
variable {E' : Type u₄} [Category.{v₄} E'] [MonoidalLeftAction C E']

/-! ### Linear structures -/

/-- A lax linear functor whose lineator is invertible is linear. -/
abbrev linearOfLax (F : D ⥤ E) [F.LaxLeftLinear C]
    (δ : ∀ (c : C) (d : D), F.obj (c ⊙ₗ d) ⟶ c ⊙ₗ F.obj d)
    (h₁ : ∀ c d, μₗ F c d ≫ δ c d = 𝟙 _) (h₂ : ∀ c d, δ c d ≫ μₗ F c d = 𝟙 _) :
    F.LeftLinear C :=
  haveI (c : C) (d : D) : IsIso (μₗ F c d) := ⟨δ c d, h₁ c d, h₂ c d⟩
  have h₂' (c : C) (d : D) {x : E} (f : F.obj (c ⊙ₗ d) ⟶ x) : δ c d ≫ μₗ F c d ≫ f = f := by
    rw [← Category.assoc, h₂, Category.id_comp]
  have h₁' (c : C) (d : D) {x : E} (f : c ⊙ₗ F.obj d ⟶ x) : μₗ F c d ≫ δ c d ≫ f = f := by
    rw [← Category.assoc, h₁, Category.id_comp]
  { δₗ := δ
    δₗ_naturality_left := fun f d => by
      rw [← cancel_mono (μₗ F _ d), Category.assoc, Category.assoc, h₂, μₗ_naturality_left, h₂',
        Category.comp_id]
    δₗ_naturality_right := fun c _ d' f => by
      rw [← cancel_mono (μₗ F c d'), Category.assoc, Category.assoc, h₂, μₗ_naturality_right,
        h₂', Category.comp_id]
    δₗ_associativity := fun c c' d => by
      have h : c ⊴ₗ δ c' d ≫ c ⊴ₗ μₗ F c' d = 𝟙 _ := by
        rw [← actionHomRight_comp, h₂, actionHomRight_id]
      rw [← cancel_mono (c ⊴ₗ μₗ F c' d ≫ μₗ F c (c' ⊙ₗ d)), Category.assoc, ← μₗ_associativity,
        h₂', Category.assoc, Category.assoc, reassoc_of% h, h₂, Category.comp_id]
    δₗ_unitality_inv := fun d => by
      rw [← μₗ_unitality_inv, Category.assoc, h₁, Category.comp_id]
    μₗ_comp_δₗ := h₁
    δₗ_comp_μₗ := h₂ }

/-- The orbit functor is lax linear. -/
instance orbitLax (d₀ : D) : (orbit C d₀).LaxLeftLinear C where
  μₗ c c' := (αₗ c c' d₀).inv
  μₗ_naturality_left f c := by
    change f ⊵ₗ (c ⊙ₗ d₀) ≫ (αₗ _ c d₀).inv = (αₗ _ c d₀).inv ≫ (f ▷ c) ⊵ₗ d₀
    simp
  μₗ_naturality_right c _ _ f := by
    change c ⊴ₗ f ⊵ₗ d₀ ≫ (αₗ c _ d₀).inv = (αₗ c _ d₀).inv ≫ (c ◁ f) ⊵ₗ d₀
    simp
  μₗ_associativity c c' c'' := by
    change (αₗ (c ⊗ c') c'' d₀).inv ≫ (α_ c c' c'').hom ⊵ₗ d₀ =
      (αₗ c c' (c'' ⊙ₗ d₀)).hom ≫ c ⊴ₗ (αₗ c' c'' d₀).inv ≫ (αₗ c (c' ⊗ c'') d₀).inv
    rw [Iso.inv_comp_eq, ← cancel_mono (αₗ c (c' ⊗ c'') d₀).hom, Category.assoc,
      ← cancel_mono (c ⊴ₗ (αₗ c' c'' d₀).hom)]
    simp [associator_actionHom]
  μₗ_unitality c := by
    change (λₗ (c ⊙ₗ d₀)).hom = (αₗ (𝟙_ C) c d₀).inv ≫ (λ_ c).hom ⊵ₗ d₀
    simp

/-- The orbit functor is linear. -/
instance orbitLinear (d₀ : D) : (orbit C d₀).LeftLinear C :=
  linearOfLax _ (fun c c' => (αₗ c c' d₀).hom) (fun _ _ => Iso.inv_hom_id _)
    fun _ _ => Iso.hom_inv_id _

/-- A composite of linear functors is lax linear. -/
instance compLax (F : D ⥤ E) (G : E ⥤ E') [F.LeftLinear C] [G.LeftLinear C] :
    (F ⋙ G).LaxLeftLinear C where
  μₗ c d := μₗ G c (F.obj d) ≫ G.map (μₗ F c d)
  μₗ_naturality_left f d := by simp [← Functor.map_comp]
  μₗ_naturality_right c _ _ f := by simp [← Functor.map_comp]
  μₗ_associativity c c' d := by
    simp only [Functor.comp_map, Functor.comp_obj, Category.assoc, ← Functor.map_comp,
      μₗ_associativity, actionHomRight_comp, μₗ_naturality_right_assoc]
    simp only [Functor.map_comp, μₗ_associativity_assoc]
  μₗ_unitality d := by simp [← Functor.map_comp]

/-- A composite of linear functors is linear. -/
instance compLinear (F : D ⥤ E) (G : E ⥤ E') [F.LeftLinear C] [G.LeftLinear C] :
    (F ⋙ G).LeftLinear C :=
  linearOfLax _ (fun c d => G.map (δₗ F c d) ≫ δₗ G c (F.obj d))
    (fun c d => by
      change (μₗ G c (F.obj d) ≫ G.map (μₗ F c d)) ≫ G.map (δₗ F c d) ≫ δₗ G c (F.obj d) = 𝟙 _
      rw [Category.assoc, ← Functor.map_comp_assoc, μₗ_comp_δₗ, Functor.map_id, Category.id_comp,
        μₗ_comp_δₗ])
    fun c d => by
      change (G.map (δₗ F c d) ≫ δₗ G c (F.obj d)) ≫ μₗ G c (F.obj d) ≫ G.map (μₗ F c d) = 𝟙 _
      rw [Category.assoc, δₗ_comp_μₗ_assoc, ← Functor.map_comp, δₗ_comp_μₗ, Functor.map_id]

section Inverse

variable (e : D ≌ E) [e.functor.LeftLinear C]

/-- The lineator of the inverse of a linear equivalence. -/
def invμ (c : C) (d : E) : c ⊙ₗ e.inverse.obj d ⟶ e.inverse.obj (c ⊙ₗ d) :=
  e.unit.app _ ≫ e.inverse.map (δₗ e.functor c (e.inverse.obj d) ≫ c ⊴ₗ e.counit.app d)

/-- The inverse of `invμ`. -/
def invδ (c : C) (d : E) : e.inverse.obj (c ⊙ₗ d) ⟶ c ⊙ₗ e.inverse.obj d :=
  e.inverse.map (c ⊴ₗ e.counitInv.app d ≫ μₗ e.functor c (e.inverse.obj d)) ≫ e.unitInv.app _

@[reassoc] theorem map_invμ (c : C) (d : E) :
    e.functor.map (invμ e c d) ≫ e.counit.app (c ⊙ₗ d) =
      δₗ e.functor c (e.inverse.obj d) ≫ c ⊴ₗ e.counit.app d := by
  simp [invμ]

theorem invμ_invδ (c : C) (d : E) : invμ e c d ≫ invδ e c d = 𝟙 _ := by
  have h : c ⊴ₗ e.counit.app d ≫ c ⊴ₗ e.counitInv.app d = 𝟙 _ := by
    rw [← actionHomRight_comp]; simp
  simp only [invμ, invδ, Category.assoc, ← Functor.map_comp_assoc]
  rw [reassoc_of% h, δₗ_comp_μₗ]
  simp

theorem invδ_invμ (c : C) (d : E) : invδ e c d ≫ invμ e c d = 𝟙 _ := by
  have h : c ⊴ₗ e.counitInv.app d ≫ c ⊴ₗ e.counit.app d = 𝟙 _ := by
    rw [← actionHomRight_comp]; simp
  have h' : e.unitInv.app (c ⊙ₗ e.inverse.obj d) ≫ e.unit.app _ = 𝟙 _ := by simp
  simp only [invμ, invδ, Category.assoc]
  rw [reassoc_of% h', ← Functor.map_comp, Category.assoc, μₗ_comp_δₗ_assoc, h]
  exact e.inverse.map_id _

/-- A morphism into a value of the inverse is determined by its image under `e`. -/
theorem inv_ext {d : D} {x : E} {f g : d ⟶ e.inverse.obj x}
    (h : e.functor.map f ≫ e.counit.app x = e.functor.map g ≫ e.counit.app x) : f = g :=
  e.functor.map_injective ((cancel_mono _).1 h)

/-- The inverse of a linear equivalence is lax linear. -/
instance invLax : e.inverse.LaxLeftLinear C where
  μₗ := invμ e
  μₗ_naturality_left f d := inv_ext e (by
    have h := e.counit.naturality (f ⊵ₗ d)
    simp only [Functor.comp_map, Functor.id_map] at h
    simp only [Functor.map_comp, Category.assoc, map_invμ, h, map_invμ_assoc,
      δₗ_naturality_left_assoc, action_exchange])
  μₗ_naturality_right c _ _ f := inv_ext e (by
    have h := e.counit.naturality (c ⊴ₗ f)
    have h' := e.counit.naturality f
    simp only [Functor.comp_map, Functor.id_map] at h h'
    simp only [Functor.map_comp, Category.assoc, map_invμ, h, map_invμ_assoc,
      δₗ_naturality_right_assoc, ← actionHomRight_comp, h'])
  μₗ_associativity c c' d := inv_ext e (by
    have h := e.counit.naturality (αₗ c c' d).hom
    simp only [Functor.comp_map, Functor.id_map] at h
    simp only [Functor.map_comp, Category.assoc, map_invμ, h, map_invμ_assoc,
      δₗ_naturality_right_assoc, ← actionHomRight_comp]
    simp)
  μₗ_unitality d := inv_ext e (by
    have h := e.counit.naturality (λₗ[C] d).hom
    simp only [Functor.comp_map, Functor.id_map] at h
    simp only [Functor.map_comp, Category.assoc, h, map_invμ_assoc]
    simp)

/-- The inverse of a linear equivalence is linear. -/
instance invLinear : e.inverse.LeftLinear C :=
  linearOfLax _ (invδ e) (invμ_invδ e) (invδ_invμ e)

end Inverse

/-! ### Normalising objects -/

variable (C) in
/-- `d₀` is normalising if some linear equivalence `D ≌ C` sends it to the unit. -/
def Normalising (d₀ : D) : Prop :=
  ∃ (L : D ≌ C) (_ : L.functor.LeftLinear C), Nonempty (L.functor.obj d₀ ≅ 𝟙_ C)

/-- An object of a monoidal category is invertible if it has a two-sided tensor inverse. -/
def Invertible (c : C) : Prop :=
  ∃ c' : C, Nonempty (c ⊗ c' ≅ 𝟙_ C) ∧ Nonempty (c' ⊗ c ≅ 𝟙_ C)

/-- **Normalising objects, without an equivalence to `C`.** The object `d₀` is normalising exactly
when acting on it is an equivalence. -/
theorem normalising_iff (d₀ : D) : Normalising C d₀ ↔ (orbit C d₀).IsEquivalence := by
  refine ⟨fun ⟨L, _, ⟨e⟩⟩ => orbit_isEquivalence L e, fun _ => ?_⟩
  let o := (orbit C d₀).asEquivalence
  haveI : o.functor.LeftLinear C := orbitLinear d₀
  exact ⟨o.symm, invLinear o,
    ⟨o.inverse.mapIso (λₗ[C] d₀).symm ≪≫ (o.unitIso.app (𝟙_ C)).symm⟩⟩

variable (C) in
/-- The action on a fixed `c` as an isomorphism of objects of `D`. -/
def actIso (c : C) {d d' : D} (e : d ≅ d') : c ⊙ₗ d ≅ c ⊙ₗ d' :=
  ⟨c ⊴ₗ e.hom, c ⊴ₗ e.inv, by simp [← actionHomRight_comp], by simp [← actionHomRight_comp]⟩

/-- Isomorphic objects of `C` act in the same way. -/
def actIsoLeft {c c' : C} (e : c ≅ c') (d : D) : c ⊙ₗ d ≅ c' ⊙ₗ d :=
  ⟨e.hom ⊵ₗ d, e.inv ⊵ₗ d, by simp [← comp_actionHomLeft], by simp [← comp_actionHomLeft]⟩

/-- Acting by an invertible object is an equivalence. -/
theorem Invertible.isEquivalence {c : C} (hc : Invertible c) :
    (orbit C c).IsEquivalence := by
  obtain ⟨c', ⟨e⟩, ⟨e'⟩⟩ := hc
  exact ((normalising_iff (C := C) (D := C) c).1 <| by
    refine ⟨CategoryTheory.Equivalence.mk (orbit C c) (orbit C c')
      (NatIso.ofComponents (fun x => (ρ_ x).symm ≪≫ whiskerLeftIso x e.symm ≪≫ (α_ x c c').symm)
        ?_)
      (NatIso.ofComponents (fun x => α_ x c' c ≪≫ whiskerLeftIso x e' ≪≫ ρ_ x) ?_) |>.symm,
      orbitLinear c', ⟨e⟩⟩
    · intro x y f
      change f ≫ (ρ_ y).inv ≫ y ◁ e.inv ≫ (α_ y c c').inv =
        ((ρ_ x).inv ≫ x ◁ e.inv ≫ (α_ x c c').inv) ≫ (f ▷ c) ▷ c'
      rw [rightUnitor_inv_naturality_assoc, ← whisker_exchange_assoc, associator_inv_naturality_left,
        Category.assoc, Category.assoc]
    · intro x y f
      change (f ▷ c') ▷ c ≫ (α_ y c' c).hom ≫ y ◁ e'.hom ≫ (ρ_ y).hom =
        ((α_ x c' c).hom ≫ x ◁ e'.hom ≫ (ρ_ x).hom) ≫ f
      rw [associator_naturality_left_assoc, ← whisker_exchange_assoc, rightUnitor_naturality,
        Category.assoc, Category.assoc])

namespace Normalising

variable {d₀ d₁ : D}

/-- If `d₀` is normalising and `c` is invertible, then `c ⊙ₗ d₀` is normalising. -/
theorem act (h : Normalising C d₀) {c : C} (hc : Invertible c) : Normalising C (c ⊙ₗ d₀) := by
  rw [normalising_iff] at h ⊢
  haveI := h
  haveI := hc.isEquivalence
  exact Functor.isEquivalence_of_iso (F := orbit C c ⋙ orbit C d₀)
    (NatIso.ofComponents (fun x => αₗ x c d₀) fun f => by
      change (f ▷ c) ⊵ₗ d₀ ≫ (αₗ _ c d₀).hom = (αₗ _ c d₀).hom ≫ f ⊵ₗ (c ⊙ₗ d₀)
      simp)

/-- Any two normalising objects differ by an invertible object. -/
theorem exists_act (h : Normalising C d₀) (h' : Normalising C d₁) :
    ∃ c : C, Invertible c ∧ Nonempty (d₁ ≅ c ⊙ₗ d₀) := by
  rw [normalising_iff] at h h'
  haveI := h
  haveI := h'
  obtain ⟨c, ⟨e⟩⟩ := Functor.EssSurj.mem_essImage (F := orbit C d₀) d₁
  obtain ⟨c', ⟨e'⟩⟩ := Functor.EssSurj.mem_essImage (F := orbit C d₁) d₀
  refine ⟨c, ⟨c', ⟨(orbit C d₁).preimageIso ?_⟩, ⟨(orbit C d₀).preimageIso ?_⟩⟩, ⟨e.symm⟩⟩
  · exact αₗ c c' d₁ ≪≫ actIso C c e' ≪≫ e ≪≫ (λₗ[C] d₁).symm
  · exact αₗ c' c d₀ ≪≫ actIso C c' e ≪≫ e' ≪≫ (λₗ[C] d₀).symm

/-- The invertible object is unique up to isomorphism. -/
theorem act_unique (h : Normalising C d₀) {c c' : C} (e : c ⊙ₗ d₀ ≅ c' ⊙ₗ d₀) :
    Nonempty (c ≅ c') := by
  rw [normalising_iff] at h
  haveI := h
  exact ⟨(orbit C d₀).preimageIso e⟩

/-- **Linear self-equivalences are transitive on the normalising objects.** -/
theorem exists_autoequivalence (h : Normalising C d₀) (h' : Normalising C d₁) :
    ∃ (Φ : D ≌ D) (_ : Φ.functor.LeftLinear C), Nonempty (Φ.functor.obj d₀ ≅ d₁) := by
  obtain ⟨L, hL, ⟨e⟩⟩ := h
  obtain ⟨L', hL', ⟨e'⟩⟩ := h'
  haveI : L'.symm.functor.LeftLinear C := invLinear L'
  exact ⟨L.trans L'.symm, compLinear L.functor L'.symm.functor,
    ⟨L'.inverse.mapIso (e ≪≫ e'.symm) ≪≫ (L'.unitIso.app d₁).symm⟩⟩

/-- **The action alone does not single out a normalising object.** If `C` has an invertible object
that is not isomorphic to the unit, then every normalising object is moved to a non-isomorphic one
by some linear self-equivalence of `D`. -/
theorem exists_autoequivalence_not_iso (h : Normalising C d₀) {c : C} (hc : Invertible c)
    (hc' : IsEmpty (c ≅ 𝟙_ C)) :
    ∃ (Φ : D ≌ D) (_ : Φ.functor.LeftLinear C), IsEmpty (Φ.functor.obj d₀ ≅ d₀) := by
  obtain ⟨Φ, hΦ, ⟨e⟩⟩ := h.exists_autoequivalence (h.act hc)
  exact ⟨Φ, hΦ, ⟨fun f => hc'.false
    (h.act_unique (e.symm ≪≫ f ≪≫ (λₗ[C] d₀).symm)).some⟩⟩

/-- If every invertible object is isomorphic to the unit, the normalising object is unique up to
isomorphism. -/
theorem iso_of_forall_invertible (h : Normalising C d₀) (h' : Normalising C d₁)
    (H : ∀ c : C, Invertible c → Nonempty (c ≅ 𝟙_ C)) : Nonempty (d₁ ≅ d₀) := by
  obtain ⟨c, hc, ⟨e⟩⟩ := h.exists_act h'
  obtain ⟨f⟩ := H c hc
  exact ⟨e ≪≫ actIsoLeft f d₀ ≪≫ λₗ[C] d₀⟩

end Normalising

/-- **The coefficient functor fixes the normalising object.** An equivalence `L` sends `d₀` to the
unit exactly when `d₀` corepresents the functor `d ↦ (𝟙_ C ⟶ L d)`. -/
theorem normalised_iff_corepresents {D : Type u₂} [Category.{v₁} D] (L : D ≌ C) (d₀ : D) :
    Nonempty (L.functor.obj d₀ ≅ 𝟙_ C) ↔
      Nonempty (coyoneda.obj (op d₀) ≅ L.functor ⋙ coyoneda.obj (op (𝟙_ C))) := by
  have key : Nonempty (coyoneda.obj (op (L.inverse.obj (𝟙_ C))) ≅
      L.functor ⋙ coyoneda.obj (op (𝟙_ C))) :=
    ⟨NatIso.ofComponents (fun d => (L.symm.toAdjunction.homEquiv (𝟙_ C) d).toIso) fun f => by
      ext g
      exact L.symm.toAdjunction.homEquiv_naturality_right g f⟩
  constructor
  · rintro ⟨e⟩
    exact ⟨coyoneda.mapIso (L.inverse.mapIso e.symm ≪≫ (L.unitIso.app d₀).symm).op ≪≫ key.some⟩
  · rintro ⟨e⟩
    exact ⟨L.functor.mapIso (coyoneda.preimageIso (key.some ≪≫ e.symm)).unop ≪≫
      L.counitIso.app _⟩

/-- **What fixes a normalisation.** The four statements above, for one normalising object. -/
-- Ref: [gaitsgory-raskin2024-glc1]
theorem normalising_objects (d₀ : D) :
    (Normalising C d₀ ↔ (orbit C d₀).IsEquivalence) ∧
    (Normalising C d₀ →
      (∀ d₁ : D, Normalising C d₁ ↔ ∃ c : C, Invertible c ∧ Nonempty (d₁ ≅ c ⊙ₗ d₀)) ∧
      (∀ c c' : C, Nonempty (c ⊙ₗ d₀ ≅ c' ⊙ₗ d₀) → Nonempty (c ≅ c')) ∧
      (∀ d₁ : D, Normalising C d₁ →
        ∃ (Φ : D ≌ D) (_ : Φ.functor.LeftLinear C), Nonempty (Φ.functor.obj d₀ ≅ d₁)) ∧
      ((∃ c : C, Invertible c ∧ IsEmpty (c ≅ 𝟙_ C)) →
        ∃ (Φ : D ≌ D) (_ : Φ.functor.LeftLinear C), IsEmpty (Φ.functor.obj d₀ ≅ d₀))) := by
  refine ⟨normalising_iff d₀, fun h => ⟨fun d₁ => ⟨h.exists_act, fun ⟨c, hc, ⟨e⟩⟩ => ?_⟩,
    fun c c' ⟨e⟩ => h.act_unique e, fun d₁ => h.exists_autoequivalence,
    fun ⟨c, hc, hc'⟩ => h.exists_autoequivalence_not_iso hc hc'⟩⟩
  obtain ⟨L, hL, ⟨f⟩⟩ := h.act hc
  exact ⟨L, hL, ⟨L.functor.mapIso e ≪≫ f⟩⟩

end MathlibExt.ModuleCategoryRigidity
