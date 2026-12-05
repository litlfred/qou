import MathlibExt.CechColimitConverse
import MathlibExt.CechChernClass
import QOU.Core.Cech.CoefficientChange

/-!
# The colimit `Ȟ¹` of a presheaf of groups over admissible covers

For a presheaf of groups `F` on any category and a predicate `Cov` on covers of `X`:
the cohomology relation on 1-cocycles (`OneCocycleRel`, an equivalence, stable under
pullback and under a morphism of presheaves), cocycles on admissible covers
(`CoverOneCocycle`), the colimit `CechH1 F Cov`, the class map `cechH1Class`, and
functoriality `CechH1.map`. Pure algebra on a category; no topology, no analysis.

Extracted from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` by
the per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`). Names
and namespace (`QOU.CentralExtension.CechGerbe`) are unchanged. The open-cover group
structures, the sheaf-torsor classification and the paracompact Chern map stay in the
source file.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite
open QOU.CentralExtension

namespace QOU.CentralExtension.CechGerbe

section ColimitH1

variable {C : Type u} [Category.{v} C]

theorem oneCocycle_ext' {I : Type w'} {U : I → C} {F : Cᵒᵖ ⥤ GrpCat.{w}}
    {c₁ c₂ : PresheafOfGroups.OneCocycle F U} (h : c₁.toOneCochain = c₂.toOneCochain) :
    c₁ = c₂ := by
  cases c₁; cases c₂; congr

theorem twoCocycle_ext' {I : Type w'} {U : I → C} {F : Cᵒᵖ ⥤ GrpCat.{w}}
    {c₁ c₂ : TwoCocycle U F}
    (h : ∀ (i j k : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
      c₁.ev i j k a b d = c₂.ev i j k a b d) : c₁ = c₂ := by
  cases c₁ with | mk tc₁ _ =>
  cases c₂ with | mk tc₂ _ =>
  cases tc₁ with | mk ev₁ _ =>
  cases tc₂ with | mk ev₂ _ =>
  congr
  funext i j k T a b d
  exact h i j k a b d

/-- Gauge equivalence (`OneCocycleRel`) of 1-cocycles of a presheaf of groups `F` on `U : I → C`:
`γ₂ = h_i · γ₁ · h_j⁻¹`. -/
def OneCocycleRel {I : Type w'} {U : I → C} {F : Cᵒᵖ ⥤ GrpCat.{w}}
    (γ₁ γ₂ : PresheafOfGroups.OneCocycle F U) : Prop :=
  ∃ h : ∀ i : I, F.obj (op (U i)),
    ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      γ₂.ev i j a b = F.map a.op (h i) * γ₁.ev i j a b * (F.map b.op (h j))⁻¹

theorem oneCocycleRel_refl {I : Type w'} {U : I → C} {F : Cᵒᵖ ⥤ GrpCat.{w}}
    (γ : PresheafOfGroups.OneCocycle F U) : OneCocycleRel γ γ :=
  ⟨fun _ => 1, fun _ _ _ _ _ => by simp⟩

theorem oneCocycleRel_symm {I : Type w'} {U : I → C} {F : Cᵒᵖ ⥤ GrpCat.{w}}
    {γ₁ γ₂ : PresheafOfGroups.OneCocycle F U} (hrel : OneCocycleRel γ₁ γ₂) :
    OneCocycleRel γ₂ γ₁ := by
  obtain ⟨h, hh⟩ := hrel
  refine ⟨fun i => (h i)⁻¹, fun i j T a b => ?_⟩
  rw [hh i j a b, map_inv, map_inv]
  group

theorem oneCocycleRel_trans {I : Type w'} {U : I → C} {F : Cᵒᵖ ⥤ GrpCat.{w}}
    {γ₁ γ₂ γ₃ : PresheafOfGroups.OneCocycle F U}
    (h₁₂ : OneCocycleRel γ₁ γ₂) (h₂₃ : OneCocycleRel γ₂ γ₃) :
    OneCocycleRel γ₁ γ₃ := by
  obtain ⟨h₁, hh₁⟩ := h₁₂
  obtain ⟨h₂, hh₂⟩ := h₂₃
  refine ⟨fun i => h₂ i * h₁ i, fun i j T a b => ?_⟩
  rw [hh₂ i j a b, hh₁ i j a b, map_mul, map_mul]
  group

theorem oneCocycleRel_pull {I J : Type w'} {U : I → C} {V : J → C} {F : Cᵒᵖ ⥤ GrpCat.{w}}
    (r : J → I) (f : ∀ j, V j ⟶ U (r j))
    {γ₁ γ₂ : PresheafOfGroups.OneCocycle F U} (hrel : OneCocycleRel γ₁ γ₂) :
    OneCocycleRel (pullOneCocycle U r f γ₁) (pullOneCocycle U r f γ₂) := by
  obtain ⟨h, hh⟩ := hrel
  refine ⟨fun j => F.map (f j).op (h (r j)), fun j j' T a b => ?_⟩
  change γ₂.ev (r j) (r j') (a ≫ f j) (b ≫ f j') =
    F.map a.op (F.map (f j).op (h (r j))) *
      γ₁.ev (r j) (r j') (a ≫ f j) (b ≫ f j') *
      (F.map b.op (F.map (f j').op (h (r j'))))⁻¹
  rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
    ← Functor.map_comp, ← Functor.map_comp, ← op_comp, ← op_comp]
  exact hh (r j) (r j') (a ≫ f j) (b ≫ f j')

/-- Push a 1-cocycle forward along a morphism of presheaves of groups. -/
def mapOneCocycle {I : Type w'} {U : I → C} {F F' : Cᵒᵖ ⥤ GrpCat.{w}} (φ : F ⟶ F')
    (γ : PresheafOfGroups.OneCocycle F U) : PresheafOfGroups.OneCocycle F' U where
  toOneCochain := mapOneCochain φ γ.toOneCochain
  ev_trans i j k _ a b d := by
    change φ.app _ (γ.ev i j a b) * φ.app _ (γ.ev j k b d) = φ.app _ (γ.ev i k a d)
    rw [← map_mul, γ.ev_trans]

theorem oneCocycleRel_map {I : Type w'} {U : I → C} {F F' : Cᵒᵖ ⥤ GrpCat.{w}} (φ : F ⟶ F')
    {γ₁ γ₂ : PresheafOfGroups.OneCocycle F U} (hrel : OneCocycleRel γ₁ γ₂) :
    OneCocycleRel (mapOneCocycle φ γ₁) (mapOneCocycle φ γ₂) := by
  obtain ⟨h, hh⟩ := hrel
  refine ⟨fun i => φ.app _ (h i), fun i j T a b => ?_⟩
  change φ.app _ (γ₂.ev i j a b) =
    F'.map a.op (φ.app _ (h i)) * φ.app _ (γ₁.ev i j a b) * (F'.map b.op (φ.app _ (h j)))⁻¹
  rw [← NatTrans.naturality_apply, ← NatTrans.naturality_apply, hh i j a b, map_mul, map_mul,
    map_inv]

/-- A 1-cocycle on an admissible cover of `X`. -/
structure CoverOneCocycle {X : C} (F : Cᵒᵖ ⥤ GrpCat.{w}) (Cov : Cover.{w'} X → Prop) where
  /-- Underlying cover. -/
  cov : Cover.{w'} X
  /-- Admissibility proof. -/
  adm : Cov cov
  /-- 1-cocycle on `cov`. -/
  c : PresheafOfGroups.OneCocycle F cov.obj

/-- Generating step of the colimit relation on `CoverOneCocycle`: cover refinement or gauge
equivalence on the same cover. -/
inductive CoverOneCocycle.Step {X : C} {F : Cᵒᵖ ⥤ GrpCat.{w}} {Cov : Cover.{w'} X → Prop} :
    CoverOneCocycle F Cov → CoverOneCocycle F Cov → Prop
  | refine (x : CoverOneCocycle F Cov) (𝒱 : Cover.{w'} X) (h𝒱 : Cov 𝒱) (ρ : 𝒱.Refines x.cov) :
      Step x ⟨𝒱, h𝒱, pullOneCocycle x.cov.obj ρ.r ρ.f x.c⟩
  | coh (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) (c₁ c₂ : PresheafOfGroups.OneCocycle F 𝒰.obj)
      (h : OneCocycleRel c₁ c₂) : Step ⟨𝒰, h𝒰, c₁⟩ ⟨𝒰, h𝒰, c₂⟩

/-- **Colimit Čech $\check{H}^1$ (`CechH1 F Cov`)** over all admissible covers of `X`. -/
def CechH1 {X : C} (F : Cᵒᵖ ⥤ GrpCat.{w}) (Cov : Cover.{w'} X → Prop) : Type (max u v w (w' + 1)) :=
  Quot (CoverOneCocycle.Step (F := F) (Cov := Cov))

/-- Colimit class of a 1-cocycle on an admissible cover. -/
def cechH1Class {X : C} {F : Cᵒᵖ ⥤ GrpCat.{w}} {Cov : Cover.{w'} X → Prop}
    (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) (γ : PresheafOfGroups.OneCocycle F 𝒰.obj) : CechH1 F Cov :=
  Quot.mk _ ⟨𝒰, h𝒰, γ⟩

theorem cechH1Class_eq_of_rel {X : C} {F : Cᵒᵖ ⥤ GrpCat.{w}} {Cov : Cover.{w'} X → Prop}
    (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) {γ₁ γ₂ : PresheafOfGroups.OneCocycle F 𝒰.obj}
    (h : OneCocycleRel γ₁ γ₂) :
    cechH1Class (Cov := Cov) 𝒰 h𝒰 γ₁ = cechH1Class 𝒰 h𝒰 γ₂ :=
  Quot.sound (.coh 𝒰 h𝒰 γ₁ γ₂ h)

theorem cechH1Class_pull {X : C} {F : Cᵒᵖ ⥤ GrpCat.{w}} {Cov : Cover.{w'} X → Prop}
    (𝒰 𝒱 : Cover.{w'} X) (h𝒰 : Cov 𝒰) (h𝒱 : Cov 𝒱) (ρ : 𝒱.Refines 𝒰)
    (γ : PresheafOfGroups.OneCocycle F 𝒰.obj) :
    cechH1Class (Cov := Cov) 𝒱 h𝒱 (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) = cechH1Class 𝒰 h𝒰 γ :=
  (Quot.sound (.refine ⟨𝒰, h𝒰, γ⟩ 𝒱 h𝒱 ρ)).symm

/-- Functorial pushforward `CechH1 F Cov → CechH1 F' Cov` along a morphism of presheaves `φ : F ⟶ F'`. -/
def CechH1.map {X : C} {F F' : Cᵒᵖ ⥤ GrpCat.{w}} {Cov : Cover.{w'} X → Prop} (φ : F ⟶ F') :
    CechH1 F Cov → CechH1 F' Cov :=
  Quot.lift (fun x => cechH1Class x.cov x.adm (mapOneCocycle φ x.c)) (by
    intro x y h
    cases h with
    | refine x 𝒱 h𝒱 ρ =>
      exact Quot.sound (.refine ⟨x.cov, x.adm, mapOneCocycle φ x.c⟩ 𝒱 h𝒱 ρ)
    | coh 𝒰 h𝒰 c₁ c₂ hrel =>
      exact Quot.sound (.coh 𝒰 h𝒰 _ _ (oneCocycleRel_map φ hrel)))

@[simp] theorem CechH1.map_cechH1Class {X : C} {F F' : Cᵒᵖ ⥤ GrpCat.{w}}
    {Cov : Cover.{w'} X → Prop} (φ : F ⟶ F') (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰)
    (γ : PresheafOfGroups.OneCocycle F 𝒰.obj) :
    CechH1.map φ (cechH1Class (Cov := Cov) 𝒰 h𝒰 γ) = cechH1Class 𝒰 h𝒰 (mapOneCocycle φ γ) := rfl

end ColimitH1

end QOU.CentralExtension.CechGerbe
