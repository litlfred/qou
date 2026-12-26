/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.ContinuousUp₁

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `continuous_up₂`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem continuous_up₂ : Continuous fun z : ℝ × EdgeSpace => up₂ z.1 z.2 := by unfold up₂; fun_prop

end EdgeSpace

end

end QOU.TaylorWoodward
