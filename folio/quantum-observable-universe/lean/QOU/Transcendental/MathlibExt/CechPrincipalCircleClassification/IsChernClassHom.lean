import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.IsChernOfStep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

/-!
# `CechPrincipalCircleClassification`, step 8 of 9: `isChernClass_hom`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isChernClass_hom
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech


section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]


/-- **The paracompact Čech first Chern class is a group homomorphism `Ȟ¹(X; U(1)) → Ȟ²(X; ℤ)`**,
stated as a relation: every class has exactly one Chern class, the unit class has Chern class
`1`, and Chern classes multiply. -/
theorem isChernClass_hom :
    (∀ z, ∃! c, IsChernClass X z c) ∧ IsChernClass X 1 1 ∧
      ∀ z w c d, IsChernClass X z c → IsChernClass X w d → IsChernClass X (z * w) (c * d) := by
  refine ⟨fun z => ?_, ?_, fun z w c d => ?_⟩
  · induction z using Quot.ind with
    | mk x =>
      obtain ⟨c, -, hc⟩ := exists_unique_cechChern x.cov x.adm x.c
      obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X x
      refine ⟨c, fun 𝒲 h𝒲 σ η hη => (hc 𝒲 h𝒲 σ η hη).symm, fun d hd => ?_⟩
      exact (hd 𝒱 h𝒱 ρ ξ hξ).trans (hc 𝒱 h𝒱 ρ ξ hξ)
  · let 𝒰₀ := topOpenCover X
    have h𝒰₀ : IsOpenCover X 𝒰₀ := isOpenCover_topOpenCover X
    let η₀ : PresheafOfGroups.OneCocycle (contPresheaf X (Multiplicative ℝ)) 𝒰₀.obj :=
      oneOneCocycle 𝒰₀.obj (contPresheaf X (Multiplicative ℝ))
    have hξ₀ : IsRealLift
        (pullOneCocycle 𝒰₀.obj (Cover.Refines.id 𝒰₀).r (Cover.Refines.id 𝒰₀).f
          (oneOneCocycle 𝒰₀.obj (contPresheaf X _root_.Circle)))
        η₀.toOneCochain := fun _ _ _ _ _ => map_one _
    have htriv : cechChern 𝒰₀ h𝒰₀ _ η₀.toOneCochain hξ₀ = cechClass 𝒰₀ h𝒰₀ TwoCocycle.one :=
      (cechChern_eq_one_iff 𝒰₀ h𝒰₀ _ η₀.toOneCochain hξ₀).mpr
        ⟨𝒰₀, h𝒰₀, Cover.Refines.id 𝒰₀, η₀, hξ₀⟩
    exact isChernOf_of_lift X ⟨𝒰₀, h𝒰₀, oneOneCocycle 𝒰₀.obj (contPresheaf X _root_.Circle)⟩
      h𝒰₀ (Cover.Refines.id 𝒰₀) η₀.toOneCochain hξ₀
      (htriv.trans (cechClass_one_eq_one_open 𝒰₀ h𝒰₀)).symm
  · induction z using Quot.ind with | mk x =>
    induction w using Quot.ind with | mk y =>
    intro hc hd
    obtain ⟨𝒱₁, h₁, ρ₁, ξ₁, hξ₁⟩ := exists_realLift X x
    obtain ⟨𝒱₂, h₂, ρ₂, ξ₂, hξ₂⟩ := exists_realLift X y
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
    refine isChernOf_of_lift X m h𝒲 τ (ξ₁_W * ξ₂_W) hξ_prod ?_
    rw [hc 𝒲 h𝒲 (σ₁.comp ρ₁) ξ₁_W hξ₁_W, hd 𝒲 h𝒲 (σ₂.comp ρ₂) ξ₂_W hξ₂_W]
    change cechClass 𝒲 h𝒲 (chernCocycle _ _ _) * cechClass 𝒲 h𝒲 (chernCocycle _ _ _) =
      cechClass 𝒲 h𝒲 (chernCocycle _ _ _)
    rw [hcoc_eq]
    exact (cechClass_mul_same_cover 𝒲 h𝒲 _ _).symm


end ParacompactChernHom
end CentralExtension.Cech
