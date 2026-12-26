/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The half-Gaussian mass factor is at most `3√(π/a)`

For `0 < a ≤ 1`, with `θ = e^{−π²/(a/2)} ≤ e^{−2π²} ≤ 1/3`:

  `√(π/(a/2)) · (1 + 2θ/(1 − θ)) ≤ 2√2·√(π/a) ≤ 3·√(π/a)`.

This is the factor `G(a)` of `sum_Icc_abs_pow_mul_shifted_gauss_le` against the leading Gaussian
mass `√(π/a)`.

Archimedean step: T2 gaussMassFactor_le
-/

namespace MathlibExt

open Real

theorem gaussMassFactor_le {a : ℝ} (ha : 0 < a) (ha1 : a ≤ 1) :
    Real.sqrt (π / (a / 2)) * (1 + 2 * Real.exp (-(π ^ 2 / (a / 2)))
        / (1 - Real.exp (-(π ^ 2 / (a / 2)))))
      ≤ 3 * Real.sqrt (π / a) := by
  have hp := Real.pi_gt_three
  set θ := Real.exp (-(π ^ 2 / (a / 2))) with hθ
  have hθ0 : 0 < θ := Real.exp_pos _
  have hθ3 : θ ≤ 1 / 3 := by
    have h1 : -(π ^ 2 / (a / 2)) ≤ -2 := by
      have : 2 ≤ π ^ 2 / (a / 2) := by
        rw [le_div_iff₀ (by positivity)]; nlinarith
      linarith
    calc θ ≤ Real.exp (-2) := Real.exp_le_exp.mpr h1
      _ ≤ 1 / 3 := by
        rw [Real.exp_neg]
        have := Real.add_one_le_exp 2
        rw [inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
        linarith
  have hf : 1 + 2 * θ / (1 - θ) ≤ 2 := by
    have h1 : 0 < 1 - θ := by linarith
    have : 2 * θ / (1 - θ) ≤ 1 := by rw [div_le_one h1]; linarith
    linarith
  have hs : Real.sqrt (π / (a / 2)) = Real.sqrt 2 * Real.sqrt (π / a) := by
    rw [← Real.sqrt_mul (by norm_num)]; congr 1; field_simp
  have h2 : Real.sqrt 2 ≤ 3 / 2 := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  have hpa : 0 ≤ Real.sqrt (π / a) := Real.sqrt_nonneg _
  have hfac : 0 ≤ 1 + 2 * θ / (1 - θ) := by
    have : 0 < 1 - θ := by linarith
    positivity
  rw [hs]
  calc Real.sqrt 2 * Real.sqrt (π / a) * (1 + 2 * θ / (1 - θ))
      ≤ 3 / 2 * Real.sqrt (π / a) * 2 := by gcongr
    _ = _ := by ring

end MathlibExt
