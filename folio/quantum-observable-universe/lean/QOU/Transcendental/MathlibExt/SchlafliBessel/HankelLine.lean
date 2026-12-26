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
# `hankel_line`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hankel_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

/-- The integrand of Hankel's integral in the logarithmic variable. -/
noncomputable def hankel (a s : ℝ) (w : ℂ) : ℂ := cexp (a * cexp w - s * w)

theorem hankel_line (a s x : ℝ) : hankel a s (x + Real.pi * I) =
    (Real.exp (-(a * Real.exp x) - s * x) : ℂ) * cexp (-(s * Real.pi) * I) := by
  rw [hankel, Complex.exp_add, Complex.exp_pi_mul_I, Complex.ofReal_exp, ← Complex.exp_add]
  push_cast
  congr 1
  ring

end MathlibExt.BesselAiry
