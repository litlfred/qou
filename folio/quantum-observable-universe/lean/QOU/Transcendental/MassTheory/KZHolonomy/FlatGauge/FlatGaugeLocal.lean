import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.IsUnitFlatGauge
import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.SegPathMem

/-!
# `FlatGauge`, step 3 of 4: `flatGauge_local`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 flatGauge_local
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false


namespace KZHolonomy

open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  {ω₁ ω₂ : E → E →L[ℝ] A} {ω₁' ω₂' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}
variable (hD : IsOpen D) (h₁ : IsFlatOn ω₁ ω₁' D) (h₂ : IsFlatOn ω₂ ω₂' D)
  [PathConnectedSpace D] (x₀ : D) (c : Aˣᵐᵒᵖ)
variable {hD h₁ h₂ x₀ c}


/-- **Local formula**: on the cocycle ball of `y`,
`g(z) = Φ₂_y(z) · g(y) · Φ₁_y(z)⁻¹` with `Φᵢ_y` radial transport out of `y`. -/
theorem flatGauge_local (hc : LocalCocycle.ConjMonodromy (flatCocycle hD h₁) (flatCocycle hD h₂) x₀ c)
    (y : D) {z : E} (hz : z ∈ ball y.1 (ballRadius hD y)) :
    flatGauge hD h₁ h₂ x₀ c z =
      radialTransport ω₂ y.1 z * flatGauge hD h₁ h₂ x₀ c y.1 *
        Ring.inverse (radialTransport ω₁ y.1 z) := by
  have hzD := ball_subset hD y hz
  have hm : ∀ t, segPath hD y z hz t ∈ (flatCocycle hD h₁).U y := segPath_mem hD y z hz
  have hm' : ∀ t, segPath hD y z hz t ∈ (flatCocycle hD h₂).U y := segPath_mem hD y z hz
  have hl := LocalCocycle.gauge_local hc (segPath hD y z hz) hm hm'
  have hy : y.1 ∈ ball y.1 (ballRadius hD y) := mem_ball_self (ballRadius_pos hD y)
  have u₁ := isUnit_radialTransport_of_convex (convex_ball y.1 _) (h₁.mono' (ball_subset hD y))
    hy hz
  have u₂ := isUnit_radialTransport_of_convex (convex_ball y.1 _) (h₂.mono' (ball_subset hD y))
    hy hz
  have := congrArg (fun u : Aˣᵐᵒᵖ => (u.unop : A)) hl
  simp only [MulOpposite.unop_mul, MulOpposite.unop_inv, Units.val_mul] at this
  rw [flatGauge_of_mem hzD, flatGauge_of_mem y.2, this, flatCocycle_P, flatCocycle_P,
    mul_assoc, ← Ring.inverse_unit]
  rw [radialUnit_val u₂, radialUnit_val u₁]


end KZHolonomy
