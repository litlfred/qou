import QOU.Transcendental.MathlibExt.CechChernClassH2.ChernH2EqOneIff
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 3 of 11: `chernH2_mul`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chernH2_mul
-/

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- **Additivity of `[c₁]`**: for any real lift `ζ` of `γγ'`, the Chern cocycle
of `γγ'` is cohomologous to the product of the Chern cocycles. -/
theorem chernH2_mul (γ' : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
    (ξ' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ' : IsRealLift γ' ξ')
    (ζ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hζ : IsRealLift (mulOneCocycle (contPresheaf_comm) γ γ') ζ) :
    ∃ t : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U,
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernCocycle _ ζ hζ).ev i j k a b c =
          (chernCocycle γ ξ hξ).ev i j k a b c * (chernCocycle γ' ξ' hξ').ev i j k a b c *
            (t.ev i j a b * t.ev j k b c * (t.ev i k a c)⁻¹) :=
  chernClass_mul_lift γ ξ hξ γ' ξ' hξ' ζ hζ

end Cech

end CentralExtension
