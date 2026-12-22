import QOU.Transcendental.MathlibExt.CechChernClassH2.ChernClassConj
import QOU.Transcendental.MathlibExt.CechChernClassH2

/-!
# `CechChernClassH2`, step 6 of 11: `chernH2_conj`

Split from `QOU.Transcendental.MathlibExt.CechChernClassH2` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chernH2_conj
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

include hγ' in
/-- **Gauge invariance of `[c₁]`**: cohomologous `U(1)`-cocycles, related by a
0-cochain with a real lift, have the same Chern class in `H²`. -/
theorem chernH2_conj (ξ'' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ'' : IsRealLift γ' ξ'') :
    chernH2 γ' ξ'' hξ'' = chernH2 γ ξ hξ := by
  rw [chernH2_indep_lift γ' (conjLift ξ s) (isRealLift_conjLift γ ξ hξ s γ' hγ') ξ'' hξ'']
  refine Quot.sound ⟨1, fun i j k T a b d => ?_⟩
  change (chernClass γ ξ hξ).ev i j k a b d =
    (chernClass γ' (conjLift ξ s) (isRealLift_conjLift γ ξ hξ s γ' hγ')).ev i j k a b d * _
  rw [chernClass_conj γ ξ hξ s γ' hγ']
  simp

end Cech

end CentralExtension
