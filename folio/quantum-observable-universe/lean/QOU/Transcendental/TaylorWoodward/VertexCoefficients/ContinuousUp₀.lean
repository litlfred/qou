/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.Down₀Pos

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `continuous_up₀`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem continuous_up₀ : Continuous fun z : ℝ × EdgeSpace => up₀ z.1 z.2 := by unfold up₀; fun_prop

end EdgeSpace

end

end QOU.TaylorWoodward
