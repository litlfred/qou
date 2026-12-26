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

/-!
# `integrableOn_cubicWeight`

Part of the proof of Johansson's Lemma 3.9: a Bessel bound on the Airy scale. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integrableOn_cubicWeight`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

/-- The cubic weight `exp(M v/2 − v³/40)`. -/
noncomputable def cubicWeight (M v : ℝ) : ℝ := Real.exp (M * v / 2 - v ^ 3 / 40)

theorem integrableOn_cubicWeight (M : ℝ) : IntegrableOn (cubicWeight M) (Ioi 0) := by
  refine integrable_of_isBigO_exp_neg one_pos (by unfold cubicWeight; fun_prop) ?_
  refine IsBigO.of_bound 1 ?_
  filter_upwards [eventually_ge_atTop (1 : ℝ), eventually_ge_atTop (40 * (|M| / 2 + 1))] with v h1 h2
  rw [cubicWeight, one_mul, Real.norm_eq_abs, Real.norm_eq_abs, Real.abs_exp, Real.abs_exp,
    Real.exp_le_exp]
  have h3 : 40 * (|M| / 2 + 1) * v ≤ v ^ 3 := by
    have h4 : 40 * (|M| / 2 + 1) ≤ v ^ 2 := by nlinarith
    nlinarith
  nlinarith [mul_le_mul_of_nonneg_right (le_abs_self M) (by linarith : (0 : ℝ) ≤ v)]

end MathlibExt.BesselAiry
