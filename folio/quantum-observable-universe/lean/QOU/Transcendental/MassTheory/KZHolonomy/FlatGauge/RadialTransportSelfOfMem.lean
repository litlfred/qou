import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.FlatCocycleP

/-!
# `FlatGauge`, step 1 of 3: `radialTransport_self_of_mem`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FlatGauge.lean`.

Archimedean step: T1 radialTransport_self_of_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set Metric _root_.MathlibExt

variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  {ω₁ ω₂ : E → E →L[ℝ] A} {ω₁' ω₂' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}

theorem radialTransport_self_of_mem {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A}
    (hD : IsOpen D) (hfl : IsFlatOn ω ω' D) (y : D) : radialTransport ω y.1 y.1 = 1 := by
  have hu := isUnit_radialTransport_of_convex (convex_ball y.1 (ballRadius hD y))
    (hfl.mono' (ball_subset hD y)) (mem_ball_self (ballRadius_pos hD y))
    (mem_ball_self (ballRadius_pos hD y))
  have h := congrArg (fun u : Aˣᵐᵒᵖ => (u.unop : A)) ((flatCocycle hD hfl).P_self y)
  simpa [flatCocycle_P, radialUnit_val hu] using h

end KZHolonomy
