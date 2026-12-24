/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexRelations.TriMove

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex: `tri_second`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

variable {h : ℝ}

theorem tri_second (hh : 0 < h) (p q r : ℕ) : tri (Real.exp h + (Real.exp h)⁻¹) p (q + 1) r *
    qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 2) =
      tri (Real.exp h + (Real.exp h)⁻¹) p q r * qInt (Real.exp h + (Real.exp h)⁻¹) (q + 1) := by
  unfold tri
  have h1 := (qInt_qFact_pos hh (p + q + r + 1)).1.ne'
  have h2 := (qInt_qFact_pos hh (p + q + r + 1)).2.ne'
  rw [show p + (q + 1) + r + 1 = p + q + r + 1 + 1 by ring, qFact_succ _ (p + q + r + 1), qFact_succ _ q]
  rw [show p + q + r + 2 = p + q + r + 1 + 1 by ring]
  generalize Real.exp h + (Real.exp h)⁻¹ = δ at *
  field_simp

end

end QOU.TaylorWoodward
