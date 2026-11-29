/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.ContSheafTorsor

/-!
# Cover-Colimit $\check{H}^1$, Sheaf-Torsor Classification, and Unconditional Paracompact Čech $c_1$

Completes the colimit principal-circle / sheaf-torsor classification and paracompact
connecting homomorphism of bean `qou-bvxd` (parent `qou-533l`) with `0 sorry` and
`0` custom axioms:

1. **Colimit $\check{H}^1$ over open covers (`CechH1`):**
   - Defines `OneCocycleRel`, `CoverOneCocycle`, `CoverOneCocycle.Step`, and the
     cover-refinement colimit `CechH1 F Cov`, together with `cechH1Class`, functoriality
     `CechH1.map`, filtered equality characterization `cechH1Class_eq_iff`, and `CommGroup`
     structures on `CechH1 (contPresheaf X G) (IsOpenCover X)` and
     `CechH2 (contPresheaf X G) (IsOpenCover X)` for commutative topological groups `G`.
2. **Sheaf-torsor classification (`cechH1EquivSheafTorsor`):**
   - Defines `SheafTorsorIsoRel X G` and `SheafTorsorIsoClass X G` (isomorphism classes in the
     groupoid `TorsorFibre (Opens.grothendieckTopology X) (contPresheaf X G ⋙ forget GrpCat) ⊤`)
     and proves the exact bijection
     `cechH1EquivSheafTorsor : CechH1 (contPresheaf X G) (IsOpenCover X) ≃ SheafTorsorIsoClass X G`
     for any topological group `G` on any topological space `X`.
3. **Unconditional paracompact Čech first Chern homomorphism (`paracompactCechChernHom`):**
   - Promotes `exists_unique_cechChern` (`CechChernRefinementIndep`) on `[ParacompactSpace X] [T2Space X]`
     to a genuine group homomorphism
     `paracompactCechChernHom X : CechH1 (contPresheaf X Circle) (IsOpenCover X) →* CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)`
     and proves **exactness** (`paracompactCechChernHom_eq_one_iff`): a class vanishes under
     `paracompactCechChernHom` if and only if it lies in the image of
     `CechH1.map (expExtension X).π` from `CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X)`.

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou items 2-3 (bean qou-bvxd)
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace
open QOU.CentralExtension
open QOU.CentralExtension.CechGerbe
open QOU.MathlibExt.StackGerbe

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

namespace QOU.CentralExtension.Cech

/-! ## §1. Filtered Colimit Group Structure on `CechH1` and `CechH2` over `IsOpenCover X` -/

section OpenColimitGroups

variable {X : Type} [TopologicalSpace X]

/-- Trivial one-set cover `{⊤}` of `⊤ : Opens X`. -/
def topOpenCover (X : Type) [TopologicalSpace X] : Cover.{0} (⊤ : Opens X) where
  ι := PUnit
  obj _ := ⊤
  arr _ := 𝟙 ⊤

theorem isOpenCover_topOpenCover (X : Type) [TopologicalSpace X] :
    IsOpenCover X (topOpenCover X) :=
  fun _ => ⟨PUnit.unit, trivial⟩

/-- Trivial 1-cocycle `1` on any family `U : I → Opens X`. -/
def oneOneCocycle {I : Type} (U : I → Opens X) (F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}) :
    PresheafOfGroups.OneCocycle F U where
  ev _ _ _ _ _ := 1
  ev_precomp _ _ _ _ _ _ _ := map_one _
  ev_trans _ _ _ _ _ _ _ := mul_one 1

/-- Two refinements of `𝒰` pull any 1-cocycle back to gauge-equivalent 1-cocycles (`OneCocycleRel`). -/
theorem pullOneCocycle_rel_of_two_refinements {I K : Type} {U : I → Opens X} {W : K → Opens X}
    {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}} (γ : PresheafOfGroups.OneCocycle F U)
    (R₁ R₂ : K → I) (f₁ : ∀ p, W p ⟶ U (R₁ p)) (f₂ : ∀ p, W p ⟶ U (R₂ p)) :
    OneCocycleRel (pullOneCocycle U R₁ f₁ γ) (pullOneCocycle U R₂ f₂ γ) := by
  refine ⟨fun p => γ.ev (R₂ p) (R₁ p) (f₂ p) (f₁ p), fun p q T a b => ?_⟩
  simp only [PresheafOfGroups.OneCochain.ev_precomp]
  change γ.ev (R₂ p) (R₂ q) (a ≫ f₂ p) (b ≫ f₂ q) =
    γ.ev (R₂ p) (R₁ p) (a ≫ f₂ p) (a ≫ f₁ p) *
      γ.ev (R₁ p) (R₁ q) (a ≫ f₁ p) (b ≫ f₁ q) *
      (γ.ev (R₂ q) (R₁ q) (b ≫ f₂ q) (b ≫ f₁ q))⁻¹
  rw [← γ.ev_symm, γ.ev_trans, γ.ev_trans]

/-- Predicate that two `CoverOneCocycle`s become gauge-equivalent on a common open refinement. -/
def CoverOneCocycleAgrees {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (x y : CoverOneCocycle F (IsOpenCover X)) : Prop :=
  ∃ (𝒲 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒲)
    (ρ₁ : 𝒲.Refines x.cov) (ρ₂ : 𝒲.Refines y.cov),
    OneCocycleRel (pullOneCocycle x.cov.obj ρ₁.r ρ₁.f x.c)
      (pullOneCocycle y.cov.obj ρ₂.r ρ₂.f y.c)

theorem coverOneCocycleAgrees_refl {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (x : CoverOneCocycle F (IsOpenCover X)) : CoverOneCocycleAgrees x x :=
  ⟨x.cov, x.adm, Cover.Refines.id x.cov, Cover.Refines.id x.cov, oneCocycleRel_refl _⟩

theorem coverOneCocycleAgrees_symm {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    {x y : CoverOneCocycle F (IsOpenCover X)} (h : CoverOneCocycleAgrees x y) :
    CoverOneCocycleAgrees y x := by
  obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ := h
  exact ⟨𝒲, h𝒲, ρ₂, ρ₁, oneCocycleRel_symm hrel⟩

theorem coverOneCocycleAgrees_trans {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    {x y z : CoverOneCocycle F (IsOpenCover X)}
    (hxy : CoverOneCocycleAgrees x y) (hyz : CoverOneCocycleAgrees y z) :
    CoverOneCocycleAgrees x z := by
  obtain ⟨𝒲₁, h𝒲₁, ρx, ρy₁, h₁⟩ := hxy
  obtain ⟨𝒲₂, h𝒲₂, ρy₂, ρz, h₂⟩ := hyz
  let 𝒵 := Cover.inter 𝒲₁ 𝒲₂
  have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter h𝒲₁ h𝒲₂
  let σ₁ := Cover.interLeft 𝒲₁ 𝒲₂
  let σ₂ := Cover.interRight 𝒲₁ 𝒲₂
  refine ⟨𝒵, h𝒵, σ₁.comp ρx, σ₂.comp ρz, ?_⟩
  have p₁ : OneCocycleRel
      (pullOneCocycle x.cov.obj (σ₁.comp ρx).r (σ₁.comp ρx).f x.c)
      (pullOneCocycle y.cov.obj (σ₁.comp ρy₁).r (σ₁.comp ρy₁).f y.c) :=
    oneCocycleRel_pull σ₁.r σ₁.f h₁
  have pmid : OneCocycleRel
      (pullOneCocycle y.cov.obj (σ₁.comp ρy₁).r (σ₁.comp ρy₁).f y.c)
      (pullOneCocycle y.cov.obj (σ₂.comp ρy₂).r (σ₂.comp ρy₂).f y.c) :=
    pullOneCocycle_rel_of_two_refinements y.c _ _ _ _
  have p₂ : OneCocycleRel
      (pullOneCocycle y.cov.obj (σ₂.comp ρy₂).r (σ₂.comp ρy₂).f y.c)
      (pullOneCocycle z.cov.obj (σ₂.comp ρz).r (σ₂.comp ρz).f z.c) :=
    oneCocycleRel_pull σ₂.r σ₂.f h₂
  exact oneCocycleRel_trans (oneCocycleRel_trans p₁ pmid) p₂

theorem coverOneCocycleAgrees_of_step {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    {x y : CoverOneCocycle F (IsOpenCover X)} (hs : CoverOneCocycle.Step x y) :
    CoverOneCocycleAgrees x y := by
  cases hs with
  | refine x 𝒱 h𝒱 ρ =>
    exact ⟨𝒱, h𝒱, ρ, Cover.Refines.id 𝒱, oneCocycleRel_refl _⟩
  | coh 𝒰 h𝒰 c₁ c₂ hrel =>
    exact ⟨𝒰, h𝒰, Cover.Refines.id 𝒰, Cover.Refines.id 𝒰, hrel⟩

theorem coverOneCocycleAgrees_of_eqvGen {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    {x y : CoverOneCocycle F (IsOpenCover X)}
    (hgen : Relation.EqvGen CoverOneCocycle.Step x y) :
    CoverOneCocycleAgrees x y := by
  induction hgen with
  | rel _ _ hs => exact coverOneCocycleAgrees_of_step hs
  | refl z => exact coverOneCocycleAgrees_refl z
  | symm _ _ _ ih => exact coverOneCocycleAgrees_symm ih
  | trans _ _ _ _ _ ih₁ ih₂ => exact coverOneCocycleAgrees_trans ih₁ ih₂

/-- **Filtered characterization of equality in `CechH1 F (IsOpenCover X)`:**
two cocycles represent the same class in `CechH1` if and only if they become gauge-equivalent on a
common open refinement. -/
theorem cechH1Class_eq_iff {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (𝒰₁ : Cover.{0} (⊤ : Opens X)) (h₁ : IsOpenCover X 𝒰₁)
    (γ₁ : PresheafOfGroups.OneCocycle F 𝒰₁.obj)
    (𝒰₂ : Cover.{0} (⊤ : Opens X)) (h₂ : IsOpenCover X 𝒰₂)
    (γ₂ : PresheafOfGroups.OneCocycle F 𝒰₂.obj) :
    cechH1Class (Cov := IsOpenCover X) 𝒰₁ h₁ γ₁ = cechH1Class 𝒰₂ h₂ γ₂ ↔
      ∃ (𝒲 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒲)
        (ρ₁ : 𝒲.Refines 𝒰₁) (ρ₂ : 𝒲.Refines 𝒰₂),
        OneCocycleRel (pullOneCocycle 𝒰₁.obj ρ₁.r ρ₁.f γ₁)
          (pullOneCocycle 𝒰₂.obj ρ₂.r ρ₂.f γ₂) := by
  constructor
  · intro heq
    exact coverOneCocycleAgrees_of_eqvGen (Quot.eqvGen_exact heq)
  · rintro ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩
    rw [← cechH1Class_pull 𝒰₁ 𝒲 h₁ h𝒲 ρ₁ γ₁, ← cechH1Class_pull 𝒰₂ 𝒲 h₂ h𝒲 ρ₂ γ₂]
    exact cechH1Class_eq_of_rel 𝒲 h𝒲 hrel

instance instOneCechH1 {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}} : One (CechH1 F (IsOpenCover X)) where
  one := cechH1Class (topOpenCover X) (isOpenCover_topOpenCover X) (oneOneCocycle _ F)

theorem cechH1Class_one_eq {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰) :
    cechH1Class (Cov := IsOpenCover X) 𝒰 h𝒰 (oneOneCocycle 𝒰.obj F) = 1 := by
  let ρ : 𝒰.Refines (topOpenCover X) :=
    { r := fun _ => PUnit.unit
      f := fun _ => homOfLE le_top
      w := fun _ => Subsingleton.elim _ _ }
  exact cechH1Class_pull (topOpenCover X) 𝒰 (isOpenCover_topOpenCover X) h𝒰 ρ
    (oneOneCocycle (topOpenCover X).obj F)

/-- Inverse of a 1-cocycle of a commutative presheaf of groups. -/
def invOneCocycle {I : Type} {U : I → Opens X} {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (x y : F.obj T), x * y = y * x)
    (γ : PresheafOfGroups.OneCocycle F U) : PresheafOfGroups.OneCocycle F U where
  ev i j T a b := (γ.ev i j a b)⁻¹
  ev_precomp i j T T' φ a b := by
    rw [map_inv, γ.ev_precomp]
  ev_trans i j k T a b d := by
    letI : CommGroup (F.obj (op T)) := { (inferInstance : Group (F.obj (op T))) with
      mul_comm := hF _ }
    rw [← mul_inv, γ.ev_trans]

/-- Product of two `CoverOneCocycle`s of a commutative presheaf on `Cover.inter`. -/
def mulCoverOneCocycle {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (x y : F.obj T), x * y = y * x)
    (x y : CoverOneCocycle F (IsOpenCover X)) : CoverOneCocycle F (IsOpenCover X) where
  cov := Cover.inter x.cov y.cov
  adm := isOpenCover_inter x.adm y.adm
  c := mulOneCocycle hF
    (pullOneCocycle x.cov.obj (Cover.interLeft x.cov y.cov).r (Cover.interLeft x.cov y.cov).f x.c)
    (pullOneCocycle y.cov.obj (Cover.interRight x.cov y.cov).r (Cover.interRight x.cov y.cov).f y.c)

theorem oneCocycleRel_mul {I : Type} {U : I → Opens X} {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (x y : F.obj T), x * y = y * x)
    {α₁ α₂ β₁ β₂ : PresheafOfGroups.OneCocycle F U}
    (hα : OneCocycleRel α₁ α₂) (hβ : OneCocycleRel β₁ β₂) :
    OneCocycleRel (mulOneCocycle hF α₁ β₁) (mulOneCocycle hF α₂ β₂) := by
  obtain ⟨g₁, hg₁⟩ := hα
  obtain ⟨g₂, hg₂⟩ := hβ
  refine ⟨fun i => g₁ i * g₂ i, fun i j T a b => ?_⟩
  letI : CommGroup (F.obj (op T)) := { (inferInstance : Group (F.obj (op T))) with
    mul_comm := hF _ }
  change α₂.ev i j a b * β₂.ev i j a b =
    F.map a.op (g₁ i * g₂ i) * (α₁.ev i j a b * β₁.ev i j a b) * (F.map b.op (g₁ j * g₂ j))⁻¹
  rw [hg₁ i j a b, hg₂ i j a b, map_mul, map_mul, mul_inv]
  ac_rfl

/-- **`CommGroup` structure on `CechH1 (contPresheaf X G) (IsOpenCover X)`** for any commutative
topological group `G`. -/
noncomputable instance instCommGroupCechH1 {G : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] : CommGroup (CechH1 (contPresheaf X G) (IsOpenCover X)) where
  mul := Quot.lift₂
    (fun x y =>
      let m := mulCoverOneCocycle (contPresheaf_comm (X := X)) x y
      cechH1Class m.cov m.adm m.c)
    (by
      intro x y₁ y₂ hy
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ := (cechH1Class_eq_iff y₁.cov y₁.adm y₁.c y₂.cov y₂.adm y₂.c).mp
        (Quot.sound hy)
      rw [cechH1Class_eq_iff]
      let 𝒵 := Cover.inter x.cov 𝒲
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter x.adm h𝒲
      let τ₁ : 𝒵.Refines (Cover.inter x.cov y₁.cov) :=
        { r := fun p => (p.1, ρ₁.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₁.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x.cov y₂.cov) :=
        { r := fun p => (p.1, ρ₂.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₂.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact oneCocycleRel_mul (contPresheaf_comm (X := X))
        (oneCocycleRel_refl
          (pullOneCocycle x.cov.obj (Cover.interLeft x.cov 𝒲).r (Cover.interLeft x.cov 𝒲).f x.c))
        (oneCocycleRel_pull (Cover.interRight x.cov 𝒲).r (Cover.interRight x.cov 𝒲).f hrel))
    (by
      intro x₁ x₂ y hx
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ := (cechH1Class_eq_iff x₁.cov x₁.adm x₁.c x₂.cov x₂.adm x₂.c).mp
        (Quot.sound hx)
      rw [cechH1Class_eq_iff]
      let 𝒵 := Cover.inter 𝒲 y.cov
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter h𝒲 y.adm
      let τ₁ : 𝒵.Refines (Cover.inter x₁.cov y.cov) :=
        { r := fun p => (ρ₁.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₁.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x₂.cov y.cov) :=
        { r := fun p => (ρ₂.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₂.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact oneCocycleRel_mul (contPresheaf_comm (X := X))
        (oneCocycleRel_pull (Cover.interLeft 𝒲 y.cov).r (Cover.interLeft 𝒲 y.cov).f hrel)
        (oneCocycleRel_refl
          (pullOneCocycle y.cov.obj (Cover.interRight 𝒲 y.cov).r (Cover.interRight 𝒲 y.cov).f y.c)))
  inv := Quot.lift
    (fun x => cechH1Class x.cov x.adm (invOneCocycle (contPresheaf_comm (X := X)) x.c))
    (by
      intro x y hs
      cases hs with
      | refine x 𝒱 h𝒱 ρ =>
        exact Quot.sound (.refine ⟨x.cov, x.adm, invOneCocycle (contPresheaf_comm (X := X)) x.c⟩
          𝒱 h𝒱 ρ)
      | coh 𝒰 h𝒰 c₁ c₂ hrel =>
        obtain ⟨h, hh⟩ := hrel
        refine cechH1Class_eq_of_rel 𝒰 h𝒰 ⟨fun i => (h i)⁻¹, fun i j T a b => ?_⟩
        letI : CommGroup ((contPresheaf X G).obj (op T)) :=
          { (inferInstance : Group _) with mul_comm := contPresheaf_comm _ }
        change (c₂.ev i j a b)⁻¹ =
          (contPresheaf X G).map a.op (h i)⁻¹ * (c₁.ev i j a b)⁻¹ *
            ((contPresheaf X G).map b.op (h j)⁻¹)⁻¹
        rw [hh i j a b, map_inv, map_inv, mul_inv, mul_inv, inv_inv])
  mul_assoc a b d := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    induction d using Quot.ind with | mk z =>
    erw [cechH1Class_eq_iff]
    let 𝒲 := Cover.inter (Cover.inter x.cov y.cov) z.cov
    have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter (isOpenCover_inter x.adm y.adm) z.adm
    let ρ₂ : 𝒲.Refines (Cover.inter x.cov (Cover.inter y.cov z.cov)) :=
      { r := fun p => (p.1.1, (p.1.2, p.2))
        f := fun _ => homOfLE (le_inf (inf_le_left.trans inf_le_left)
          (le_inf (inf_le_left.trans inf_le_right) inf_le_right))
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, h𝒲, Cover.Refines.id 𝒲, ρ₂, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    exact (mul_assoc
      (x.c.ev i.1.1 j.1.1 _ _)
      (y.c.ev i.1.2 j.1.2 _ _)
      (z.c.ev i.2 j.2 _ _)).symm
  one_mul a := by
    induction a using Quot.ind with | mk x =>
    erw [cechH1Class_eq_iff]
    let ρ₁ : x.cov.Refines (Cover.inter (topOpenCover X) x.cov) :=
      { r := fun i => (PUnit.unit, i)
        f := fun _ => homOfLE (le_inf le_top le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    change x.c.ev i j u v = 1 * x.c.ev i j _ _
    exact (one_mul _).symm
  mul_one a := by
    induction a using Quot.ind with | mk x =>
    erw [cechH1Class_eq_iff]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov (topOpenCover X)) :=
      { r := fun i => (i, PUnit.unit)
        f := fun _ => homOfLE (le_inf le_rfl le_top)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    change x.c.ev i j u v = x.c.ev i j _ _ * 1
    exact (mul_one _).symm
  inv_mul_cancel a := by
    induction a using Quot.ind with | mk x =>
    erw [cechH1Class_eq_iff]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov x.cov) :=
      { r := fun i => (i, i)
        f := fun _ => homOfLE (le_inf le_rfl le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    let ρ₂ : x.cov.Refines (topOpenCover X) :=
      { r := fun _ => PUnit.unit
        f := fun _ => homOfLE le_top
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, ρ₂, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    change 1 = (x.c.ev i j u v)⁻¹ * x.c.ev i j u v
    exact (inv_mul_cancel _).symm
  mul_comm a b := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    erw [cechH1Class_eq_iff]
    let 𝒲 := Cover.inter x.cov y.cov
    let ρ₂ : 𝒲.Refines (Cover.inter y.cov x.cov) :=
      { r := fun p => (p.2, p.1)
        f := fun _ => homOfLE (le_inf inf_le_right inf_le_left)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, isOpenCover_inter x.adm y.adm, Cover.Refines.id 𝒲, ρ₂,
      ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    exact contPresheaf_comm (op T) _ _

/-! ### Commutative group structure on `CechH2 (contPresheaf X G) (IsOpenCover X)` -/

/-- Product of two `TwoCocycle`s of a commutative presheaf on the same cover. -/
def mulTwoCocycle {I : Type} {U : I → Opens X} {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (x y : F.obj T), x * y = y * x)
    (c₁ c₂ : TwoCocycle U F) : TwoCocycle U F where
  ev i j k _ a b d := c₁.ev i j k a b d * c₂.ev i j k a b d
  ev_precomp i j k _ _ φ a b d := by
    rw [map_mul, c₁.ev_precomp, c₂.ev_precomp]
  cocycle i j k l T a b d e := by
    letI : CommGroup (F.obj (op T)) := { (inferInstance : Group (F.obj (op T))) with
      mul_comm := hF _ }
    calc (c₁.ev i j k a b d * c₂.ev i j k a b d) * (c₁.ev i k l a d e * c₂.ev i k l a d e)
        = (c₁.ev i j k a b d * c₁.ev i k l a d e) * (c₂.ev i j k a b d * c₂.ev i k l a d e) := by
          ac_rfl
      _ = (c₁.ev j k l b d e * c₁.ev i j l a b e) * (c₂.ev j k l b d e * c₂.ev i j l a b e) := by
          rw [c₁.cocycle, c₂.cocycle]
      _ = (c₁.ev j k l b d e * c₂.ev j k l b d e) * (c₁.ev i j l a b e * c₂.ev i j l a b e) := by
          ac_rfl

/-- Inverse of a `TwoCocycle` of a commutative presheaf. -/
def invTwoCocycle {I : Type} {U : I → Opens X} {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (x y : F.obj T), x * y = y * x)
    (c : TwoCocycle U F) : TwoCocycle U F where
  ev i j k _ a b d := (c.ev i j k a b d)⁻¹
  ev_precomp i j k _ _ φ a b d := by
    rw [map_inv, c.ev_precomp]
  cocycle i j k l T a b d e := by
    letI : CommGroup (F.obj (op T)) := { (inferInstance : Group (F.obj (op T))) with
      mul_comm := hF _ }
    rw [← mul_inv, ← mul_inv, c.cocycle]

theorem twoCocycleRel_mul {I : Type} {U : I → Opens X} {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (x y : F.obj T), x * y = y * x)
    {a₁ a₂ b₁ b₂ : TwoCocycle U F}
    (ha : TwoCocycle.Rel a₁ a₂) (hb : TwoCocycle.Rel b₁ b₂) :
    TwoCocycle.Rel (mulTwoCocycle hF a₁ b₁) (mulTwoCocycle hF a₂ b₂) := by
  obtain ⟨α, hα⟩ := ha
  obtain ⟨β, hβ⟩ := hb
  refine ⟨α * β, fun i j k T u v w => ?_⟩
  letI : CommGroup (F.obj (op T)) := { (inferInstance : Group (F.obj (op T))) with
    mul_comm := hF _ }
  change a₂.ev i j k u v w * b₂.ev i j k u v w =
    (a₁.ev i j k u v w * b₁.ev i j k u v w) *
      ((α.ev i j u v * β.ev i j u v) * (α.ev j k v w * β.ev j k v w) *
        (α.ev i k u w * β.ev i k u w)⁻¹)
  rw [hα i j k u v w, hβ i j k u v w, mul_inv]
  ac_rfl

/-- Predicate that two `CoverCocycle`s become cohomologous on a common open refinement. -/
def CoverTwoCocycleAgrees {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (x y : CoverCocycle F (IsOpenCover X)) : Prop :=
  ∃ (𝒲 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒲)
    (ρ₁ : 𝒲.Refines x.cov) (ρ₂ : 𝒲.Refines y.cov),
    TwoCocycle.Rel (x.c.pull ρ₁.r ρ₁.f) (y.c.pull ρ₂.r ρ₂.f)

theorem coverTwoCocycleAgrees_refl {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (u v : F.obj T), u * v = v * u)
    (x : CoverCocycle F (IsOpenCover X)) : CoverTwoCocycleAgrees x x :=
  ⟨x.cov, x.adm, Cover.Refines.id x.cov, Cover.Refines.id x.cov,
    (TwoCocycle.equivalence_rel hF).refl _⟩

theorem coverTwoCocycleAgrees_symm {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (u v : F.obj T), u * v = v * u)
    {x y : CoverCocycle F (IsOpenCover X)} (h : CoverTwoCocycleAgrees x y) :
    CoverTwoCocycleAgrees y x := by
  obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ := h
  exact ⟨𝒲, h𝒲, ρ₂, ρ₁, (TwoCocycle.equivalence_rel hF).symm hrel⟩

theorem coverTwoCocycleAgrees_trans {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (u v : F.obj T), u * v = v * u)
    {x y z : CoverCocycle F (IsOpenCover X)}
    (hxy : CoverTwoCocycleAgrees x y) (hyz : CoverTwoCocycleAgrees y z) :
    CoverTwoCocycleAgrees x z := by
  obtain ⟨𝒲₁, h𝒲₁, ρx, ρy₁, h₁⟩ := hxy
  obtain ⟨𝒲₂, h𝒲₂, ρy₂, ρz, h₂⟩ := hyz
  let 𝒵 := Cover.inter 𝒲₁ 𝒲₂
  have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter h𝒲₁ h𝒲₂
  let σ₁ := Cover.interLeft 𝒲₁ 𝒲₂
  let σ₂ := Cover.interRight 𝒲₁ 𝒲₂
  let eqv := TwoCocycle.equivalence_rel (U := 𝒵.obj) hF
  refine ⟨𝒵, h𝒵, σ₁.comp ρx, σ₂.comp ρz, ?_⟩
  have p₁ : TwoCocycle.Rel (x.c.pull (σ₁.comp ρx).r (σ₁.comp ρx).f)
      (y.c.pull (σ₁.comp ρy₁).r (σ₁.comp ρy₁).f) :=
    h₁.pull σ₁.r σ₁.f
  have pmid : TwoCocycle.Rel (y.c.pull (σ₁.comp ρy₁).r (σ₁.comp ρy₁).f)
      (y.c.pull (σ₂.comp ρy₂).r (σ₂.comp ρy₂).f) :=
    pullTwoCocycle_rel_of_two_refinements hF y.c _ _ _ _
  have p₂ : TwoCocycle.Rel (y.c.pull (σ₂.comp ρy₂).r (σ₂.comp ρy₂).f)
      (z.c.pull (σ₂.comp ρz).r (σ₂.comp ρz).f) :=
    h₂.pull σ₂.r σ₂.f
  exact eqv.trans (eqv.trans p₁ pmid) p₂

theorem coverTwoCocycleAgrees_of_step {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (u v : F.obj T), u * v = v * u)
    {x y : CoverCocycle F (IsOpenCover X)} (hs : CoverCocycle.Step x y) :
    CoverTwoCocycleAgrees x y := by
  cases hs with
  | refine x 𝒱 h𝒱 ρ =>
    exact ⟨𝒱, h𝒱, ρ, Cover.Refines.id 𝒱, (TwoCocycle.equivalence_rel hF).refl _⟩
  | coh 𝒰 h𝒰 c₁ c₂ hrel =>
    exact ⟨𝒰, h𝒰, Cover.Refines.id 𝒰, Cover.Refines.id 𝒰, hrel⟩

theorem coverTwoCocycleAgrees_of_eqvGen {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (u v : F.obj T), u * v = v * u)
    {x y : CoverCocycle F (IsOpenCover X)}
    (hgen : Relation.EqvGen CoverCocycle.Step x y) :
    CoverTwoCocycleAgrees x y := by
  induction hgen with
  | rel _ _ hs => exact coverTwoCocycleAgrees_of_step hF hs
  | refl z => exact coverTwoCocycleAgrees_refl hF z
  | symm _ _ _ ih => exact coverTwoCocycleAgrees_symm hF ih
  | trans _ _ _ _ _ ih₁ ih₂ => exact coverTwoCocycleAgrees_trans hF ih₁ ih₂

/-- **Filtered characterization of equality in `CechH2 F (IsOpenCover X)`** for commutative `F`. -/
theorem cechClass_eq_iff_open {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (u v : F.obj T), u * v = v * u)
    (𝒰₁ : Cover.{0} (⊤ : Opens X)) (h₁ : IsOpenCover X 𝒰₁) (c₁ : TwoCocycle 𝒰₁.obj F)
    (𝒰₂ : Cover.{0} (⊤ : Opens X)) (h₂ : IsOpenCover X 𝒰₂) (c₂ : TwoCocycle 𝒰₂.obj F) :
    cechClass (Cov := IsOpenCover X) 𝒰₁ h₁ c₁ = cechClass 𝒰₂ h₂ c₂ ↔
      ∃ (𝒲 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒲)
        (ρ₁ : 𝒲.Refines 𝒰₁) (ρ₂ : 𝒲.Refines 𝒰₂),
        TwoCocycle.Rel (c₁.pull ρ₁.r ρ₁.f) (c₂.pull ρ₂.r ρ₂.f) := by
  constructor
  · intro heq
    exact coverTwoCocycleAgrees_of_eqvGen hF (Quot.eqvGen_exact heq)
  · rintro ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩
    rw [← cechClass_pull 𝒰₁ 𝒲 h₁ h𝒲 ρ₁ c₁, ← cechClass_pull 𝒰₂ 𝒲 h₂ h𝒲 ρ₂ c₂]
    exact cechClass_eq_of_rel 𝒲 h𝒲 hrel

/-- Product of two `CoverCocycle`s of a commutative presheaf on `Cover.inter`. -/
def mulCoverTwoCocycle {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (u v : F.obj T), u * v = v * u)
    (x y : CoverCocycle F (IsOpenCover X)) : CoverCocycle F (IsOpenCover X) where
  cov := Cover.inter x.cov y.cov
  adm := isOpenCover_inter x.adm y.adm
  c := mulTwoCocycle hF
    (x.c.pull (Cover.interLeft x.cov y.cov).r (Cover.interLeft x.cov y.cov).f)
    (y.c.pull (Cover.interRight x.cov y.cov).r (Cover.interRight x.cov y.cov).f)

instance instOneCechH2Open {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}} :
    One (CechH2 F (IsOpenCover X)) where
  one := cechClass (topOpenCover X) (isOpenCover_topOpenCover X) TwoCocycle.one

theorem cechClass_one_eq_one_open {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰) :
    cechClass (Cov := IsOpenCover X) 𝒰 h𝒰 (TwoCocycle.one : TwoCocycle 𝒰.obj F) = 1 := by
  let ρ : 𝒰.Refines (topOpenCover X) :=
    { r := fun _ => PUnit.unit
      f := fun _ => homOfLE le_top
      w := fun _ => Subsingleton.elim _ _ }
  exact cechClass_one_pull (topOpenCover X) 𝒰 (isOpenCover_topOpenCover X) h𝒰 ρ

/-- **`CommGroup` structure on `CechH2 (contPresheaf X G) (IsOpenCover X)`** for any commutative
topological group `G`. -/
noncomputable instance instCommGroupCechH2Open {G : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] : CommGroup (CechH2 (contPresheaf X G) (IsOpenCover X)) where
  mul := Quot.lift₂
    (fun x y =>
      let m := mulCoverTwoCocycle (contPresheaf_comm (X := X)) x y
      cechClass m.cov m.adm m.c)
    (by
      intro x y₁ y₂ hy
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ :=
        (cechClass_eq_iff_open (contPresheaf_comm (X := X)) y₁.cov y₁.adm y₁.c y₂.cov y₂.adm y₂.c).mp
          (Quot.sound hy)
      rw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
      let 𝒵 := Cover.inter x.cov 𝒲
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter x.adm h𝒲
      let τ₁ : 𝒵.Refines (Cover.inter x.cov y₁.cov) :=
        { r := fun p => (p.1, ρ₁.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₁.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x.cov y₂.cov) :=
        { r := fun p => (p.1, ρ₂.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₂.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact twoCocycleRel_mul (contPresheaf_comm (X := X))
        ((TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).refl
          (x.c.pull (Cover.interLeft x.cov 𝒲).r (Cover.interLeft x.cov 𝒲).f))
        (hrel.pull (Cover.interRight x.cov 𝒲).r (Cover.interRight x.cov 𝒲).f))
    (by
      intro x₁ x₂ y hx
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ :=
        (cechClass_eq_iff_open (contPresheaf_comm (X := X)) x₁.cov x₁.adm x₁.c x₂.cov x₂.adm x₂.c).mp
          (Quot.sound hx)
      rw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
      let 𝒵 := Cover.inter 𝒲 y.cov
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter h𝒲 y.adm
      let τ₁ : 𝒵.Refines (Cover.inter x₁.cov y.cov) :=
        { r := fun p => (ρ₁.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₁.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x₂.cov y.cov) :=
        { r := fun p => (ρ₂.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₂.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact twoCocycleRel_mul (contPresheaf_comm (X := X))
        (hrel.pull (Cover.interLeft 𝒲 y.cov).r (Cover.interLeft 𝒲 y.cov).f)
        ((TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).refl
          (y.c.pull (Cover.interRight 𝒲 y.cov).r (Cover.interRight 𝒲 y.cov).f)))
  inv := Quot.lift
    (fun x => cechClass x.cov x.adm (invTwoCocycle (contPresheaf_comm (X := X)) x.c))
    (by
      intro x y hs
      cases hs with
      | refine x 𝒱 h𝒱 ρ =>
        exact Quot.sound (.refine ⟨x.cov, x.adm, invTwoCocycle (contPresheaf_comm (X := X)) x.c⟩
          𝒱 h𝒱 ρ)
      | coh 𝒰 h𝒰 c₁ c₂ hrel =>
        obtain ⟨α, hα⟩ := hrel
        refine cechClass_eq_of_rel 𝒰 h𝒰 ⟨{
          ev := fun i j _ a b => (α.ev i j a b)⁻¹
          ev_precomp := fun i j _ _ φ a b => by rw [map_inv, α.ev_precomp] }, fun i j k T a b d => ?_⟩
        letI : CommGroup ((contPresheaf X G).obj (op T)) :=
          { (inferInstance : Group _) with mul_comm := contPresheaf_comm _ }
        change (c₂.ev i j k a b d)⁻¹ =
          (c₁.ev i j k a b d)⁻¹ * ((α.ev i j a b)⁻¹ * (α.ev j k b d)⁻¹ * ((α.ev i k a d)⁻¹)⁻¹)
        rw [hα i j k a b d, mul_inv, mul_inv, mul_inv, inv_inv])
  mul_assoc a b d := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    induction d using Quot.ind with | mk z =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let 𝒲 := Cover.inter (Cover.inter x.cov y.cov) z.cov
    have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter (isOpenCover_inter x.adm y.adm) z.adm
    let ρ₂ : 𝒲.Refines (Cover.inter x.cov (Cover.inter y.cov z.cov)) :=
      { r := fun p => (p.1.1, (p.1.2, p.2))
        f := fun _ => homOfLE (le_inf (inf_le_left.trans inf_le_left)
          (le_inf (inf_le_left.trans inf_le_right) inf_le_right))
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, h𝒲, Cover.Refines.id 𝒲, ρ₂, ⟨1, fun i j k T u v w => ?_⟩⟩
    change _ * (_ * _) = ((_ * _) * _) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, mul_assoc]
    rfl
  one_mul a := by
    induction a using Quot.ind with | mk x =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let ρ₁ : x.cov.Refines (Cover.inter (topOpenCover X) x.cov) :=
      { r := fun i => (PUnit.unit, i)
        f := fun _ => homOfLE (le_inf le_top le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨1, fun i j k T u v w => ?_⟩⟩
    change x.c.ev i j k u v w = (1 * x.c.ev i j k _ _ _) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, one_mul]
    rfl
  mul_one a := by
    induction a using Quot.ind with | mk x =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov (topOpenCover X)) :=
      { r := fun i => (i, PUnit.unit)
        f := fun _ => homOfLE (le_inf le_rfl le_top)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨1, fun i j k T u v w => ?_⟩⟩
    change x.c.ev i j k u v w = (x.c.ev i j k _ _ _ * 1) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, mul_one]
    rfl
  inv_mul_cancel a := by
    induction a using Quot.ind with | mk x =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov x.cov) :=
      { r := fun i => (i, i)
        f := fun _ => homOfLE (le_inf le_rfl le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    let ρ₂ : x.cov.Refines (topOpenCover X) :=
      { r := fun _ => PUnit.unit
        f := fun _ => homOfLE le_top
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, ρ₂, ⟨1, fun i j k T u v w => ?_⟩⟩
    change 1 = ((x.c.ev i j k u v w)⁻¹ * x.c.ev i j k u v w) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, inv_mul_cancel]
  mul_comm a b := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let 𝒲 := Cover.inter x.cov y.cov
    let ρ₂ : 𝒲.Refines (Cover.inter y.cov x.cov) :=
      { r := fun p => (p.2, p.1)
        f := fun _ => homOfLE (le_inf inf_le_right inf_le_left)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, isOpenCover_inter x.adm y.adm, Cover.Refines.id 𝒲, ρ₂, ⟨1, fun i j k T u v w => ?_⟩⟩
    change y.c.ev i.2 j.2 k.2 _ _ _ * x.c.ev i.1 j.1 k.1 _ _ _ =
      (x.c.ev i.1 j.1 k.1 _ _ _ * y.c.ev i.2 j.2 k.2 _ _ _) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one]
    exact contPresheaf_comm (op T) _ _

theorem cechClass_mul_same_cover {G : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰)
    (c₁ c₂ : TwoCocycle 𝒰.obj (contPresheaf X G)) :
    cechClass (Cov := IsOpenCover X) 𝒰 h𝒰 (mulTwoCocycle (contPresheaf_comm (X := X)) c₁ c₂) =
      cechClass 𝒰 h𝒰 c₁ * cechClass 𝒰 h𝒰 c₂ := by
  change cechClass 𝒰 h𝒰 _ =
    cechClass (Cover.inter 𝒰 𝒰) (isOpenCover_inter h𝒰 h𝒰) _
  rw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
  let ρ : 𝒰.Refines (Cover.inter 𝒰 𝒰) :=
    { r := fun i => (i, i)
      f := fun _ => homOfLE (le_inf le_rfl le_rfl)
      w := fun _ => Subsingleton.elim _ _ }
  exact ⟨𝒰, h𝒰, Cover.Refines.id 𝒰, ρ,
    (TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).refl _⟩

end OpenColimitGroups

/-! ## §2. Sheaf-Torsor Classification `cechH1EquivSheafTorsor` -/

section SheafTorsorClassification

variable (X : Type) [TopologicalSpace X]
variable (G : Type) [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Shorthand for multiplicative `C(-, G)`-torsor sheaves on `Opens X`. -/
abbrev ContMulSheafTorsor : Type 1 :=
  MulSheafTorsor (Opens.grothendieckTopology X) (contPresheaf X G ⋙ forget GrpCat)

/-- `C(-, G)`-equivariant isomorphism relation on `ContMulSheafTorsor X G` over `⊤ : Opens X`
(recall every `C(-, G)`-equivariant morphism of torsors is an isomorphism by
`StackGerbe.isIso_of_equivariantHom_torsor`). -/
def SheafTorsorIsoRel (P Q : ContMulSheafTorsor X G) : Prop :=
  Nonempty ((equivariantHom P.torsor.action Q.torsor.action).obj (op (⊤ : Opens X)))

theorem sheafTorsorIsoRel_equivalence : Equivalence (SheafTorsorIsoRel X G) where
  refl P := ⟨⟨𝟙 _, id_mem_equivariantHom P.torsor.action (op (⊤ : Opens X))⟩⟩
  symm := fun {P Q} ⟨φ⟩ => by
    haveI : IsIso φ.1 := isIso_of_equivariantHom_torsor (Opens.grothendieckTopology X)
      P.torsor Q.torsor φ
    exact ⟨⟨inv φ.1, inv_mem_equivariantHom φ⟩⟩
  trans := fun ⟨φ⟩ ⟨ψ⟩ => ⟨⟨φ.1 ≫ ψ.1, comp_mem_equivariantHom φ ψ⟩⟩

/-- Setoid of `C(-, G)`-equivariant isomorphism on `ContMulSheafTorsor X G`. -/
def sheafTorsorIsoSetoid : Setoid (ContMulSheafTorsor X G) where
  r := SheafTorsorIsoRel X G
  iseqv := sheafTorsorIsoRel_equivalence X G

/-- **Set of isomorphism classes of `C(-, G)`-torsor sheaves (`SheafTorsorIsoClass X G`).** -/
def SheafTorsorIsoClass : Type 1 :=
  Quotient (sheafTorsorIsoSetoid X G)

variable {X G}

/-- Any natural transformation `η : P.carrier ⟶ Q.carrier` that is sectionwise `C(-, G)`-equivariant
induces `SheafTorsorIsoRel X G P Q`. -/
theorem sheafTorsorIsoRel_of_natTrans {P Q : ContMulSheafTorsor X G}
    (η : P.carrier ⟶ Q.carrier)
    (hη : ∀ (V : Opens X) (a : (contPresheaf X G ⋙ forget GrpCat).obj (op V))
      (p : P.carrier.obj (op V)),
      η.app (op V) (P.torsor.action.smul (op V) a p) =
        Q.torsor.action.smul (op V) a (η.app (op V) p)) :
    SheafTorsorIsoRel X G P Q :=
  ⟨⟨Functor.whiskerLeft (Over.forget (⊤ : Opens X)).op η,
    fun Y a p => hη Y.unop.left a p⟩⟩

/-- Every `P : ContMulSheafTorsor X G` with sections `s` over an open cover `(𝒰, h𝒰)` is
`C(-, G)`-equivariantly isomorphic to `contTorsor h𝒰 (toOneCocycle (transition P s))`. -/
theorem sheafTorsorIsoRel_descent (P : ContMulSheafTorsor X G)
    {𝒰 : Cover.{0} (⊤ : Opens X)} (h𝒰 : IsOpenCover X 𝒰)
    (s : ∀ i : 𝒰.ι, P.carrier.obj (op (𝒰.obj i))) :
    SheafTorsorIsoRel X G P (contTorsor h𝒰 (toOneCocycle (transition P s))) := by
  refine sheafTorsorIsoRel_of_natTrans
    (descentIso P s (isPresheafOfGroups_forget _) (sieve_ofObjects_mem h𝒰)).hom ?_
  intro V a p
  exact descentMap_smul P s (isPresheafOfGroups_forget _) a p

/-- Transition cocycle of the canonical sections `cocycleSection` of `contTorsor h𝒰 γ` recovers `γ`. -/
theorem toOneCocycle_transition_cocycleSection {𝒰 : Cover.{0} (⊤ : Opens X)}
    (h𝒰 : IsOpenCover X 𝒰) (γ : PresheafOfGroups.OneCocycle (contPresheaf X G) 𝒰.obj) :
    toOneCocycle (transition (contTorsor h𝒰 γ) (cocycleSection (ofOneCocycle γ))) = γ := by
  apply oneCocycle_ext'
  ext i j V a b
  exact torsorQuot_eq (contTorsor h𝒰 γ)
    (contTorsor_transition h𝒰 γ i j a b).symm

/-- Given an `A`-equivariant morphism `φ : P|_{⊤} ⟶ Q|_{⊤}` and trivializing sections `(𝒰₁, s₁)` of
`P` and `(𝒰₂, s₂)` of `Q`, their transition cocycles represent the exact same class in `CechH1`. -/
theorem cechH1Class_transition_eq_of_equivariantHom
    {P Q : ContMulSheafTorsor X G}
    (φ : (equivariantHom P.torsor.action Q.torsor.action).obj (op (⊤ : Opens X)))
    {𝒰₁ : Cover.{0} (⊤ : Opens X)} (h₁ : IsOpenCover X 𝒰₁)
    (s₁ : ∀ i : 𝒰₁.ι, P.carrier.obj (op (𝒰₁.obj i)))
    {𝒰₂ : Cover.{0} (⊤ : Opens X)} (h₂ : IsOpenCover X 𝒰₂)
    (s₂ : ∀ j : 𝒰₂.ι, Q.carrier.obj (op (𝒰₂.obj j))) :
    cechH1Class (Cov := IsOpenCover X) 𝒰₁ h₁ (toOneCocycle (transition P s₁)) =
      cechH1Class 𝒰₂ h₂ (toOneCocycle (transition Q s₂)) := by
  rw [cechH1Class_eq_iff]
  let 𝒲 := Cover.inter 𝒰₁ 𝒰₂
  have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter h₁ h₂
  let σ₁ := Cover.interLeft 𝒰₁ 𝒰₂
  let σ₂ := Cover.interRight 𝒰₁ 𝒰₂
  let φV : ∀ V : Opens X, P.carrier.obj (op V) → Q.carrier.obj (op V) := fun V =>
    φ.1.app (op (Over.mk (homOfLE le_top : V ⟶ ⊤)))
  have hφ_nat : ∀ {V' V : Opens X} (k : V' ⟶ V) (p : P.carrier.obj (op V)),
      φV V' (P.carrier.map k.op p) = Q.carrier.map k.op (φV V p) := by
    intro V' V k p
    exact congr_fun (φ.1.naturality (Over.homMk k (Subsingleton.elim _ _) :
      Over.mk (homOfLE le_top : V' ⟶ ⊤) ⟶ Over.mk (homOfLE le_top : V ⟶ ⊤)).op) p
  have hφ_smul : ∀ (V : Opens X) (a : (contPresheaf X G ⋙ forget GrpCat).obj (op V))
      (p : P.carrier.obj (op V)),
      φV V (P.torsor.action.smul (op V) a p) = Q.torsor.action.smul (op V) a (φV V p) :=
    fun V a p => φ.2 (op (Over.mk (homOfLE le_top : V ⟶ ⊤))) a p
  -- Flip symmetry: show `OneCocycleRel (pull σ₂ (transition Q s₂)) (pull σ₁ (transition P s₁))`,
  -- then apply `oneCocycleRel_symm`!
  refine ⟨𝒲, h𝒲, σ₁, σ₂, oneCocycleRel_symm ?_⟩
  let g : ∀ p : 𝒲.ι, (contPresheaf X G).obj (op (𝒲.obj p)) := fun p =>
    torsorQuot Q (Q.carrier.map (σ₂.f p).op (s₂ p.2))
      (φV (𝒲.obj p) (P.carrier.map (σ₁.f p).op (s₁ p.1)))
  refine ⟨g, fun p q T a b => ?_⟩
  -- Need: `(transition P s₁).ev p.1 q.1 (a ≫ σ₁.f p) (b ≫ σ₁.f q) =
  --        a^* (g p) * (transition Q s₂).ev p.2 q.2 (a ≫ σ₂.f p) (b ≫ σ₂.f q) * (b^* (g q))⁻¹`
  -- Wait: check action! Let `u = φV T (P.map (a ≫ σ₁.f p) (s₁ p.1))` and `v = φV T (P.map (b ≫ σ₁.f q) (s₁ q.1))`.
  -- By `transition_spec P s₁` + `hφ_smul`, `Q.smul (trans_P) v = u`!
  -- Also `v = a_Q? No: v = Q.map b (φV (𝒲 q) (P.map (σ₁.f q) (s₁ q.1))) = Q.smul (b^* (g q)) (Q.map (b ≫ σ₂.f q) (s₂ q.2))`!
  -- And `u = Q.smul (a^* (g p)) (Q.map (a ≫ σ₂.f p) (s₂ p.2)) = Q.smul (a^* (g p) * trans_Q) (Q.map (b ≫ σ₂.f q) (s₂ q.2))`!
  -- Comparing actions on `Q.map (b ≫ σ₂.f q) (s₂ q.2)`:
  -- `trans_P * b^* (g q) = a^* (g p) * trans_Q`, so `trans_P = a^* (g p) * trans_Q * (b^* (g q))⁻¹`!
  let baseQ : Q.carrier.obj (op T) := Q.carrier.map (b ≫ σ₂.f q).op (s₂ q.2)
  have hact_eq :
      Q.torsor.action.smul (op T)
        ((pullOneCocycle 𝒰₁.obj σ₁.r σ₁.f (toOneCocycle (transition P s₁))).ev p q a b *
          (contPresheaf X G).map b.op (g q))
        baseQ =
      Q.torsor.action.smul (op T)
        ((contPresheaf X G).map a.op (g p) *
          (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b)
        baseQ := by
    rw [Q.isMulAction.mul_smul, Q.isMulAction.mul_smul]
    -- Simplify `b^* (g q) • baseQ`:
    have hgq : Q.torsor.action.smul (op T) ((contPresheaf X G).map b.op (g q)) baseQ =
        φV T (P.carrier.map (b ≫ σ₁.f q).op (s₁ q.1)) := by
      dsimp only [baseQ]
      rw [op_comp, FunctorToTypes.map_comp_apply]
      erw [← Q.torsor.action.map_smul b.op (g q) (Q.carrier.map (σ₂.f q).op (s₂ q.2))]
      rw [torsorQuot_spec Q, ← hφ_nat b, ← FunctorToTypes.map_comp_apply, ← op_comp]
    -- Simplify `trans_Q • baseQ`:
    have htrQ : Q.torsor.action.smul (op T)
        ((pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b) baseQ =
        Q.carrier.map (a ≫ σ₂.f p).op (s₂ p.2) :=
      transition_spec Q s₂ p.2 q.2 (a ≫ σ₂.f p) (b ≫ σ₂.f q)
    rw [hgq, htrQ, ← hφ_smul T]
    erw [transition_spec P s₁ p.1 q.1 (a ≫ σ₁.f p) (b ≫ σ₁.f q)]
    simp only [op_comp, FunctorToTypes.map_comp_apply]
    erw [← Q.torsor.action.map_smul a.op (g p) (Q.carrier.map (σ₂.f p).op (s₂ p.2))]
    rw [torsorQuot_spec Q, ← hφ_nat a]
  have heq_mul :
      (pullOneCocycle 𝒰₁.obj σ₁.r σ₁.f (toOneCocycle (transition P s₁))).ev p q a b *
        (contPresheaf X G).map b.op (g q) =
      (contPresheaf X G).map a.op (g p) *
        (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b := by
    let rhs := (contPresheaf X G).map a.op (g p) *
      (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b
    have h1 := torsorQuot_eq Q hact_eq
    have h2 : torsorQuot Q baseQ (Q.torsor.action.smul (op T) rhs baseQ) = rhs :=
      torsorQuot_eq Q rfl
    exact h1.symm.trans h2
  exact eq_mul_inv_of_mul_eq heq_mul

/-- Canonical local-section cover of `X` extracted from `P.torsor.locallyNonempty ⊤`. -/
noncomputable def torsorPointCover (P : ContMulSheafTorsor X G) : Cover.{0} (⊤ : Opens X) where
  ι := X
  obj x := (P.torsor.locallyNonempty (⊤ : Opens X) x trivial).choose
  arr _ := homOfLE le_top

theorem isOpenCover_torsorPointCover (P : ContMulSheafTorsor X G) :
    IsOpenCover X (torsorPointCover P) := by
  intro x
  refine ⟨x, ?_⟩
  exact (P.torsor.locallyNonempty (⊤ : Opens X) x trivial).choose_spec.choose_spec.2

/-- Canonical chosen section of `P` over each open `(torsorPointCover P).obj x`. -/
noncomputable def torsorPointSec (P : ContMulSheafTorsor X G) (x : X) :
    P.carrier.obj (op ((torsorPointCover P).obj x)) :=
  (P.torsor.locallyNonempty (⊤ : Opens X) x trivial).choose_spec.choose_spec.1.some

/-- **Exact Bijection `cechH1EquivSheafTorsor` (`Bean qou-bvxd` 4c):**
for any topological space `X` and topological group `G`, the open-cover colimit
`CechH1 (contPresheaf X G) (IsOpenCover X)` is in canonical bijection with isomorphism classes of
multiplicative `C(-, G)`-torsor sheaves `SheafTorsorIsoClass X G`. -/
noncomputable def cechH1EquivSheafTorsor (X : Type) [TopologicalSpace X]
    (G : Type) [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    CechH1 (contPresheaf X G) (IsOpenCover X) ≃ SheafTorsorIsoClass X G where
  toFun := Quot.lift
    (fun x => Quotient.mk (sheafTorsorIsoSetoid X G) (contTorsor x.adm x.c))
    (by
      intro x y hs
      apply Quotient.sound
      cases hs with
      | refine x 𝒱 h𝒱 ρ =>
        let P := contTorsor x.adm x.c
        let s' : ∀ j : 𝒱.ι, P.carrier.obj (op (𝒱.obj j)) := fun j =>
          P.carrier.map (ρ.f j).op (cocycleSection (ofOneCocycle x.c) (ρ.r j))
        have htr_eq : toOneCocycle (transition P s') = pullOneCocycle x.cov.obj ρ.r ρ.f x.c := by
          apply oneCocycle_ext'
          ext j j' V a b
          change (transition P s').ev j j' a b = x.c.ev (ρ.r j) (ρ.r j') (a ≫ ρ.f j) (b ≫ ρ.f j')
          apply torsorQuot_eq P
          dsimp only [s']
          rw [← FunctorToTypes.map_comp_apply, ← FunctorToTypes.map_comp_apply,
            ← op_comp, ← op_comp]
          exact (contTorsor_transition x.adm x.c (ρ.r j) (ρ.r j') (a ≫ ρ.f j) (b ≫ ρ.f j')).symm
        simpa only [htr_eq] using sheafTorsorIsoRel_descent P h𝒱 s'
      | coh 𝒰 h𝒰 c₁ c₂ hrel =>
        obtain ⟨h, hh⟩ := hrel
        let P := contTorsor h𝒰 c₁
        let s' : ∀ i : 𝒰.ι, P.carrier.obj (op (𝒰.obj i)) := fun i =>
          P.torsor.action.smul (op (𝒰.obj i)) (h i) (cocycleSection (ofOneCocycle c₁) i)
        have htr_eq : toOneCocycle (transition P s') = c₂ := by
          apply oneCocycle_ext'
          ext i j V a b
          change (transition P s').ev i j a b = c₂.ev i j a b
          apply torsorQuot_eq P
          dsimp only [s']
          rw [P.torsor.action.map_smul, P.torsor.action.map_smul,
            ← P.isMulAction.mul_smul, hh i j a b]
          have hmul :
              ((contPresheaf X G).map a.op (h i) * c₁.ev i j a b *
                  ((contPresheaf X G).map b.op (h j))⁻¹) *
                (contPresheaf X G).map b.op (h j) =
              (contPresheaf X G).map a.op (h i) * c₁.ev i j a b := by
            group
          erw [hmul]
          rw [P.isMulAction.mul_smul, ← contTorsor_transition h𝒰 c₁ i j a b]
          exact rfl
        simpa only [htr_eq] using sheafTorsorIsoRel_descent P h𝒰 s')
  invFun := Quotient.lift
    (fun P => cechH1Class (torsorPointCover P) (isOpenCover_torsorPointCover P)
      (toOneCocycle (transition P (torsorPointSec P))))
    (by
      rintro P Q ⟨φ⟩
      exact cechH1Class_transition_eq_of_equivariantHom φ
        (isOpenCover_torsorPointCover P) (torsorPointSec P)
        (isOpenCover_torsorPointCover Q) (torsorPointSec Q))
  left_inv := Quot.ind fun x => by
    let P := contTorsor x.adm x.c
    change cechH1Class (torsorPointCover P) (isOpenCover_torsorPointCover P)
      (toOneCocycle (transition P (torsorPointSec P))) = cechH1Class x.cov x.adm x.c
    have hid : (equivariantHom P.torsor.action P.torsor.action).obj (op (⊤ : Opens X)) :=
      ⟨𝟙 _, id_mem_equivariantHom P.torsor.action (op (⊤ : Opens X))⟩
    have heq := cechH1Class_transition_eq_of_equivariantHom hid
      (isOpenCover_torsorPointCover P) (torsorPointSec P)
      x.adm (cocycleSection (ofOneCocycle x.c))
    rwa [toOneCocycle_transition_cocycleSection x.adm x.c] at heq
  right_inv := fun q => Quotient.inductionOn q fun P => by
    symm
    apply Quotient.sound
    exact sheafTorsorIsoRel_descent P (isOpenCover_torsorPointCover P) (torsorPointSec P)

end SheafTorsorClassification

/-! ## §3. Unconditional Paracompact Čech First Chern Homomorphism & Exactness -/

section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]

/-- Well-defined `Ȟ²(X; C(-, ℤ))` class of a `U(1)` 1-cocycle on an open cover of a paracompact
Hausdorff space, extracted from `exists_unique_cechChern`. -/
noncomputable def paracompactCocycleChern (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) 𝒰.obj) :
    CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X) :=
  Classical.choose (exists_unique_cechChern 𝒰 h𝒰 γ)

theorem paracompactCocycleChern_spec {𝒰 : Cover.{0} (⊤ : Opens X)} (h𝒰 : IsOpenCover X 𝒰)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) 𝒰.obj)
    (𝒱 : Cover.{0} (⊤ : Opens X)) (h𝒱 : IsOpenCover X 𝒱) (ρ : 𝒱.Refines 𝒰)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj)
    (hξ : IsRealLift (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) ξ) :
    paracompactCocycleChern X 𝒰 h𝒰 γ = cechChern 𝒱 h𝒱 _ ξ hξ :=
  ((Classical.choose_spec (exists_unique_cechChern 𝒰 h𝒰 γ)).2 𝒱 h𝒱 ρ ξ hξ).symm

theorem exists_lift_for_paracompactCocycleChern {𝒰 : Cover.{0} (⊤ : Opens X)} (h𝒰 : IsOpenCover X 𝒰)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) 𝒰.obj) :
    ∃ (𝒱 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒱) (ρ : 𝒱.Refines 𝒰)
      (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj),
      IsRealLift (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) ξ :=
  (Classical.choose_spec (exists_unique_cechChern 𝒰 h𝒰 γ)).1

theorem paracompactCocycleChern_step
    {x y : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X)}
    (hs : CoverOneCocycle.Step x y) :
    paracompactCocycleChern X x.cov x.adm x.c = paracompactCocycleChern X y.cov y.adm y.c := by
  cases hs with
  | refine x 𝒱 h𝒱 ρ =>
    obtain ⟨𝒲, h𝒲, σ, ξ, hξ⟩ :=
      exists_lift_for_paracompactCocycleChern X h𝒱 (pullOneCocycle x.cov.obj ρ.r ρ.f x.c)
    have hξ_comp : IsRealLift (pullOneCocycle x.cov.obj (σ.comp ρ).r (σ.comp ρ).f x.c) ξ := hξ
    rw [paracompactCocycleChern_spec X x.adm x.c 𝒲 h𝒲 (σ.comp ρ) ξ hξ_comp,
      paracompactCocycleChern_spec X h𝒱 _ 𝒲 h𝒲 σ ξ hξ]
    rfl
  | coh 𝒰 h𝒰 c₁ c₂ hrel =>
    obtain ⟨h, hh⟩ := hrel
    obtain ⟨𝒱, h𝒱, ρ, ξ₁, hξ₁⟩ := exists_lift_for_paracompactCocycleChern X h𝒰 c₁
    let h_pull : ∀ j : 𝒱.ι, (contPresheaf X _root_.Circle).obj (op (𝒱.obj j)) := fun j =>
      (contPresheaf X _root_.Circle).map (ρ.f j).op (h (ρ.r j))
    obtain ⟨N, P, g, s, hN, hs_log⟩ := exists_refinement_gaugeLift (W := 𝒱.obj) h𝒱 h_pull
    let 𝒩 : Cover.{0} (⊤ : Opens X) := ⟨X, N, fun _ => homOfLE le_top⟩
    have h𝒩 : IsOpenCover X 𝒩 := fun x => ⟨x, hN x⟩
    let τ : 𝒩.Refines 𝒱 := ⟨P, g, fun _ => Subsingleton.elim _ _⟩
    let ξ₁' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒩.obj :=
      pullOneCochain 𝒱.obj P g ξ₁
    have hξ₁' : IsRealLift (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₁) ξ₁' :=
      fun p q _ a b => hξ₁ (P p) (P q) (a ≫ g p) (b ≫ g q)
    have hconj : ∀ (p q : 𝒩.ι) ⦃T : Opens X⦄ (a : T ⟶ 𝒩.obj p) (b : T ⟶ 𝒩.obj q),
        (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₂).ev p q a b =
          (expExtension X).π.app (op T) ((contPresheaf X (Multiplicative ℝ)).map a.op (s p)) *
            (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₁).ev p q a b *
            ((expExtension X).π.app (op T)
              ((contPresheaf X (Multiplicative ℝ)).map b.op (s q)))⁻¹ := by
      intro p q T a b
      rw [NatTrans.naturality_apply, NatTrans.naturality_apply, hs_log p, hs_log q]
      dsimp only [h_pull]
      rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
        ← Functor.map_comp, ← Functor.map_comp, ← op_comp, ← op_comp,
        ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
        ← Functor.map_comp, ← Functor.map_comp, ← op_comp, ← op_comp]
      exact hh (ρ.r (P p)) (ρ.r (P q)) ((a ≫ g p) ≫ ρ.f (P p)) ((b ≫ g q) ≫ ρ.f (P q))
    let ξ₂' := conjLift ξ₁' s
    have hξ₂' : IsRealLift (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₂) ξ₂' :=
      isRealLift_conjLift _ ξ₁' hξ₁' s _ hconj
    rw [paracompactCocycleChern_spec X h𝒰 c₁ 𝒩 h𝒩 (τ.comp ρ) ξ₁' hξ₁',
      paracompactCocycleChern_spec X h𝒰 c₂ 𝒩 h𝒩 (τ.comp ρ) ξ₂' hξ₂',
      cechChern_eq_toCech, cechChern_eq_toCech]
    exact congrArg (H2.toCech 𝒩 h𝒩) (chernH2_conj _ ξ₁' hξ₁' s _ hconj ξ₂' hξ₂').symm

/-- **Unconditional Paracompact Čech First Chern Homomorphism (`paracompactCechChernHom`,
Bean `qou-bvxd`):**
on any paracompact Hausdorff space `X`, `exists_unique_cechChern` descends to a group homomorphism
`CechH1 (contPresheaf X Circle) (IsOpenCover X) →* CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)`. -/
noncomputable def paracompactCechChernHom :
    CechH1 (contPresheaf X _root_.Circle) (IsOpenCover X) →*
      CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X) where
  toFun := Quot.lift (fun x => paracompactCocycleChern X x.cov x.adm x.c)
    (fun _ _ hs => paracompactCocycleChern_step X hs)
  map_one' := by
    let 𝒰₀ := topOpenCover X
    have h𝒰₀ : IsOpenCover X 𝒰₀ := isOpenCover_topOpenCover X
    let η₀ : PresheafOfGroups.OneCocycle (contPresheaf X (Multiplicative ℝ)) 𝒰₀.obj :=
      oneOneCocycle 𝒰₀.obj (contPresheaf X (Multiplicative ℝ))
    have hξ₀ : IsRealLift
        (pullOneCocycle 𝒰₀.obj (Cover.Refines.id 𝒰₀).r (Cover.Refines.id 𝒰₀).f
          (oneOneCocycle 𝒰₀.obj (contPresheaf X _root_.Circle)))
        η₀.toOneCochain := fun _ _ _ _ _ => map_one _
    change paracompactCocycleChern X 𝒰₀ h𝒰₀ _ = 1
    rw [paracompactCocycleChern_spec X h𝒰₀ _ 𝒰₀ h𝒰₀ (Cover.Refines.id 𝒰₀) η₀.toOneCochain hξ₀]
    have htriv : cechChern 𝒰₀ h𝒰₀ _ η₀.toOneCochain hξ₀ = cechClass 𝒰₀ h𝒰₀ TwoCocycle.one :=
      (cechChern_eq_one_iff 𝒰₀ h𝒰₀ _ η₀.toOneCochain hξ₀).mpr
        ⟨𝒰₀, h𝒰₀, Cover.Refines.id 𝒰₀, η₀, hξ₀⟩
    rw [htriv]
    exact cechClass_one_eq_one_open 𝒰₀ h𝒰₀
  map_mul' a b := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    obtain ⟨𝒱₁, h₁, ρ₁, ξ₁, hξ₁⟩ := exists_lift_for_paracompactCocycleChern X x.adm x.c
    obtain ⟨𝒱₂, h₂, ρ₂, ξ₂, hξ₂⟩ := exists_lift_for_paracompactCocycleChern X y.adm y.c
    let 𝒲 := Cover.inter 𝒱₁ 𝒱₂
    have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter h₁ h₂
    let σ₁ := Cover.interLeft 𝒱₁ 𝒱₂
    let σ₂ := Cover.interRight 𝒱₁ 𝒱₂
    let m := mulCoverOneCocycle (contPresheaf_comm (X := X)) x y
    let τ : 𝒲.Refines m.cov :=
      { r := fun p => (ρ₁.r p.1, ρ₂.r p.2)
        f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₁.f p.1)) (leOfHom (ρ₂.f p.2)))
        w := fun _ => Subsingleton.elim _ _ }
    let ξ₁_W := pullOneCochain 𝒱₁.obj σ₁.r σ₁.f ξ₁
    let ξ₂_W := pullOneCochain 𝒱₂.obj σ₂.r σ₂.f ξ₂
    have hξ₁_W : IsRealLift (pullOneCocycle x.cov.obj (σ₁.comp ρ₁).r (σ₁.comp ρ₁).f x.c) ξ₁_W :=
      fun p q _ u v => hξ₁ p.1 q.1 (u ≫ σ₁.f p) (v ≫ σ₁.f q)
    have hξ₂_W : IsRealLift (pullOneCocycle y.cov.obj (σ₂.comp ρ₂).r (σ₂.comp ρ₂).f y.c) ξ₂_W :=
      fun p q _ u v => hξ₂ p.2 q.2 (u ≫ σ₂.f p) (v ≫ σ₂.f q)
    have hξ_prod : IsRealLift (pullOneCocycle m.cov.obj τ.r τ.f m.c) (ξ₁_W * ξ₂_W) := by
      intro p q T u v
      change (expExtension X).π.app (op T) (ξ₁_W.ev p q u v * ξ₂_W.ev p q u v) =
        x.c.ev (ρ₁.r p.1) (ρ₁.r q.1) _ _ * y.c.ev (ρ₂.r p.2) (ρ₂.r q.2) _ _
      rw [map_mul]
      exact congrArg₂ (· * ·) (hξ₁_W p q u v) (hξ₂_W p q u v)
    change paracompactCocycleChern X m.cov m.adm m.c =
      paracompactCocycleChern X x.cov x.adm x.c * paracompactCocycleChern X y.cov y.adm y.c
    rw [paracompactCocycleChern_spec X m.adm m.c 𝒲 h𝒲 τ (ξ₁_W * ξ₂_W) hξ_prod,
      paracompactCocycleChern_spec X x.adm x.c 𝒲 h𝒲 (σ₁.comp ρ₁) ξ₁_W hξ₁_W,
      paracompactCocycleChern_spec X y.adm y.c 𝒲 h𝒲 (σ₂.comp ρ₂) ξ₂_W hξ₂_W]
    have hcoc_eq :
        chernCocycle (pullOneCocycle m.cov.obj τ.r τ.f m.c) (ξ₁_W * ξ₂_W) hξ_prod =
          mulTwoCocycle (contPresheaf_comm (X := X))
            (chernCocycle (pullOneCocycle x.cov.obj (σ₁.comp ρ₁).r (σ₁.comp ρ₁).f x.c) ξ₁_W hξ₁_W)
            (chernCocycle (pullOneCocycle y.cov.obj (σ₂.comp ρ₂).r (σ₂.comp ρ₂).f y.c) ξ₂_W hξ₂_W) := by
      apply twoCocycle_ext'
      intro p q k T u v w
      exact chernClass_mul
        (pullOneCocycle x.cov.obj (σ₁.comp ρ₁).r (σ₁.comp ρ₁).f x.c) ξ₁_W hξ₁_W
        (pullOneCocycle y.cov.obj (σ₂.comp ρ₂).r (σ₂.comp ρ₂).f y.c) ξ₂_W hξ₂_W
        p q k u v w
    change cechClass 𝒲 h𝒲 (chernCocycle _ _ _) =
      cechClass 𝒲 h𝒲 (chernCocycle _ _ _) * cechClass 𝒲 h𝒲 (chernCocycle _ _ _)
    rw [hcoc_eq]
    exact cechClass_mul_same_cover 𝒲 h𝒲 _ _

@[simp] theorem paracompactCechChernHom_cechH1Class_of_lift
    {𝒰 : Cover.{0} (⊤ : Opens X)} (h𝒰 : IsOpenCover X 𝒰)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) 𝒰.obj)
    {𝒱 : Cover.{0} (⊤ : Opens X)} (h𝒱 : IsOpenCover X 𝒱) (ρ : 𝒱.Refines 𝒰)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj)
    (hξ : IsRealLift (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) ξ) :
    paracompactCechChernHom X (cechH1Class 𝒰 h𝒰 γ) = cechChern 𝒱 h𝒱 _ ξ hξ :=
  paracompactCocycleChern_spec X h𝒰 γ 𝒱 h𝒱 ρ ξ hξ

/-- **Exactness of `paracompactCechChernHom` (`paracompactCechChernHom_eq_one_iff`, Bean `qou-bvxd`):**
on a paracompact Hausdorff space `X`, a class `z ∈ CechH1 (contPresheaf X Circle) (IsOpenCover X)`
has trivial Čech first Chern class (`paracompactCechChernHom X z = 1`) if and only if `z` lifts to
a class in `CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X)` along `(expExtension X).π`. -/
theorem paracompactCechChernHom_eq_one_iff
    (z : CechH1 (contPresheaf X _root_.Circle) (IsOpenCover X)) :
    paracompactCechChernHom X z = 1 ↔
      ∃ w : CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X),
        CechH1.map (expExtension X).π w = z := by
  induction z using Quot.ind with
  | mk x =>
    obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_lift_for_paracompactCocycleChern X x.adm x.c
    change paracompactCechChernHom X (cechH1Class x.cov x.adm x.c) = 1 ↔
      ∃ w, CechH1.map (expExtension X).π w = cechH1Class x.cov x.adm x.c
    rw [paracompactCechChernHom_cechH1Class_of_lift X x.adm x.c h𝒱 ρ ξ hξ,
      ← cechClass_one_eq_one_open 𝒱 h𝒱,
      cechChern_eq_one_iff 𝒱 h𝒱 _ ξ hξ]
    constructor
    · rintro ⟨𝒲, h𝒲, σ, η, hη⟩
      refine ⟨cechH1Class 𝒲 h𝒲 η, ?_⟩
      rw [CechH1.map_cechH1Class]
      have hmap_eq : mapOneCocycle (expExtension X).π η =
          pullOneCocycle x.cov.obj (σ.comp ρ).r (σ.comp ρ).f x.c := by
        apply oneCocycle_ext'
        ext j j' T a b
        exact hη j j' a b
      rw [hmap_eq]
      exact cechH1Class_pull x.cov 𝒲 x.adm h𝒲 (σ.comp ρ) x.c
    · rintro ⟨w, hw⟩
      induction w using Quot.ind with
      | mk r =>
        rcases r with ⟨𝒰_r, h_r, c_r⟩
        change CechH1.map (expExtension X).π (cechH1Class 𝒰_r h_r c_r) = _ at hw
        rw [CechH1.map_cechH1Class] at hw
        have heq_chern :
            cechChern 𝒱 h𝒱 _ ξ hξ =
              paracompactCechChernHom X
                (cechH1Class 𝒰_r h_r (mapOneCocycle (expExtension X).π c_r)) := by
          rw [← paracompactCechChernHom_cechH1Class_of_lift X x.adm x.c h𝒱 ρ ξ hξ, hw]
        have hr_lift : IsRealLift
            (pullOneCocycle 𝒰_r.obj (Cover.Refines.id 𝒰_r).r (Cover.Refines.id 𝒰_r).f
              (mapOneCocycle (expExtension X).π c_r))
            c_r.toOneCochain := fun _ _ _ _ _ => rfl
        have hr_one :
            paracompactCechChernHom X
              (cechH1Class 𝒰_r h_r (mapOneCocycle (expExtension X).π c_r)) =
            cechClass 𝒱 h𝒱 TwoCocycle.one := by
          rw [paracompactCechChernHom_cechH1Class_of_lift X h_r _ h_r
            (Cover.Refines.id 𝒰_r) c_r.toOneCochain hr_lift]
          have h1 : cechChern 𝒰_r h_r _ c_r.toOneCochain hr_lift =
              cechClass 𝒰_r h_r TwoCocycle.one :=
            (cechChern_eq_one_iff 𝒰_r h_r _ c_r.toOneCochain hr_lift).mpr
              ⟨𝒰_r, h_r, Cover.Refines.id 𝒰_r, c_r, hr_lift⟩
          rw [h1, cechClass_one_eq_one_open 𝒰_r h_r, cechClass_one_eq_one_open 𝒱 h𝒱]
        exact (cechChern_eq_one_iff 𝒱 h𝒱 _ ξ hξ).mp (heq_chern.trans hr_one)

end ParacompactChernHom

end QOU.CentralExtension.Cech
