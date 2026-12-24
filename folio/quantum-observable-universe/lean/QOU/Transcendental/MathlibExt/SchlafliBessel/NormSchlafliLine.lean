/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.SchlafliLine

/-!
# `norm_schlafli_line`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_schlafli_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem norm_schlafli_line (r ν x : ℝ) :
    ‖schlafli r ν (x + Real.pi * I)‖ = Real.exp (-(r * Real.sinh x) - ν * x) := by
  have h : ‖cexp (-(ν * Real.pi) * I)‖ = 1 := by
    simpa using Complex.norm_exp_ofReal_mul_I (-(ν * Real.pi))
  rw [schlafli_line, norm_mul, h, mul_one, Complex.norm_real, Real.norm_eq_abs, Real.abs_exp]

end MathlibExt.BesselAiry
