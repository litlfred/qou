/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.LimitDown

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `up₀_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem up₀_pos (H : y ∈ tetDom) : 0 < up₀ 0 y := by
  have := triangle_of_triDet H.1.2.1 H.1.2.2.2.1 H.1.2.2.2.2.2 H.2.1.2.2.2
  have := H.1.2.1
  refine mul_pos (Real.sqrt_pos.2 (mul_pos ?_ ?_)) (Real.sinh_pos_iff.2 H.1.1) <;> exact Real.sinh_pos_iff.2 (by linarith)

end EdgeSpace

end

end QOU.TaylorWoodward
