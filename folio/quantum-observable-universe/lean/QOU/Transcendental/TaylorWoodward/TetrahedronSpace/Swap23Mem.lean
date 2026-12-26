/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.Swap01Mem

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `swap23_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem swap23_mem (h : y ∈ tetDom) : swap23 y ∈ tetDom := by
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, g⟩ := h
  refine ⟨⟨e1, e2, e5, e6, e3, e4⟩, ⟨?_, ?_, ?_, ?_⟩, by rw [gram_swap23]; exact g⟩ <;> simp only [swap23]
  · exact t2
  · exact t1
  · rwa [triDet_comm']
  · rwa [triDet_comm']

end EdgeSpace

end

end QOU.TaylorWoodward
