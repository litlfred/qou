/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.Swap23Mem

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `mem_tetDom`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the faces at the other edge are positive as soon as the two faces at `01` are -/
theorem mem_tetDom (e : 0 < y.1 ∧ 0 < y.2.1 ∧ 0 < y.2.2.1 ∧ 0 < y.2.2.2.1 ∧ 0 < y.2.2.2.2.1 ∧ 0 < y.2.2.2.2.2)
    (h : y ∈ edgeDom) : y ∈ tetDom := by
  have g := (mem_dom_iff h.1 h.2.1 h.2.2.1).1 h
  obtain ⟨e1, e2, e3, e4, e5, e6⟩ := e
  have t1 := h.2.1
  refine ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, h.2.2.1, ?_, ?_⟩, g⟩
  · have j := jacobi (swap12 y)
    rw [gram_swap12] at j
    simp only [faceProd, swap12] at j
    have p : 0 < triDet y.2.2.1 y.1 y.2.2.2.1 * triDet y.2.2.1 y.2.2.2.2.1 y.2.1 := by
      rw [j]; exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (pow_pos (Real.sinh_pos_iff.2 e3) 2) g)
    have := pos_of_mul_pos_right p (by rw [triDet_comm]; exact t1.le)
    rwa [triDet_comm', triDet_comm] at this
  · have j := jacobi (swap12 (swap01 y))
    rw [gram_swap12, gram_swap01] at j
    simp only [faceProd, swap12, swap01] at j
    have p : 0 < triDet y.2.2.2.1 y.1 y.2.2.1 * triDet y.2.2.2.1 y.2.2.2.2.2 y.2.1 := by
      rw [j]; exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (pow_pos (Real.sinh_pos_iff.2 e4) 2) g)
    have := pos_of_mul_pos_right p (by rw [triDet_comm, triDet_comm']; exact t1.le)
    rwa [triDet_comm', triDet_comm] at this

end EdgeSpace

end

end QOU.TaylorWoodward
