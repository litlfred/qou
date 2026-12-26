/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.SqrtTwo

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `sqrt_four`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

theorem sqrt_four {c₁ c₂ c₃ c₄ s : ℝ} (hs : 0 ≤ s) :
    √(c₁ * c₂ * c₃ * c₄) * s ^ 2 = √((c₁ * s) * (c₂ * s) * (c₃ * s) * (c₄ * s)) := by
  rw [show (c₁ * s) * (c₂ * s) * (c₃ * s) * (c₄ * s) = c₁ * c₂ * c₃ * c₄ * (s ^ 2) ^ 2 by ring,
    Real.sqrt_mul' _ (sq_nonneg _), Real.sqrt_sq (sq_nonneg s)]

end

end QOU.TaylorWoodward
