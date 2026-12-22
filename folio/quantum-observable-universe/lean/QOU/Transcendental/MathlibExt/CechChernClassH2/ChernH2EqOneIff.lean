import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 2 of 11: `chernH2_eq_one_iff`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chernH2_eq_one_iff
-/

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- **`[c₁] = 1` iff `γ` has a global real logarithm**: `γ = exp(iη)` for a real
1-**cocycle** `η` on the cover. -/
theorem chernH2_eq_one_iff :
    chernH2 γ ξ hξ = 1 ↔
      ∃ η : PresheafOfGroups.OneCocycle (contPresheaf X (Multiplicative ℝ)) U,
        IsRealLift γ η.toOneCochain := by
  rw [exists_realCocycle_iff γ ξ hξ]
  exact TwoCocycle.class_eq_one_iff contPresheaf_comm _

end Cech

end CentralExtension
