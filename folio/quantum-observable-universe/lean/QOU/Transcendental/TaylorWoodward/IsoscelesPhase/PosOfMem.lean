/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.ThIso

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `pos_of_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem pos_of_mem (h : toEdge y ∈ tetDom) : Pos y := by
  refine ⟨⟨h.1.1, h.1.2.1, h.1.2.2.1, h.1.2.2.2.2.1⟩, ?_⟩
  have t := h.2.1.1
  simp only [toEdge, triDet_iso] at t
  exact pos_of_mul_pos_right t (cosh_sub_pos h.1.1).le

end IsoSpace

end

end QOU.TaylorWoodward
