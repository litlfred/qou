/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.ValDown

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `lead_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

/-! ### The limits -/

namespace EdgeSpace

variable {y : EdgeSpace}

theorem lead_pos (H : y ∈ tetDom) : 0 < √(Real.sinh y.2.2.2.1 * Real.sinh y.2.2.2.2.2) * Real.sinh y.1 :=
  mul_pos (Real.sqrt_pos.2 (mul_pos (Real.sinh_pos_iff.2 H.1.2.2.2.1) (Real.sinh_pos_iff.2 H.1.2.2.2.2.2))) (Real.sinh_pos_iff.2 H.1.1)

end EdgeSpace

end

end QOU.TaylorWoodward
