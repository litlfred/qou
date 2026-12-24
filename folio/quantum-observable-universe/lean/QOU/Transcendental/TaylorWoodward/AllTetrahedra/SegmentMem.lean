/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.FacesOfMem

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `segment_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

/-- the segment to the right-angled tetrahedron -/
theorem segment_mem {y : EdgeSpace} (h : y ∈ tetDom) : ∀ t ∈ uIcc (rightEdge y.2) y.1, ((t, y.2) : EdgeSpace) ∈ tetDom := by
  intro t ht
  have F := faces_of_mem h
  obtain ⟨c, p⟩ := cosh_rightEdge F
  have s : 0 < Real.sinh y.2.1 ^ 2 := pow_pos (Real.sinh_pos_iff.2 F.1.1) 2
  have t0 : 0 < t := lt_of_lt_of_le (lt_min p h.1.1) ht.1
  refine mem_of_faces t0 F (pos_of_mul_pos_right (a := Real.sinh y.2.1 ^ 2) ?_ s.le)
  have j := jacobi_opposite y.1 y.2
  have g : 0 < Real.sinh y.2.1 ^ 2 * gram (y.1, y.2) := mul_pos s h.2.2
  rw [jacobi_opposite]
  have mono : ∀ {u v : ℝ}, 0 < u → u ≤ v → Real.sinh y.2.1 ^ 2 * Real.cosh u ≤ Real.sinh y.2.1 ^ 2 * Real.cosh v := fun u0 uv =>
    mul_le_mul_of_nonneg_left (Real.cosh_le_cosh.2 (by rwa [abs_of_pos u0, abs_of_pos (u0.trans_le uv)])) s.le
  have k : (Real.sinh y.2.1 ^ 2 * Real.cosh t - kk y.2) ^ 2 ≤ (Real.sinh y.2.1 ^ 2 * Real.cosh y.1 - kk y.2) ^ 2 := by
    rcases le_total (rightEdge y.2) y.1 with o | o
    · rw [uIcc_of_le o] at ht
      have a := mono p ht.1
      have b := mono t0 ht.2
      rw [c] at a
      exact pow_le_pow_left₀ (by linarith) (by linarith) 2
    · rw [uIcc_of_ge o] at ht
      have a := mono h.1.1 ht.1
      have b := mono t0 ht.2
      rw [c] at b
      nlinarith
  linarith

end EdgeSpace

end

end QOU.TaylorWoodward
