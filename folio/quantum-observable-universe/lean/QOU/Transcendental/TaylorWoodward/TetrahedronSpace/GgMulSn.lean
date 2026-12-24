/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.MemTetDom

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `gg_mul_sn`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the amplitude in symmetric form: `g * (1 - c²)^(1/2) = gram ^ (1/2)` -/
theorem gg_mul_sn (h : y ∈ edgeDom) : gg y * sn y = √(gram y) := by
  have s := Real.sinh_pos_iff.2 h.1
  have d := dd_pos h
  have g := (mem_dom_iff h.1 h.2.1 h.2.2.1).1 h
  have e : 1 - edgeCos y ^ 2 = Real.sinh y.1 ^ 2 * gram y / faceProd y := by
    rw [edgeCos, div_pow, Real.sq_sqrt d.le, eq_div_iff d.ne', sub_mul, div_mul_cancel₀ _ d.ne', one_mul]
    linarith [jacobi y]
  rw [gg, sn, e, Real.sqrt_div (by positivity), Real.sqrt_mul (by positivity), Real.sqrt_sq s.le]
  have := (Real.sqrt_pos.2 d).ne'
  field_simp

end EdgeSpace

end

end QOU.TaylorWoodward
