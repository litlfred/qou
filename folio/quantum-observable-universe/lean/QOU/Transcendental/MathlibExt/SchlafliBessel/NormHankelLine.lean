/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine

/-!
# `norm_hankel_line`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_hankel_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

theorem norm_hankel_line (a s x : ℝ) :
    ‖hankel a s (x + Real.pi * I)‖ = Real.exp (-(a * Real.exp x) - s * x) := by
  have h : ‖cexp (-(s * Real.pi) * I)‖ = 1 := by
    simpa using Complex.norm_exp_ofReal_mul_I (-(s * Real.pi))
  rw [hankel_line, norm_mul, h, mul_one, Complex.norm_real, Real.norm_eq_abs, Real.abs_exp]

end MathlibExt.BesselAiry
