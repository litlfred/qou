import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsNthRootOfDvd
import QOU.Transcendental.MathlibExt.CechChernClassReal

/-!
# `CechChernClassReal`, Kummer step 6 of 7: `kappa_kappaSection`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which this chain follows. Names and namespaces are unchanged.

Archimedean step: T3 kappa_kappaSection
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension

namespace Cech

variable (n : ℕ)

variable (X : Type) [TopologicalSpace X]

variable [NeZero n]

variable {X} {I : Type} {U : I → Opens X}
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

theorem kappa_kappaSection (z : rootsOfUnityCircle n) : kappa n (kappaSection n z) = z :=
  Function.surjInv_eq _ z

end Cech

end CentralExtension
