/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# `exp_line_le`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `exp_line_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem exp_line_le {r ν x : ℝ} (hr : 0 < r) (hν : 0 ≤ ν) (hx : 0 ≤ x) :
    Real.exp (-(r * Real.sinh x) - ν * x) ≤ Real.exp (-r * x) := by
  rw [Real.exp_le_exp]
  have := mul_le_mul_of_nonneg_left (Real.self_le_sinh_iff.2 hx) hr.le
  nlinarith [mul_nonneg hν hx]

end MathlibExt.BesselAiry
