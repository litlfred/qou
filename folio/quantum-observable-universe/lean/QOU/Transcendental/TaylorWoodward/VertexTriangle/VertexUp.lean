/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.Link

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `vertex_up`
-/

namespace MathlibExt.Spherical

variable {p q r t₁ t₂ t₃ : ℝ}

/-- the relation for two labels moving the same way -/
theorem vertex_up (T : Triangle p q r t₁ t₂ t₃) (ψ : ℝ) :
    Real.cos (r / 2) * Real.cos ψ =
      Real.sin (p / 2) * Real.sin (q / 2) * Real.cos (ψ + (-t₁ + t₂ + t₃) / 2) -
        Real.cos (p / 2) * Real.cos (q / 2) * Real.cos (ψ + (t₁ + t₂ + t₃) / 2) := by
  have d1 := T.delambre₁
  have d3 := T.delambre₃
  have s := Real.sin_sq_add_cos_sq ((t₂ + t₃) / 2)
  rw [show (p - q) / 2 = p / 2 - q / 2 by ring, Real.cos_sub] at d1
  rw [show (p + q) / 2 = p / 2 + q / 2 by ring, Real.cos_add] at d3
  rw [show ψ + (-t₁ + t₂ + t₃) / 2 = (ψ + (t₂ + t₃) / 2) - t₁ / 2 by ring,
    show ψ + (t₁ + t₂ + t₃) / 2 = (ψ + (t₂ + t₃) / 2) + t₁ / 2 by ring, Real.cos_sub, Real.cos_add (ψ + _) (t₁ / 2),
    Real.cos_add, Real.sin_add]
  linear_combination (Real.sin ψ * Real.cos ((t₂ + t₃) / 2) + Real.cos ψ * Real.sin ((t₂ + t₃) / 2)) * d1 +
    (Real.cos ψ * Real.cos ((t₂ + t₃) / 2) - Real.sin ψ * Real.sin ((t₂ + t₃) / 2)) * d3 - Real.cos (r / 2) * Real.cos ψ * s

end MathlibExt.Spherical
