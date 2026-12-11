import QOU.Transcendental.MathlibExt.CechChernClassReal.ChernClassCocycle

/-!
# `CechChernClassReal`, step 8 of 13: `chernClass_lift_change`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 chernClass_lift_change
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

/-- `c₁` does not depend on the real lift, up to the coboundary of an integer
1-cochain. -/
theorem chernClass_lift_change
    (ξ' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ' : IsRealLift γ ξ') :
    ∃ t : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U,
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernClass γ ξ' hξ').ev i j k a b c =
          (chernClass γ ξ hξ).ev i j k a b c *
            (t.ev i j a b * t.ev j k b c * (t.ev i k a c)⁻¹) :=
  (expExtension X).obstruction_lift_change γ ξ hξ ξ' hξ'

end Cech
end CentralExtension
