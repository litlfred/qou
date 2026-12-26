/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexRelations.StarCore

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex: `tri_move`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

variable {h : ℝ}

theorem tri_move (h : ℝ) (p q r : ℕ) : tri (Real.exp h + (Real.exp h)⁻¹) p q (r + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (p + 1) =
    tri (Real.exp h + (Real.exp h)⁻¹) (p + 1) q r * qInt (Real.exp h + (Real.exp h)⁻¹) (r + 1) := by
  unfold tri
  rw [show p + q + (r + 1) + 1 = p + 1 + q + r + 1 by ring, qFact_succ _ p, qFact_succ _ r]; ring

end

end QOU.TaylorWoodward
