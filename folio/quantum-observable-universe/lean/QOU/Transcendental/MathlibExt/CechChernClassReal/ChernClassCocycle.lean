import QOU.Transcendental.MathlibExt.CechChernClassReal.ChernClassFormula

/-!
# `CechChernClassReal`, step 7 of 13: `chernClass_cocycle`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 chernClass_cocycle
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension
namespace Cech
variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}
variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- `c₁` is a Čech 2-cocycle. -/
theorem chernClass_cocycle (i j k l : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j)
    (c : T ⟶ U k) (d : T ⟶ U l) :
    (chernClass γ ξ hξ).ev i j k a b c * (chernClass γ ξ hξ).ev i k l a c d =
      (chernClass γ ξ hξ).ev j k l b c d * (chernClass γ ξ hξ).ev i j l a b d :=
  (expExtension X).obstruction_cocycle γ ξ hξ i j k l a b c d

end Cech
end CentralExtension
