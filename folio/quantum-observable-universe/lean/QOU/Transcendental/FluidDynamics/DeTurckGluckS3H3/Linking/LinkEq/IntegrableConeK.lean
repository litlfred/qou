import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.CombNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.IntegrableRho
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.IntegralConeFormVertex
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `integrable_coneK`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `integrable_coneK`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

section Vertex

variable {a b : ℝ} {γ η : ℝ → S3} {p : S3}

/-- The integrand of `link_eq` is integrable. -/
lemma integrable_coneK (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)
    (hpγ : ∀ s ∈ Icc 0 a, γ s ≠ p) (hpη : ∀ t ∈ Icc 0 b, η t ≠ p) :
    IntegrableOn (fun c => coneK (γ c.1).v (η c.2).v *
      -det4 (γ c.1).v (η c.2).v (deriv (fun s => (γ s).v) c.1) (deriv (fun t => (η t).v) c.2)) (Ioc 0 a ×ˢ Ioc 0 b) := by
  have h := integrable_rho (integrable_coneForm hγ.closed4 hη.closed4 (comb_ne hd hpγ hpη) (σ := 0) ⟨le_rfl, zero_le_one⟩)
  simpa only [integral_coneForm_vertex, zero_smul, sub_zero] using h

end Vertex

end QOU.FluidDynamics.S3
