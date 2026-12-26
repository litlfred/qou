/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.CoshSubPos

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `mem_iff`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem mem_iff (h : Pos y) : toEdge y ∈ tetDom ↔ y ∈ isoDom := by
  have c := cosh_sub_pos h.1.1
  have key : angleTop 0 (toEdge y) ^ 2 < faceProd (toEdge y) ↔ iN 0 y ^ 2 < iD y := by
    rw [num_iso, dd_iso, mul_pow]; exact mul_lt_mul_iff_right₀ (by positivity)
  constructor
  · intro H
    have q := key.1 (tetDom_subset H).2.2.2
    exact ⟨(sq_nonneg _).trans_lt q, q⟩
  · intro H
    have u := pos_of_mul_pos_right (show 0 < (2 * Real.cosh y.2.2.1 ^ 2 - 1 - Real.cosh y.1) * (2 * Real.cosh y.2.2.2 ^ 2 - 1 - Real.cosh y.1)
      from H.1) h.2.le
    refine mem_tetDom ⟨h.1.1, h.1.2.1, h.1.2.2.1, h.1.2.2.1, h.1.2.2.2, h.1.2.2.2⟩ ⟨h.1.1, ?_, ?_, key.2 H.2⟩
    · simp only [toEdge, triDet_iso]; exact mul_pos c h.2
    · simp only [toEdge, triDet_iso]; exact mul_pos c u

end IsoSpace

end

end QOU.TaylorWoodward
