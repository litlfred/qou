import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.CechChernIndepRefinement
import QOU.Transcendental.MathlibExt.CechChernClassH2
import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff
import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.ExistsRefinementIsRealLift

/-!
# `CechChernRefinementIndep`, step 5 of 5: `exists_unique_cechChern`

Split from `QOU.Transcendental.MathlibExt.CechChernRefinementIndep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_unique_cechChern
-/


open CategoryTheory Opposite TopologicalSpace Filter Topology CentralExtension.CechGerbe

namespace CentralExtension


namespace Cech

variable {X : Type} [TopologicalSpace X]


/-! ### `c₁` of every cocycle, on a paracompact Hausdorff space -/

/-- **`c₁` is a well-defined invariant of every `U(1)`-cocycle.** On a
paracompact Hausdorff space, for a `U(1)`-cocycle `γ` on an open cover `𝒰`
there is a class `c ∈ Ȟ²(X; C(-,ℤ))` computed by **every** open refinement
carrying a real lift, and at least one such refinement exists. -/
theorem exists_unique_cechChern [ParacompactSpace X] [T2Space X]
    (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) 𝒰.obj) :
    ∃ c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X),
      (∃ (𝒱 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒱) (ρ : 𝒱.Refines 𝒰)
        (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj),
          IsRealLift (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) ξ) ∧
      ∀ (𝒱 : Cover.{0} (⊤ : Opens X)) (h𝒱 : IsOpenCover X 𝒱) (ρ : 𝒱.Refines 𝒰)
        (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj)
        (hξ : IsRealLift (pullOneCocycle 𝒰.obj ρ.r ρ.f γ) ξ),
        cechChern 𝒱 h𝒱 _ ξ hξ = c := by
  obtain ⟨V, r, f, hV, ξ, hξ⟩ := exists_refinement_isRealLift h𝒰 γ
  let 𝒱 : Cover.{0} (⊤ : Opens X) := ⟨X, V, fun _ => homOfLE le_top⟩
  have h𝒱 : IsOpenCover X 𝒱 := fun x => ⟨x, hV x⟩
  let ρ : 𝒱.Refines 𝒰 := ⟨r, f, fun _ => Subsingleton.elim _ _⟩
  refine ⟨cechChern 𝒱 h𝒱 _ ξ hξ, ⟨𝒱, h𝒱, ρ, ξ, hξ⟩, ?_⟩
  intro 𝒱' h𝒱' ρ' ξ' hξ'
  exact cechChern_indep_refinement 𝒰 γ 𝒱' h𝒱' ρ' ξ' hξ' 𝒱 h𝒱 ρ ξ hξ


end Cech
end CentralExtension
