import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq.CombVertex
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `comb_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `comb_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

section Vertex

variable {a b : ℝ} {γ η : ℝ → S3} {p : S3}

/-- The rays from `σ p` do not meet the second curve. -/
lemma comb_ne (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) (hpγ : ∀ s ∈ Icc 0 a, γ s ≠ p) (hpη : ∀ t ∈ Icc 0 b, η t ≠ p) :
    ∀ σ ∈ Icc (0 : ℝ) 1, ∀ ρ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b,
      comb (fun s => (γ s).v) (fun t => (η t).v) p.v cA.f cB.f cD.f σ ρ s t ≠ 0 := fun σ hσ ρ hρ s hs t ht => by
  rw [comb_vertex]
  exact ray_ne (dot4_v (γ s)) (dot4_v (η t)) (dot4_v p) (v_ne (hd s hs t ht)) (v_ne (hpγ s hs)) (v_ne (hpη t ht)) hσ hρ

end Vertex

end QOU.FluidDynamics.S3
