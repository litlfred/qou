/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.SingleEq

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `half_nonneg`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem half_nonneg (H : y ∈ tetDom) : 0 ≤ Real.sinh ((y.1 + y.2.2.1 - y.2.2.2.1) / 2) * Real.sinh ((y.2.2.1 + y.2.2.2.1 - y.1) / 2) ∧
    0 ≤ Real.sinh ((y.1 + y.2.2.2.1 + y.2.2.1) / 2) * Real.sinh ((y.1 + y.2.2.2.1 - y.2.2.1) / 2) := by
  have t := triangle_of_triDet H.1.1 H.1.2.2.1 H.1.2.2.2.1 H.2.1.1
  have := H.1.1; have := H.1.2.2.1; have := H.1.2.2.2.1
  constructor <;> exact mul_nonneg (Real.sinh_nonneg_iff.2 (by linarith)) (Real.sinh_nonneg_iff.2 (by linarith))

end EdgeSpace

end

end QOU.TaylorWoodward
