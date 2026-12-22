import QOU.Transcendental.MathlibExt.CechChernClassReal.LocalRootLift
import QOU.Transcendental.MathlibExt.CechChernClassReal

/-!
# `CechChernClassReal`, Kummer step 3 of 7: `kummer_obstruction`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which this chain follows. Names and namespaces are unchanged.

Archimedean step: T3 kummer_obstruction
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

/-- **Kummer relation (cochain level).** The `μₙ`-obstruction of `γ` for the local
`n`-th roots `exp(iξ/n)` is the reduction mod `n` of the Chern cochain:
`obstrₙ(γ) = κ ∘ c₁(γ)`, with `κ(k) = exp(2πik/n)`. -/
theorem kummer_obstruction (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j)
    (c : T ⟶ U k) :
    ((kummerExtension n X).obstruction γ (localRoot n ξ) (localRoot_lift n γ ξ hξ)).ev
        i j k a b c =
      (postcomp X (kappa n) (continuous_kappa n)).app _ ((chernClass γ ξ hξ).ev i j k a b c) :=
  (expExtension X).obstruction_map γ ξ hξ (kummerExtension n X)
    (postcomp X (kappa n) (continuous_kappa n)) (postcomp X (rootHom n) (continuous_rootHom n))
    (fun _ _ => rfl) γ (localRoot_lift n γ ξ hξ) i j k a b c

end Cech

end CentralExtension
