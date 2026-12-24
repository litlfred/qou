/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.ContinuousUp₂

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `continuous_down₀`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem continuous_down₀ : Continuous fun z : ℝ × EdgeSpace => down₀ z.1 z.2 := by unfold down₀; fun_prop

end EdgeSpace

end

end QOU.TaylorWoodward
