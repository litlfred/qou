/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormSchlafliLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# `norm_tail_le`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_tail_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- The horizontal tail. -/
theorem norm_tail_le {r ν x : ℝ} (hr : 0 < r) (hν : 0 ≤ ν) (hx : 0 ≤ x) :
    ‖∫ y in Ioi (x + rayLen / 2), schlafli r ν (y + Real.pi * I)‖ ≤ Real.exp (-(ν * x)) / r := by
  have hX : 0 ≤ x + rayLen / 2 := by linarith [rayLen_pos]
  calc _ ≤ ∫ y in Ioi (x + rayLen / 2), Real.exp (-(ν * x)) * Real.exp (-r * y) := by
        refine norm_integral_le_of_norm_le
          (((exp_neg_integrableOn_Ioi (x + rayLen / 2) hr)).const_mul _)
          ((ae_restrict_mem measurableSet_Ioi).mono fun y hy => ?_)
        have hy' : x + rayLen / 2 < y := hy
        have hxy : x ≤ y := by linarith [rayLen_pos]
        rw [norm_schlafli_line, ← Real.exp_add, Real.exp_le_exp]
        have h1 := mul_le_mul_of_nonneg_left (Real.self_le_sinh_iff.2 (hx.trans hxy)) hr.le
        have h2 := mul_le_mul_of_nonneg_left hxy hν
        linarith
    _ = Real.exp (-(ν * x)) * (Real.exp (-r * (x + rayLen / 2)) / r) := by
        rw [integral_const_mul, integral_exp_mul_Ioi (by linarith)]
        ring
    _ ≤ _ := by
        rw [mul_div_assoc']
        refine div_le_div_of_nonneg_right (mul_le_of_le_one_right (Real.exp_pos _).le ?_) hr.le
        rw [Real.exp_le_one_iff]
        nlinarith

end MathlibExt.BesselAiry
