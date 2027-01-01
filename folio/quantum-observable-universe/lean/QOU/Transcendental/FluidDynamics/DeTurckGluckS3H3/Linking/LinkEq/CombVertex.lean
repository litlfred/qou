import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `comb_vertex`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `comb_vertex`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

section Vertex

variable {a b : ℝ} {γ η : ℝ → S3} {p : S3}

lemma comb_vertex (σ ρ s t : ℝ) : comb (fun s => (γ s).v) (fun t => (η t).v) p.v cA.f cB.f cD.f σ ρ s t =
    ρ • ((γ s).v - σ • p.v) - (1 - ρ) • ((η t).v - σ • p.v) := by simp only [comb, cA, cB, cD]; module

end Vertex

end QOU.FluidDynamics.S3
