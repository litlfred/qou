/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.CoshMulLeOne
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh
import Mathlib.Analysis.SumOverResidueClass
import Mathlib.Topology.UniformSpace.UniformConvergence
import QOU.Transcendental.BraidKnotOctonion.JohanssonBesselEdge
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum

/-!
# `ray_start`

Part of the proof of Johansson's Lemma 3.9: the lemma itself. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `ray_start`
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.JohanssonBesselEdge

open Real Filter Topology MathlibExt.BesselAiry MeasureTheory Set

/-- The exponent at the start of the ray. -/
theorem ray_start {h ξ : ℝ} (hh : 0 < h) (hξ : 0 ≤ ξ) :
    let m := min (1 / 4 * h⁻¹) (|ξ| ^ (1 / 2 : ℝ))
    2 / h ^ 3 * cosh (h * m / 2) - (2 / h ^ 3 + ξ / h) ≤ 0 ∧
      1 / 4 * m * |ξ| ≤ (2 / h ^ 3 + ξ / h) * (h * m / 2) - 2 / h ^ 3 * sinh (h * m / 2) := by
  intro m
  have hm0 : 0 ≤ m := le_min (by positivity) (by positivity)
  have hm1 : m ≤ 1 / 4 * h⁻¹ := min_le_left _ _
  have hm2 : m ^ 2 ≤ ξ := by
    have h1 : m ≤ √ξ := by
      refine (min_le_right (1 / 4 * h⁻¹) (|ξ| ^ (1 / 2 : ℝ))).trans (le_of_eq ?_)
      rw [abs_of_nonneg hξ, ← sqrt_eq_rpow]
    calc m ^ 2 ≤ √ξ ^ 2 := pow_le_pow_left₀ hm0 h1 2
      _ = ξ := sq_sqrt hξ
  set x := h * m / 2 with hx
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x ≤ 1 / 8 := by
    have := mul_le_mul_of_nonneg_left hm1 hh.le
    rw [mul_left_comm, mul_inv_cancel₀ hh.ne'] at this
    linarith
  have hxx : x ^ 2 ≤ 1 / 64 := by nlinarith
  have hc := cosh_mul_le_one hx0
  have hc1 : cosh x ≤ 51 / 50 := by nlinarith [cosh_pos x]
  have hc2 : cosh x ≤ 1 + 51 / 100 * x ^ 2 := by nlinarith [sq_nonneg x]
  have hs : sinh x ≤ x + 51 / 100 * x ^ 3 := by
    have := (sinh_le_mul_cosh hx0).trans (mul_le_mul_of_nonneg_left hc2 hx0)
    linarith [this, (by ring : x * (1 + 51 / 100 * x ^ 2) = x + 51 / 100 * x ^ 3)]
  have hr : 0 ≤ 2 / h ^ 3 := by positivity
  have hq : 0 ≤ ξ / h := by positivity
  rw [abs_of_nonneg hξ]
  constructor
  · have h1 := mul_le_mul_of_nonneg_left hc2 hr
    have h2 : 2 / h ^ 3 * (1 + 51 / 100 * x ^ 2) = 2 / h ^ 3 + 51 / 200 * (m ^ 2 / h) := by
      rw [hx]; field_simp; ring
    have h3 : m ^ 2 / h ≤ ξ / h := div_le_div_of_nonneg_right hm2 hh.le
    linarith
  · have h1 := mul_le_mul_of_nonneg_left hs hr
    have h2 : 2 / h ^ 3 * (x + 51 / 100 * x ^ 3) = 2 / h ^ 3 * x + 51 / 400 * m ^ 3 := by
      rw [hx]; field_simp; ring
    have h3 : ξ / h * x = ξ * m / 2 := by rw [hx]; field_simp
    have h4 : m ^ 3 ≤ ξ * m := by nlinarith [mul_le_mul_of_nonneg_right hm2 hm0]
    have h5 : 0 ≤ ξ * m := by positivity
    linarith [add_mul (2 / h ^ 3) (ξ / h) x]

end QOU.BraidsAndKnots.JohanssonBesselEdge
