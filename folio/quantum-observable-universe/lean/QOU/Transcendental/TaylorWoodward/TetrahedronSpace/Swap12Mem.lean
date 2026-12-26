/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.TetDomSubset

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `swap12_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem swap12_mem (h : y ∈ tetDom) : swap12 y ∈ tetDom := by
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, g⟩ := h
  refine ⟨⟨e3, e6, e1, e4, e5, e2⟩, ⟨?_, ?_, ?_, ?_⟩, by rw [gram_swap12]; exact g⟩ <;> simp only [swap12]
  · rwa [triDet_comm]
  · rwa [triDet_comm', triDet_comm]
  · rwa [triDet_comm, triDet_comm']
  · rwa [triDet_comm', triDet_comm, triDet_comm']

end EdgeSpace

end

end QOU.TaylorWoodward
