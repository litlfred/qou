/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.GammaVerticalDecay.EulerIntegralRay

/-!
# Exponential decay of `Γ` on vertical lines

Turning the ray of integration in Euler's integral by an angle `η` with `|η| < π/2` multiplies the modulus of
`Γ(σ + it)` by `e^{ηt}` against a real integral that does not depend on `t`. So `Γ` decays like `e^{-θ|t|}` for
every `θ < π/2`, with an explicit constant.

Archimedean step: T3 `norm_Gamma_le_exp_neg_mul_abs_im`
-/

set_option autoImplicit false

namespace Complex

open MeasureTheory Set Filter Topology

/-- **Exponential decay of `Γ` on vertical lines.** For `σ > 0` and `0 ≤ θ < π/2`,
`‖Γ(σ + it)‖ ≤ (cos θ)^{-σ} Γ(σ) e^{-θ|t|}`. -/
theorem norm_Gamma_le_exp_neg_mul_abs_im {a : ℂ} (ha : 0 < a.re) {θ : ℝ} (h0 : 0 ≤ θ)
    (h1 : θ < Real.pi / 2) :
    ‖Gamma a‖ ≤ (Real.cos θ) ^ (-a.re) * Real.Gamma a.re * Real.exp (-(θ * |a.im|)) := by
  have key : ∀ η : ℝ, |η| < Real.pi / 2 →
      ‖Gamma a‖ ≤ Real.cos η ^ (-a.re) * Real.Gamma a.re * Real.exp (-(η * a.im)) := by
    intro η hη
    have hη' := abs_lt.1 hη
    have hcos : 0 < Real.cos η := Real.cos_pos_of_mem_Ioo hη'
    set r : ℂ := exp (η * I) with hrdef
    have hre : r.re = Real.cos η := exp_ofReal_mul_I_re η
    have hr : 0 < r.re := hre ▸ hcos
    have h := integral_cpow_mul_exp_neg_mul_of_re_pos ha hr
    have hn : ‖r ^ (-a)‖ = Real.exp (η * a.im) := by
      rw [hrdef, cpow_def_of_ne_zero (exp_ne_zero _), log_exp (by simp; linarith [Real.pi_pos])
        (by simp; linarith [Real.pi_pos]), norm_exp]
      simp
    have hle : ‖∫ t : ℝ in Ioi 0, (t : ℂ) ^ (a - 1) * exp (-(r * t))‖
        ≤ Real.cos η ^ (-a.re) * Real.Gamma a.re := by
      refine (norm_integral_le_integral_norm _).trans (le_of_eq ?_)
      have hnorm : ∀ t ∈ Ioi (0 : ℝ), ‖(t : ℂ) ^ (a - 1) * exp (-(r * t))‖
          = t ^ (a.re - 1) * Real.exp (-(r.re * t)) := by
        intro t ht
        rw [norm_mul, norm_cpow_eq_rpow_re_of_pos ht, norm_exp]
        simp
      rw [setIntegral_congr_fun measurableSet_Ioi hnorm, hre,
        Real.integral_rpow_mul_exp_neg_mul_Ioi ha hcos, one_div, Real.inv_rpow hcos.le,
        Real.rpow_neg hcos.le]
    rw [h, norm_mul, hn] at hle
    rw [Real.exp_neg, ← div_eq_mul_inv, le_div_iff₀ (Real.exp_pos _), mul_comm]
    exact hle
  rcases le_total 0 a.im with h | h
  · rw [abs_of_nonneg h]
    exact key θ (by rwa [abs_of_nonneg h0])
  · have := key (-θ) (by rwa [abs_neg, abs_of_nonneg h0])
    rwa [Real.cos_neg, neg_mul_comm, ← abs_of_nonpos h] at this

end Complex
