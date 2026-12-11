import QOU.Core.Cech.OpenCover
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra

/-!
# The filtered colimit over open covers: equality of classes and the unit and product of cocycles

Over open covers of a space `X`, two cocycles of a presheaf of groups on `Opens X` define the
same class in `CechH1`/`CechH2` exactly when they become cohomologous on a common open
refinement (`cechH1Class_eq_iff`, `cechClass_eq_iff_open`), the trivial cocycle gives the unit
class, and for a commutative presheaf the cocycle product on `Cover.inter` is compatible with the
refinement relation. The cohomology groups themselves (which use the presheaf of continuous
functions) stay in the source module.

Extracted from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` by the
per-theorem transcendental strangler (owner 2026-12-04, issue #11909). Names and namespace
(`CentralExtension.Cech`) are unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe

namespace CentralExtension.Cech

section OpenColimitAlgebra

variable {X : Type} [TopologicalSpace X]

theorem isOpenCover_topOpenCover (X : Type) [TopologicalSpace X] :
    IsOpenCover X (topOpenCover X) :=
  fun _ => ⟨PUnit.unit, trivial⟩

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

/-- Product of two `CoverOneCocycle`s of a commutative presheaf on `Cover.inter`. -/
def mulCoverOneCocycle {F : (Opens X)ᵒᵖ ⥤ GrpCat.{0}}
    (hF : ∀ T (x y : F.obj T), x * y = y * x)
    (x y : CoverOneCocycle F (IsOpenCover X)) : CoverOneCocycle F (IsOpenCover X) where
  cov := Cover.inter x.cov y.cov
  adm := isOpenCover_inter x.adm y.adm
  c := mulOneCocycle hF
    (pullOneCocycle x.cov.obj (Cover.interLeft x.cov y.cov).r (Cover.interLeft x.cov y.cov).f x.c)
    (pullOneCocycle y.cov.obj (Cover.interRight x.cov y.cov).r (Cover.interRight x.cov y.cov).f y.c)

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

end OpenColimitAlgebra

end CentralExtension.Cech
