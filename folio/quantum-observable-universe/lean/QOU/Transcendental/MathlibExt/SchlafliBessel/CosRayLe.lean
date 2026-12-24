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
# `cos_ray_le`

Part of the proof of Johansson's Lemma 3.9: sinh on the ray of angle π/3. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `cos_ray_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry



theorem cos_ray_le {a : ℝ} (ha : 0 ≤ a) (ha' : √3 * a ≤ Real.pi) :
    Real.cos (√3 * a) ≤ 1 - 3 / 5 * a ^ 2 := by
  have h := Real.cos_le_one_sub_mul_cos_sq (x := √3 * a)
    (by rw [abs_of_nonneg (by positivity)]; exact ha')
  rw [mul_pow, Real.sq_sqrt (by norm_num)] at h
  have hp : Real.pi ^ 2 ≤ 10 := by nlinarith [Real.pi_lt_d2, Real.pi_pos]
  have h1 : 3 / 5 * a ^ 2 ≤ 2 / Real.pi ^ 2 * (3 * a ^ 2) := by
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_le_div_iff₀ (by norm_num) (by positivity)]
    nlinarith [sq_nonneg a]
  linarith

end MathlibExt.BesselAiry
