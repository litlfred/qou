/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `schlafli_line`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `schlafli_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem schlafli_line (r ν x : ℝ) : schlafli r ν (x + Real.pi * I) =
    (Real.exp (-(r * Real.sinh x) - ν * x) : ℂ) * cexp (-(ν * Real.pi) * I) := by
  have h : Complex.sinh (x + Real.pi * I) = -Complex.sinh x := by
    rw [Complex.sinh_add, Complex.sinh_mul_I, Complex.cosh_mul_I, Complex.sin_pi, Complex.cos_pi]
    ring
  rw [schlafli, h, Complex.ofReal_exp, ← Complex.exp_add]
  push_cast
  congr 1
  ring

end MathlibExt.BesselAiry
