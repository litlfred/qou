/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.NeZeroOfTriDet

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `absE_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace EdgeSpace

theorem absE_mem {y : EdgeSpace} (h : y ∈ edgeDom) : absE y ∈ tetDom := by
  have a0 := ne_zero_of_triDet h.2.1
  have b0 := ne_zero_of_triDet (by have := h.2.1; rwa [triDet_comm'] at this)
  have c0 := ne_zero_of_triDet h.2.2.1
  have d0 := ne_zero_of_triDet (by have := h.2.2.1; rwa [triDet_comm'] at this)
  have f0 : y.2.1 ≠ 0 := by
    intro f0
    have g := (mem_dom_iff h.1 h.2.1 h.2.2.1).1 h
    have j := jacobi (swap12 y)
    rw [gram_swap12] at j
    simp only [faceProd, swap12] at j
    have p : 0 < triDet y.2.2.1 y.1 y.2.2.2.1 * triDet y.2.2.1 y.2.2.2.2.1 y.2.1 := by
      rw [j]; exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (by have := Real.sinh_ne_zero.2 a0; positivity) g)
    have q := pos_of_mul_pos_right p (by rw [triDet_comm]; exact h.2.1.le)
    exact ne_zero_of_triDet (by rwa [triDet_comm'] at q) f0
  exact mem_tetDom ⟨h.1, abs_pos.2 f0, abs_pos.2 a0, abs_pos.2 b0, abs_pos.2 c0, abs_pos.2 d0⟩ (absE_dom h)

end EdgeSpace

end

end QOU.TaylorWoodward
