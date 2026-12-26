/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.Swap12Mem

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `swap01_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem swap01_mem (h : y ∈ tetDom) : swap01 y ∈ tetDom := by
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, g⟩ := h
  refine ⟨⟨e1, e2, e4, e3, e6, e5⟩, ⟨?_, ?_, ?_, ?_⟩, by rw [gram_swap01]; exact g⟩ <;> simp only [swap01]
  · rwa [triDet_comm']
  · rwa [triDet_comm']
  · exact t4
  · exact t3

end EdgeSpace

end

end QOU.TaylorWoodward
