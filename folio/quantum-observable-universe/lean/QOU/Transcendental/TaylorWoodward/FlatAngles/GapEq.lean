/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatAngles.GramDeriv

set_option autoImplicit false

/-!
# The angles of a flat tetrahedron: `gap_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

local macro "cos_form" : tactic => `(tactic| (
  simp only [edgeCos, angleTop, angleNum, faceProd, triDet, first23, first13, first03, swap12, swap02, swap23, Real.cosh_zero]
  congr 1 <;> first | ring1 | (congr 1; ring1)))

local macro "unf" : tactic => `(tactic| simp only [gram, angleTop, angleNum, faceProd, triDet, first23, first13, first03, swap12, swap02, swap23, Real.cosh_zero, Real.sinh_sq])

theorem gap_eq (h : 0 < faceProd y) : 1 - edgeCos y ^ 2 = Real.sinh y.1 ^ 2 * gram y / faceProd y := by
  rw [edgeCos, div_pow, Real.sq_sqrt h.le, eq_div_iff h.ne', sub_mul, div_mul_cancel₀ _ h.ne', one_mul]
  linarith [jacobi y]

end EdgeSpace

end

end QOU.TaylorWoodward
