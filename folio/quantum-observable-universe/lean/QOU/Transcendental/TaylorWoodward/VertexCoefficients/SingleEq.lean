/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.PairEq

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `single_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem single_eq {u X B D : ℝ} (hB : 0 < B) (hD : 0 < D) :
    √(u / (B * D)) * (√(B * D) * X) = √u * X := by
  rw [← mul_assoc, ← Real.sqrt_mul' _ (by positivity), div_mul_cancel₀ _ (by positivity)]

end EdgeSpace

end

end QOU.TaylorWoodward
