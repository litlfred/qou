/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.Swap02Mem

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `th_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

namespace EdgeSpace

theorem th_mem {y : EdgeSpace} (h : y ∈ edgeDom) : 0 < edgeAngle y ∧ edgeAngle y < Real.pi := by
  have := abs_lt.1 ((sq_lt_one_iff_abs_lt_one _).1 (cs_sq_lt h))
  refine ⟨Real.arccos_pos.2 this.2, lt_of_le_of_ne (Real.arccos_le_pi _) fun e => ?_⟩
  have c := cos_th h
  rw [e, Real.cos_pi] at c
  linarith [this.1]

end EdgeSpace

end

end QOU.TaylorWoodward
