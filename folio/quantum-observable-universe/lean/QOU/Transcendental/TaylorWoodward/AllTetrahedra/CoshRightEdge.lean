/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.KkGt

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `cosh_rightEdge`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

theorem cosh_rightEdge {q : ℝ × ℝ × ℝ × ℝ × ℝ} (h : Faces q) :
    Real.sinh q.1 ^ 2 * Real.cosh (rightEdge q) = kk q ∧ 0 < rightEdge q := by
  have s : 0 < Real.sinh q.1 ^ 2 := pow_pos (Real.sinh_pos_iff.2 h.1.1) 2
  have k := kk_gt h
  have o : 1 < kk q / Real.sinh q.1 ^ 2 := (one_lt_div s).2 k
  have o2 : 0 < (kk q / Real.sinh q.1 ^ 2) ^ 2 - 1 := by nlinarith
  constructor
  · rw [rightEdge, Real.cosh_arsinh, Real.sq_sqrt o2.le, add_sub_cancel, Real.sqrt_sq (by linarith), mul_div_cancel₀ _ s.ne']
  · exact Real.arsinh_pos_iff.2 (Real.sqrt_pos.2 o2)

end EdgeSpace

end

end QOU.TaylorWoodward
