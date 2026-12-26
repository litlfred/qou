/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.SumEq

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `laplace_heine`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- **The Laplace–Heine asymptotics.** -/
theorem laplace_heine {θ : ℝ} (h0 : 0 < θ) (h1 : θ < Real.pi) :
    Tendsto (fun m : ℕ => √(2 * m + 1) * legSum θ m -
      2 / √(Real.pi * Real.sin θ) * Real.cos ((m + 1 / 2) * θ - Real.pi / 4)) atTop (𝓝 0) := by
  have p : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 h1
  set w : ℂ := Complex.exp ((-2 * θ : ℝ) * Complex.I) with hw
  have nw : ‖w‖ = 1 := Complex.norm_exp_ofReal_mul_I _
  have w1 : w ≠ 1 := by
    intro h
    have : Real.cos (-2 * θ) = 1 := by rw [← Complex.exp_ofReal_mul_I_re, ← hw, h, Complex.one_re]
    rw [show -2 * θ = -(2 * θ) by ring, Real.cos_neg, Real.cos_two_mul] at this
    nlinarith [Real.sin_sq_add_cos_sq θ]
  obtain ⟨s, hs⟩ := exists_sum nw.le w1
  obtain ⟨v1, v2⟩ := sum_value nw hs
  have sv := sum_eq h0 h1 v1 v2
  have a1 := half_limit nw.le w1 hs (N := fun m => m / 2 + 1)
    (tendsto_atTop.2 fun b => by filter_upwards [eventually_ge_atTop (2 * b)] with m hm; show b ≤ m / 2 + 1; omega) fun m => by
      show 2 * (m / 2 + 1) ≤ m + 2; omega
  have a2 := half_limit nw.le w1 hs (N := fun m => m - m / 2)
    (tendsto_atTop.2 fun b => by filter_upwards [eventually_ge_atTop (2 * b)] with m hm; show b ≤ m - m / 2; omega) fun m => by
      show 2 * (m - m / 2) ≤ m + 2; omega
  have z : Tendsto (fun m : ℕ => ‖(∑ k ∈ range (m / 2 + 1), ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k) +
      (∑ k ∈ range (m - m / 2), ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k) -
      (√(2 / Real.pi) * s + √(2 / Real.pi) * s)‖) atTop (𝓝 0) := by
    have := ((a1.add a2).sub_const (√(2 / Real.pi) * s + √(2 / Real.pi) * s)).norm
    simpa using this
  refine squeeze_zero_norm (fun m => ?_) z
  set T := (∑ k ∈ range (m / 2 + 1), ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k) +
      (∑ k ∈ range (m - m / 2), ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k) with hT
  set E := Complex.exp ((m * θ : ℝ) * Complex.I) with hE
  have e1 : √(2 * m + 1) * legSum θ m = (E * T).re := by
    rw [leg_fold, mul_add, half_re, half_re, ← Complex.add_re, ← mul_add]
  have e2 : 2 / √(Real.pi * Real.sin θ) * Real.cos ((m + 1 / 2) * θ - Real.pi / 4) =
      (E * (√(2 / Real.pi) * s + √(2 / Real.pi) * s)).re := by
    rw [sv]
    have : E * ((√(2 / Real.pi) : ℂ) * (((√(2 * Real.sin θ))⁻¹ : ℝ) * Complex.exp ((θ / 2 - Real.pi / 4 : ℝ) * Complex.I)) +
        (√(2 / Real.pi) : ℂ) * (((√(2 * Real.sin θ))⁻¹ : ℝ) * Complex.exp ((θ / 2 - Real.pi / 4 : ℝ) * Complex.I))) =
        ((2 * (√(2 / Real.pi) * (√(2 * Real.sin θ))⁻¹) : ℝ) : ℂ) *
          Complex.exp ((((m + 1 / 2) * θ - Real.pi / 4 : ℝ) : ℂ) * Complex.I) := by
      rw [show ((((m + 1 / 2) * θ - Real.pi / 4 : ℝ) : ℂ) * Complex.I) =
        ((m * θ : ℝ) : ℂ) * Complex.I + ((θ / 2 - Real.pi / 4 : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.exp_add, hE]
      push_cast; ring
    rw [this, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]
    congr 1
    rw [Real.sqrt_div two_pos.le, Real.sqrt_mul Real.pi_pos.le, Real.sqrt_mul two_pos.le]
    have := (Real.sqrt_pos.2 Real.pi_pos).ne'
    have := (Real.sqrt_pos.2 p).ne'
    have : √(2 : ℝ) ≠ 0 := by positivity
    field_simp
  rw [e1, e2, ← Complex.sub_re, ← mul_sub, Real.norm_eq_abs]
  refine (Complex.abs_re_le_norm _).trans ?_
  rw [norm_mul, hE, Complex.norm_exp_ofReal_mul_I, one_mul]

end

end MathlibExt.LegendreSum
