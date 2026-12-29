import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsRefinementGaugeLift
import QOU.Transcendental.MathlibExt.CechChernClassH2
import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff
import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.ExistsRefinementIsRealLift

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechChernRefinementIndep`, step 4 of 5: `cechChern_indep_refinement`

Split from `QOU.Transcendental.MathlibExt.CechChernRefinementIndep` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cechChern_indep_refinement
-/


open CategoryTheory Opposite TopologicalSpace Filter Topology CentralExtension.CechGerbe

namespace CentralExtension


namespace Cech

variable {X : Type} [TopologicalSpace X]

section Indep

variable (𝒰 : Cover.{0} (⊤ : Opens X))
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) 𝒰.obj)


/-- **`c₁` does not depend on the refinement.** Two open refinements of `𝒰`,
each with a local real lift of the pulled-back cocycle, give the same class in
`Ȟ²(X; C(-,ℤ))`. -/
theorem cechChern_indep_refinement
    (𝒱₁ : Cover.{0} (⊤ : Opens X)) (h₁ : IsOpenCover X 𝒱₁) (ρ₁ : 𝒱₁.Refines 𝒰)
    (ξ₁ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱₁.obj)
    (hξ₁ : IsRealLift (pullOneCocycle 𝒰.obj ρ₁.r ρ₁.f γ) ξ₁)
    (𝒱₂ : Cover.{0} (⊤ : Opens X)) (h₂ : IsOpenCover X 𝒱₂) (ρ₂ : 𝒱₂.Refines 𝒰)
    (ξ₂ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱₂.obj)
    (hξ₂ : IsRealLift (pullOneCocycle 𝒰.obj ρ₂.r ρ₂.f γ) ξ₂) :
    cechChern 𝒱₁ h₁ _ ξ₁ hξ₁ = cechChern 𝒱₂ h₂ _ ξ₂ hξ₂ := by
  -- Step 1: the common refinement.
  let 𝒲 := Cover.inter 𝒱₁ 𝒱₂
  have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter h₁ h₂
  let σ₁ := Cover.interLeft 𝒱₁ 𝒱₂
  let σ₂ := Cover.interRight 𝒱₁ 𝒱₂
  rw [← cechChern_pull 𝒱₁ h₁ _ ξ₁ hξ₁ 𝒲 h𝒲 σ₁, ← cechChern_pull 𝒱₂ h₂ _ ξ₂ hξ₂ 𝒲 h𝒲 σ₂]
  -- Step 3: refine so that the gauge has real logarithms.
  let R₁ : 𝒲.ι → 𝒰.ι := fun p => ρ₁.r (σ₁.r p)
  let R₂ : 𝒲.ι → 𝒰.ι := fun p => ρ₂.r (σ₂.r p)
  let F₁ : ∀ p, 𝒲.obj p ⟶ 𝒰.obj (R₁ p) := fun p => σ₁.f p ≫ ρ₁.f (σ₁.r p)
  let F₂ : ∀ p, 𝒲.obj p ⟶ 𝒰.obj (R₂ p) := fun p => σ₂.f p ≫ ρ₂.f (σ₂.r p)
  obtain ⟨N, P, g, s, hN, hs⟩ :=
    exists_refinement_gaugeLift (W := 𝒲.obj) h𝒲 (gauge γ R₁ R₂ F₁ F₂)
  let 𝒩 : Cover.{0} (⊤ : Opens X) := ⟨X, N, fun _ => homOfLE le_top⟩
  have h𝒩 : IsOpenCover X 𝒩 := fun x => ⟨x, hN x⟩
  let τ : 𝒩.Refines 𝒲 := ⟨P, g, fun _ => Subsingleton.elim _ _⟩
  rw [← cechChern_pull 𝒲 h𝒲 _ _ _ 𝒩 h𝒩 τ, ← cechChern_pull 𝒲 h𝒲 _ _ _ 𝒩 h𝒩 τ]
  -- Step 4: gauge invariance on `𝒩`.
  rw [cechChern_eq_toCech, cechChern_eq_toCech]
  refine congrArg (H2.toCech 𝒩 h𝒩) (chernH2_conj _ _ _ s _ ?_ _ _).symm
  intro x y T a b
  rw [NatTrans.naturality_apply, NatTrans.naturality_apply, hs x, hs y,
    ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply, ← Functor.map_comp,
    ← Functor.map_comp, ← op_comp, ← op_comp]
  exact pull_gauge γ R₁ R₂ F₁ F₂ (P x) (P y) (a ≫ g x) (b ≫ g y)

end Indep


end Cech
end CentralExtension
