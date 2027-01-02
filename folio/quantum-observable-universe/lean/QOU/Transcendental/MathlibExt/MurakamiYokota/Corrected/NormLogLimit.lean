import QOU.Transcendental.MathlibExt.MurakamiYokota.Corrected.MurakamiTNeZero

/-!
# The theorem of Murakami and Yokota, corrected for real parameters: `norm_log_limit`

A step of `Corrected`.

Archimedean step: T3 norm_log_limit
-/

set_option autoImplicit false

open Filter Topology MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- For `0 < u < log ((3 + √5)/2)` the limit exists; it is the real part of `S(u)/ξ`. -/
theorem norm_log_limit {u : ℝ} (hu : 0 < u) (hu1 : u < Real.log ((3 + √5) / 2)) :
    Tendsto (fun N : ℕ => Real.log ‖coloredJones41
      (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N‖ / N) atTop
        (𝓝 (murakamiS u / (u + 2 * Real.pi * Complex.I)).re) := by
  have h := murakami_theorem_1_4 hu hu1
  have hx : xiOf u ≠ 0 := by
    intro h0
    have := congrArg Complex.re h0
    simp [xiOf] at this
    exact hu.ne' this
  set A : ℂ := ((-Real.pi : ℝ) : ℂ) ^ (1 / 2 : ℂ) / (2 * Complex.sinh (u / 2)) *
    murakamiT u ^ (1 / 2 : ℂ) with hA
  have hA0 : A ≠ 0 := by
    refine mul_ne_zero (div_ne_zero ?_ (mul_ne_zero two_ne_zero ?_)) ?_
    · rw [Ne, Complex.cpow_eq_zero_iff, not_and_or]; left
      exact_mod_cast (neg_ne_zero.2 Real.pi_ne_zero)
    · rw [show (u : ℂ) / 2 = ((u / 2 : ℝ) : ℂ) by push_cast; rfl, ← Complex.ofReal_sinh]
      exact_mod_cast (Real.sinh_pos_iff.2 (half_pos hu)).ne'
    · rw [Ne, Complex.cpow_eq_zero_iff, not_and_or]; left
      exact murakamiT_ne_zero hu hu1
  have hg0 : ∀ N : ℕ, 0 < N → A * (N / xiOf u) ^ (1 / 2 : ℂ) *
      Complex.exp (N / xiOf u * murakamiS u) ≠ 0 := by
    intro N hN
    refine mul_ne_zero (mul_ne_zero hA0 ?_) (Complex.exp_ne_zero _)
    rw [Ne, Complex.cpow_eq_zero_iff, not_and_or]; left
    exact div_ne_zero (by exact_mod_cast hN.ne') hx
  have h1 := (Asymptotics.isEquivalent_iff_tendsto_one (by
    filter_upwards [eventually_gt_atTop 0] with N hN using hg0 N hN)).1 h
  have h2 : Tendsto (fun N : ℕ => Real.log ‖coloredJones41 (Complex.exp (xiOf u / N)) N /
      (A * (N / xiOf u) ^ (1 / 2 : ℂ) * Complex.exp (N / xiOf u * murakamiS u))‖) atTop (𝓝 0) := by
    have := (h1.norm).log (by simp)
    simpa using this
  have h3 : Tendsto (fun N : ℕ => (N : ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  have h4 : Tendsto (fun N : ℕ => Real.log N / N) atTop (𝓝 0) :=
    Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp tendsto_natCast_atTop_atTop
  have h5 := (((h2.mul h3).add (h3.const_mul (Real.log ‖A‖ - 1 / 2 * Real.log ‖xiOf u‖))).add
    (h4.const_mul (1 / 2))).add_const (murakamiS u / xiOf u).re
  simp only [mul_zero, zero_add] at h5
  refine h5.congr' ?_
  have hJ : ∀ᶠ N : ℕ in atTop, coloredJones41 (Complex.exp (xiOf u / N)) N ≠ 0 := by
    filter_upwards [h1.eventually_ne one_ne_zero] with N hN h0
    exact hN (by simp [h0])
  filter_upwards [hJ, eventually_gt_atTop 0] with N hJN hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hxn := norm_pos_iff.2 hx
  have h6 : Real.log ‖A * (N / xiOf u) ^ (1 / 2 : ℂ) * Complex.exp (N / xiOf u * murakamiS u)‖ =
      Real.log ‖A‖ + 1 / 2 * (Real.log N - Real.log ‖xiOf u‖) +
        N * (murakamiS u / xiOf u).re := by
    have h7 : ‖(N / xiOf u) ^ (1 / 2 : ℂ)‖ = (N / ‖xiOf u‖) ^ (1 / 2 : ℝ) := by
      rw [show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; rfl, Complex.norm_cpow_real, norm_div,
        Complex.norm_natCast]
    rw [norm_mul, norm_mul, h7, Complex.norm_exp, Real.log_mul (by positivity) (by positivity),
      Real.log_mul (by positivity) (by positivity), Real.log_exp, Real.log_rpow (by positivity),
      Real.log_div hN'.ne' hxn.ne']
    congr 1
    rw [show (N : ℂ) / xiOf u * murakamiS u = ((N : ℝ) : ℂ) * (murakamiS u / xiOf u) by
      push_cast; ring, Complex.re_ofReal_mul]
  rw [norm_div, Real.log_div (norm_pos_iff.2 hJN).ne' (norm_pos_iff.2 (hg0 N hN)).ne', h6]
  change _ = Real.log ‖coloredJones41 (Complex.exp (xiOf u / N)) N‖ / N
  field_simp
  ring

end MathlibExt.MurakamiYokota
