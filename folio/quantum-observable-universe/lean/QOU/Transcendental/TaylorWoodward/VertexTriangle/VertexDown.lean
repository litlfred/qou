/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.VertexUp

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `vertex_down`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

/-- the relation for two labels moving in opposite ways -/
theorem vertex_down (T : Triangle p q r t₁ t₂ t₃) (ψ : ℝ) :
    Real.sin (r / 2) * Real.cos ψ =
      Real.sin (p / 2) * Real.cos (q / 2) * Real.cos (ψ + (-t₁ + t₂ - t₃) / 2) +
        Real.cos (p / 2) * Real.sin (q / 2) * Real.cos (ψ + (t₁ + t₂ - t₃) / 2) := by
  have d1 := T.delambre₂
  have d3 := T.delambre₄
  have s := Real.sin_sq_add_cos_sq ((t₂ - t₃) / 2)
  rw [show (p - q) / 2 = p / 2 - q / 2 by ring, Real.sin_sub] at d3
  rw [show (p + q) / 2 = p / 2 + q / 2 by ring, Real.sin_add] at d1
  rw [show ψ + (-t₁ + t₂ - t₃) / 2 = (ψ + (t₂ - t₃) / 2) - t₁ / 2 by ring,
    show ψ + (t₁ + t₂ - t₃) / 2 = (ψ + (t₂ - t₃) / 2) + t₁ / 2 by ring, Real.cos_sub, Real.cos_add (ψ + _) (t₁ / 2),
    Real.cos_add, Real.sin_add]
  linear_combination (Real.cos ψ * Real.cos ((t₂ - t₃) / 2) - Real.sin ψ * Real.sin ((t₂ - t₃) / 2)) * d1 +
    (Real.sin ψ * Real.cos ((t₂ - t₃) / 2) + Real.cos ψ * Real.sin ((t₂ - t₃) / 2)) * d3 - Real.sin (r / 2) * Real.cos ψ * s

end MathlibExt.Spherical
