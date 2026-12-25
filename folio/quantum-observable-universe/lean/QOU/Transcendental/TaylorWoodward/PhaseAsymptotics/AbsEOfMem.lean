/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.AbsEMem

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `absE_of_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace EdgeSpace

theorem absE_of_mem {y : EdgeSpace} (h : y ∈ tetDom) : absE y = y := by
  obtain ⟨⟨e1, e2, e3, e4, e5, e6⟩, -⟩ := h
  simp only [absE, abs_of_pos, e2, e3, e4, e5, e6]

end EdgeSpace

end

end QOU.TaylorWoodward
