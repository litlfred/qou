/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.ContinuousOnRightEdge

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `right_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

theorem right_mem {q : ℝ × ℝ × ℝ × ℝ × ℝ} (h : Faces q) : ((rightEdge q, q) : EdgeSpace) ∈ tetDom := by
  obtain ⟨c, p⟩ := cosh_rightEdge h
  have s : 0 < Real.sinh q.1 ^ 2 := pow_pos (Real.sinh_pos_iff.2 h.1.1) 2
  refine mem_of_faces p h (pos_of_mul_pos_right (a := Real.sinh q.1 ^ 2) ?_ s.le)
  rw [jacobi_opposite, c, sub_self]
  obtain ⟨⟨h1, h2, h3, h4, h5⟩, ⟨h6, h7, h8⟩, ⟨h9, h10, h11⟩⟩ := h
  have := mul_pos (triDet_pos h1 h2 h4 h6 h7 h8) (triDet_pos h1 h3 h5 h9 h10 h11)
  linarith

end EdgeSpace

end

end QOU.TaylorWoodward
