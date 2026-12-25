/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.LeadPos

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `pair_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem pair_eq {u v X B D : ℝ} (hX : 0 < X) (hB : 0 < B) (hD : 0 < D) (hu : 0 ≤ u) :
    √(u / (X * B)) * √(v / (X * D)) * (√(B * D) * X) = √(u * v) := by
  have e : √(B * D) * X = √(B * D * X ^ 2) := by rw [Real.sqrt_mul' _ (sq_nonneg X), Real.sqrt_sq hX.le]
  rw [e, ← Real.sqrt_mul (by positivity), ← Real.sqrt_mul' _ (by positivity)]
  congr 1; field_simp

end EdgeSpace

end

end QOU.TaylorWoodward
