/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.ContinuousDown₁

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `continuous_down₂`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem continuous_down₂ : Continuous fun z : ℝ × EdgeSpace => down₂ z.1 z.2 := by unfold down₂; fun_prop

end EdgeSpace

end

end QOU.TaylorWoodward
