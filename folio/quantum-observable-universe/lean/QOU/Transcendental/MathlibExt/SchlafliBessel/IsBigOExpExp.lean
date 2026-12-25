/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# `isBigO_exp_exp`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `isBigO_exp_exp`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

theorem isBigO_exp_exp {a : ℝ} (ha : 0 < a) (s : ℝ) :
    (fun x : ℝ => Real.exp (-(a * Real.exp x) - s * x)) =O[atTop] fun x => Real.exp (-1 * x) := by
  refine IsBigO.of_bound 1 ?_
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).const_mul (1 - s)
  rw [mul_zero] at h
  filter_upwards [h.eventually (gt_mem_nhds ha)] with x hx
  rw [one_mul, Real.norm_eq_abs, Real.norm_eq_abs, Real.abs_exp, Real.abs_exp, Real.exp_le_exp]
  have h2 := mul_lt_mul_of_pos_right hx (Real.exp_pos x)
  have h3 : (1 - s) * (x ^ 1 * Real.exp (-x)) * Real.exp x = (1 - s) * x := by
    rw [pow_one, mul_assoc, mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]
  linarith

end MathlibExt.BesselAiry
