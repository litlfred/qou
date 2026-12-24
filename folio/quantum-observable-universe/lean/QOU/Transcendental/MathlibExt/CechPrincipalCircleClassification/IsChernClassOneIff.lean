import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.IsChernClassHom
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

/-!
# `CechPrincipalCircleClassification`, step 9 of 9: `isChernClass_one_iff`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isChernClass_one_iff
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech


section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]


/-- **Exactness of the paracompact Čech first Chern class**: a class `z ∈ Ȟ¹(X; U(1))` has trivial
Chern class if and only if it lifts along `(expExtension X).π` to `Ȟ¹(X; ℝ)`. -/
theorem isChernClass_one_iff
    (z : CechH1 (contPresheaf X _root_.Circle) (IsOpenCover X)) :
    IsChernClass X z 1 ↔
      ∃ w : CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X),
        CechH1.map (expExtension X).π w = z := by
  induction z using Quot.ind with
  | mk x =>
    obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X x
    constructor
    · intro h
      have h1 : cechChern 𝒱 h𝒱 _ ξ hξ = cechClass 𝒱 h𝒱 TwoCocycle.one :=
        (h 𝒱 h𝒱 ρ ξ hξ).symm.trans (cechClass_one_eq_one_open 𝒱 h𝒱).symm
      obtain ⟨𝒲, h𝒲, σ, η, hη⟩ := (cechChern_eq_one_iff 𝒱 h𝒱 _ ξ hξ).mp h1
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
        have hr_lift : IsRealLift
            (pullOneCocycle 𝒰_r.obj (Cover.Refines.id 𝒰_r).r (Cover.Refines.id 𝒰_r).f
              (mapOneCocycle (expExtension X).π c_r))
            c_r.toOneCochain := fun _ _ _ _ _ => rfl
        have h1 : cechChern 𝒰_r h_r _ c_r.toOneCochain hr_lift =
            cechClass 𝒰_r h_r TwoCocycle.one :=
          (cechChern_eq_one_iff 𝒰_r h_r _ c_r.toOneCochain hr_lift).mpr
            ⟨𝒰_r, h_r, Cover.Refines.id 𝒰_r, c_r, hr_lift⟩
        have hr : IsChernClass X (cechH1Class 𝒰_r h_r (mapOneCocycle (expExtension X).π c_r)) 1 :=
          isChernOf_of_lift X ⟨𝒰_r, h_r, mapOneCocycle (expExtension X).π c_r⟩ h_r
            (Cover.Refines.id 𝒰_r) c_r.toOneCochain hr_lift
            ((h1.trans (cechClass_one_eq_one_open 𝒰_r h_r)).symm)
        rw [hw] at hr
        exact hr


end ParacompactChernHom
end CentralExtension.Cech
