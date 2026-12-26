/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronLengths
import QOU.Transcendental.TaylorWoodward.LabelSpace

set_option autoImplicit false

/-!
# Moving the first label

If the error is small at two neighbouring values of the first label it is small along a whole segment of
nondegenerate tetrahedra (`edge_move`).
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

/-- a positive face determinant gives the strict triangle inequalities -/
theorem triangle_of_triDet {x a b : ℝ} (hx : 0 < x) (ha : 0 < a) (hb : 0 < b) (h : 0 < triDet x a b) :
    x < a + b ∧ a < x + b ∧ b < x + a := by
  rw [triDet_eq] at h
  have s0 : 0 < Real.sinh ((x + a + b) / 2) := Real.sinh_pos_iff.2 (by linarith)
  have p := pos_of_mul_pos_left (show 0 < 4 * ((Real.sinh ((x + a - b) / 2) * Real.sinh ((x + b - a) / 2)) *
    Real.sinh ((a + b - x) / 2)) * Real.sinh ((x + a + b) / 2) by linarith) s0.le
  refine ⟨?_, ?_, ?_⟩ <;> by_contra q <;> push_neg at q
  · have q1 : Real.sinh ((a + b - x) / 2) ≤ 0 := Real.sinh_nonpos_iff.2 (by linarith)
    have q2 : 0 < Real.sinh ((x + a - b) / 2) := Real.sinh_pos_iff.2 (by linarith)
    have q3 : 0 < Real.sinh ((x + b - a) / 2) := Real.sinh_pos_iff.2 (by linarith)
    nlinarith [mul_pos q2 q3]
  · have q1 : Real.sinh ((x + b - a) / 2) ≤ 0 := Real.sinh_nonpos_iff.2 (by linarith)
    have q2 : 0 < Real.sinh ((x + a - b) / 2) := Real.sinh_pos_iff.2 (by linarith)
    have q3 : 0 < Real.sinh ((a + b - x) / 2) := Real.sinh_pos_iff.2 (by linarith)
    nlinarith [mul_pos q2 q3]
  · have q1 : Real.sinh ((x + a - b) / 2) ≤ 0 := Real.sinh_nonpos_iff.2 (by linarith)
    have q2 : 0 < Real.sinh ((x + b - a) / 2) := Real.sinh_pos_iff.2 (by linarith)
    have q3 : 0 < Real.sinh ((a + b - x) / 2) := Real.sinh_pos_iff.2 (by linarith)
    nlinarith [mul_pos q2 q3]

end

end QOU.TaylorWoodward
