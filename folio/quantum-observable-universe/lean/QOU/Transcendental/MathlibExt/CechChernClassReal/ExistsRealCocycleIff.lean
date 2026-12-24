import QOU.Transcendental.MathlibExt.CechChernClassReal.ChernClassMulLift

/-!
# `CechChernClassReal`, step 12 of 13: `exists_realCocycle_iff`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 exists_realCocycle_iff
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

/-- **`c₁` is the obstruction to a global real logarithm**: `γ` lifts to a
1-cocycle of continuous real functions (`exp(iη) = γ`, `η` a cocycle) iff `c₁`
is the coboundary of an integer 1-cochain. -/
theorem exists_realCocycle_iff :
    (∃ η : PresheafOfGroups.OneCocycle (contPresheaf X (Multiplicative ℝ)) U,
        IsRealLift γ η.toOneCochain) ↔
      PresheafCentralExtension.IsCoboundary (chernClass γ ξ hξ) :=
  (expExtension X).exists_lift_iff γ ξ hξ

end Cech

end CentralExtension
