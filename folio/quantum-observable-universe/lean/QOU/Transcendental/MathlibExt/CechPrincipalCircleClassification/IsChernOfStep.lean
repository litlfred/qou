import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.IsChernOfOfLift
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

/-!
# `CechPrincipalCircleClassification`, step 7 of 9: `isChernOf_step`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isChernOf_step
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech


section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]


/-- **The Chern class is invariant under the colimit steps** (refinement and gauge change). -/
theorem isChernOf_step
    {x y : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X)}
    (hs : CoverOneCocycle.Step x y)
    {c d : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)}
    (hc : IsChernOf X x c) (hd : IsChernOf X y d) : c = d := by
  cases hs with
  | refine x 𝒱 h𝒱 ρ =>
    obtain ⟨𝒲, h𝒲, σ, ξ, hξ⟩ := exists_realLift X ⟨𝒱, h𝒱, pullOneCocycle x.cov.obj ρ.r ρ.f x.c⟩
    have hξ_comp : IsRealLift (pullOneCocycle x.cov.obj (σ.comp ρ).r (σ.comp ρ).f x.c) ξ := hξ
    rw [hc 𝒲 h𝒲 (σ.comp ρ) ξ hξ_comp, hd 𝒲 h𝒲 σ ξ hξ]
    rfl
  | coh 𝒰 h𝒰 c₁ c₂ hrel =>
    obtain ⟨h, hh⟩ := hrel
    obtain ⟨𝒱, h𝒱, ρ, ξ₁, hξ₁⟩ := exists_realLift X ⟨𝒰, h𝒰, c₁⟩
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
    rw [hc 𝒩 h𝒩 (τ.comp ρ) ξ₁' hξ₁', hd 𝒩 h𝒩 (τ.comp ρ) ξ₂' hξ₂',
      cechChern_eq_toCech, cechChern_eq_toCech]
    exact (congrArg (H2.toCech 𝒩 h𝒩) (chernH2_conj _ ξ₁' hξ₁' s _ hconj ξ₂' hξ₂')).symm

/-- **`c` is the Čech first Chern class of the class `z ∈ Ȟ¹(X; U(1))`**: the relation
`IsChernOf` descends to the colimit, because it is invariant under the colimit steps. -/
def IsChernClass (z : CechH1 (contPresheaf X _root_.Circle) (IsOpenCover X))
    (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)) : Prop :=
  Quot.lift (fun x => IsChernOf X x c) (fun x y hs => by
    obtain ⟨cx, -, hcx⟩ := exists_unique_cechChern x.cov x.adm x.c
    obtain ⟨cy, -, hcy⟩ := exists_unique_cechChern y.cov y.adm y.c
    have hx : IsChernOf X x cx := fun 𝒱 h𝒱 ρ ξ hξ => (hcx 𝒱 h𝒱 ρ ξ hξ).symm
    have hy : IsChernOf X y cy := fun 𝒱 h𝒱 ρ ξ hξ => (hcy 𝒱 h𝒱 ρ ξ hξ).symm
    have hxy : cx = cy := isChernOf_step X hs hx hy
    refine propext ⟨fun h => ?_, fun h => ?_⟩
    · obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X x
      have : c = cx := (h 𝒱 h𝒱 ρ ξ hξ).trans (hx 𝒱 h𝒱 ρ ξ hξ).symm
      rw [this, hxy]; exact hy
    · obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X y
      have : c = cy := (h 𝒱 h𝒱 ρ ξ hξ).trans (hy 𝒱 h𝒱 ρ ξ hξ).symm
      rw [this, ← hxy]; exact hx) z


end ParacompactChernHom
end CentralExtension.Cech
