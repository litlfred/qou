import QOU.Core.Cech.ColimitH1

/-!
# Cocycle algebra over the open sets of a space

The cover-free algebra of 1- and 2-cocycles of a presheaf of groups on `Opens X`: the
trivial one-set cover, the trivial 1-cocycle and its gauge-invariance under two
refinements, and the inverse and product of cocycles of a commutative presheaf with the
compatibility of the product with the gauge relations. `Opens X` is used only as a thin
category; nothing here uses a point of `X`, a limit, a norm or a continuous map.

Extracted from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` by the
per-theorem transcendental strangler (owner 2026-12-04, issue #11909). Names and
namespace (`CentralExtension.Cech`) are unchanged. The declarations that name
`IsOpenCover`, `contPresheaf` or the colimit group structures stay in the source file.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe

namespace CentralExtension.Cech

section OpenCocycleAlgebra

variable {X : Type} [TopologicalSpace X]

/-- Trivial one-set cover `{⊤}` of `⊤ : Opens X`. -/
def topOpenCover (X : Type) [TopologicalSpace X] : Cover.{0} (⊤ : Opens X) where
  ι := PUnit
  obj _ := ⊤
  arr _ := 𝟙 ⊤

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

end OpenCocycleAlgebra

end CentralExtension.Cech
