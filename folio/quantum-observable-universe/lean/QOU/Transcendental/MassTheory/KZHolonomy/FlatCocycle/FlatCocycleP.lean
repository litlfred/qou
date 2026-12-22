import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.BallSubset
import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle

/-!
# `FlatCocycle`, step 1 of 1: `flatCocycle_P`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 flatCocycle_P
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace KZHolonomy
open Set Metric _root_.MathlibExt

variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]

variable {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}

theorem flatCocycle_P (hD : IsOpen D) (hfl : IsFlatOn ω ω' D) (x y : D) :
    (flatCocycle hD hfl).P x y = radialUnit ω x.1 y.1 := rfl

end KZHolonomy
