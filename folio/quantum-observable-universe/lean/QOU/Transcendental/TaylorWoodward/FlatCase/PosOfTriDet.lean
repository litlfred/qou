/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase.UnitConst

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (b): `pos_of_triDet`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron MathlibExt.QuantumSixJ

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {p q r : ℝ} {y : EdgeSpace}

theorem pos_of_triDet {x a b : ℝ} (h0 : 0 ≤ x) (h : 0 < triDet x a b) : 0 < x := by
  refine lt_of_le_of_ne h0 fun e => ?_
  rw [← e, triDet, Real.cosh_zero] at h
  nlinarith [sq_nonneg (Real.cosh a - Real.cosh b)]

end

end QOU.TaylorWoodward
