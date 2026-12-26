/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexRelations.TriSecond

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex: `tri_first`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

variable {h : ℝ}

theorem tri_first (hh : 0 < h) (p q r : ℕ) : tri (Real.exp h + (Real.exp h)⁻¹) (p + 1) q r *
    qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 2) =
      tri (Real.exp h + (Real.exp h)⁻¹) p q r * qInt (Real.exp h + (Real.exp h)⁻¹) (p + 1) := by
  have := tri_second hh q p r
  unfold tri at this ⊢
  rw [show p + 1 + q + r + 1 = q + (p + 1) + r + 1 by ring, show p + q + r + 1 = q + p + r + 1 by ring,
    show p + q + r + 2 = q + p + r + 2 by ring]
  linear_combination this

end

end QOU.TaylorWoodward
