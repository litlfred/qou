import QOU.Transcendental.MathlibExt.CechChernClassH2.ChernH2Mul
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 4 of 11: `isRealLift_conjLift`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isRealLift_conjLift
-/

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

variable (s : ∀ i, (contPresheaf X (Multiplicative ℝ)).obj (op (U i)))

variable (γ' : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (hγ' : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
    γ'.ev i j a b = (expExtension X).π.app (op T)
        ((contPresheaf X (Multiplicative ℝ)).map a.op (s i)) * γ.ev i j a b *
      ((expExtension X).π.app (op T) ((contPresheaf X (Multiplicative ℝ)).map b.op (s j)))⁻¹)

include hγ' hξ in
/-- The conjugated lift is a real lift of the conjugated cocycle. -/
theorem isRealLift_conjLift : IsRealLift γ' (conjLift ξ s) := by
  intro i j T a b
  simp only [conjLift, map_mul, map_inv, hξ i j a b, hγ' i j a b]

end Cech

end CentralExtension
