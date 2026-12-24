/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.RightMem

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `faces_of_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

namespace EdgeSpace

theorem faces_of_mem {y : EdgeSpace} (h : y ∈ tetDom) : Faces y.2 := by
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, ⟨t1, t2, t3, t4⟩, g⟩ := h
  exact ⟨⟨e2, e3, e4, e5, e6⟩, triangle_of_triDet e2 e3 e5 t3, triangle_of_triDet e2 e4 e6 t4⟩

end EdgeSpace

end

end QOU.TaylorWoodward
