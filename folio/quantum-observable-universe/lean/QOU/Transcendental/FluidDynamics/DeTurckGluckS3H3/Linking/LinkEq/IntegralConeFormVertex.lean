import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.CombVertex
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.IntegralAngCone
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `integral_coneForm_vertex`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `integral_coneForm_vertex`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

section Vertex

variable {a b : ℝ} {γ η : ℝ → S3} {p : S3}

/-- The integral over `ρ` for the cone with vertex `σ p`. -/
lemma integral_coneForm_vertex (σ : ℝ) (c : ℝ × ℝ) :
    ∫ ρ in (0 : ℝ)..1, coneForm (fun s => (γ s).v) (fun t => (η t).v) p.v cA cB cD σ (ρ, c) =
      coneK ((γ c.1).v - σ • p.v) ((η c.2).v - σ • p.v) * -det4 ((γ c.1).v - σ • p.v) ((η c.2).v - σ • p.v)
        (deriv (fun s => (γ s).v) c.1) (deriv (fun t => (η t).v) c.2) := by
  rw [← integral_ang_cone]
  refine intervalIntegral.integral_congr fun ρ _ => ?_
  simp only [coneForm, comb_vertex]
  congr 1
  simp only [comb, cA, cB, cD]; module

end Vertex

end QOU.FluidDynamics.S3
