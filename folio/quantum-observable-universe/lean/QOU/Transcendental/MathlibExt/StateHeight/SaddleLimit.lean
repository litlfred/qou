import QOU.Transcendental.MathlibExt.StateHeight.SaddleRatio
import QOU.Transcendental.MathlibExt.StateHeight.PowKernelLineLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# The leading term at a critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 saddle_limit
-/

set_option autoImplicit false

namespace Complex.StateHeight

open QOU.QCalculus.FigureEightResurgence (nrm)
open Complex.Faddeev MeasureTheory Set Filter Topology

/-- **The leading term at a critical point `z₀` with `−1 < Re z₀ < 0`:** the square of the integral over the line through `z₀`,
without its exponential factor, tends to `π/(2a)`, where `a` is the second derivative of the action at `z₀`. -/
theorem saddle_limit {A D : ℕ} (hAD : 0 < A + D) {m : ℝ} {z₀ a : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0)
    (crit : actionDer A D m z₀ = 0) (ha : HasDerivAt (actionDer A D m) a z₀) :
    Tendsto (fun b : ℝ => nrm b ^ (A + D) * powLine A D ((1 + b ^ 2 + z₀.re) / (2 * b)) b (m / b) ^ 2 *
      exp (-(((Real.pi * ((A - D) / 4 * (1 + b ^ 2) ^ 2 / b ^ 2 + 2 * m * (1 + b ^ 2) / b ^ 2) : ℝ) : ℂ) * I) -
        2 * action A D m z₀ / b ^ 2)) (𝓝[>] 0) (𝓝 (Real.pi / (2 * a))) := by
  have a0 : 0 < a.re := by
    have k := action_deriv A D m (z := z₀) (by rw [abs_lt]; exact ⟨h1, by linarith⟩)
    rw [ha.unique k.2.1]
    exact k.2.2 hAD h2
  obtain ⟨g, ig, g0, hg⟩ := powKernel_line_le hAD h1 h2 crit
  obtain ⟨C, C0, hC⟩ := powKernel_sq A D m (μ := 1 + z₀.re) (R := ‖z₀‖) (by linarith) (by positivity)
  obtain ⟨K, hK⟩ : ∃ K : ℝ → ℝ → ℂ, ∀ b x, K b x =
      powKernel A D b (m / b) (((1 + b ^ 2 + z₀.re) / (2 * b) : ℝ) + ((x + z₀.im / (2 * b) : ℝ) : ℂ) * I) := ⟨_, fun _ _ => rfl⟩
  obtain ⟨θ, hθ⟩ : ∃ θ : ℝ → ℝ, ∀ b, θ b =
      Real.pi * ((A - D) / 4 * (1 + b ^ 2) ^ 2 / b ^ 2 + 2 * m * (1 + b ^ 2) / b ^ 2) := ⟨_, fun _ => rfl⟩
  have ev : ∀ᶠ b : ℝ in 𝓝[>] 0, 0 < b ∧ b ≤ 1 := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with b h1 h2
      using ⟨h1, h2⟩
  -- the value at the critical point
  have mid : ∀ b : ℝ, 0 < b → ∃ ε : ℂ, ‖ε‖ ≤ C * b ^ 2 ∧
      nrm b ^ (A + D) * K b 0 ^ 2 = exp ((θ b : ℂ) * I) * exp (2 * action A D m z₀ / b ^ 2 + ε) := fun b hb => by
    have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
    rw [hK, hθ]
    refine hC b hb _ _ (by rw [abs_of_neg h2]; linarith) le_rfl ?_
    conv_rhs => rw [← re_add_im z₀]
    push_cast; field_simp; ring
  have nz : ∀ b : ℝ, 0 < b → K b 0 ≠ 0 := fun b hb e => by
    obtain ⟨ε, -, h⟩ := mid b hb
    rw [e, zero_pow two_ne_zero, mul_zero] at h
    exact mul_ne_zero (exp_ne_zero _) (exp_ne_zero _) h.symm
  have low : ∀ b : ℝ, 0 < b → b ≤ 1 → Real.exp ((action A D m z₀).re / b ^ 2) ≤ Real.exp C * ‖K b 0‖ := fun b hb hb1 => by
    obtain ⟨ε, e1, e2⟩ := mid b hb
    have n1 : ‖nrm b‖ = 1 := by
      rw [nrm, norm_exp, show (-(Real.pi * I * (((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6)) : ℂ) =
        ((-(Real.pi * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)) : ℝ) : ℂ) * I by push_cast; ring, re_ofReal_mul, I_re, mul_zero, Real.exp_zero]
    have n := congrArg norm e2
    rw [norm_mul, norm_pow, n1, one_pow, one_mul, norm_pow, norm_mul, norm_exp_ofReal_mul_I, one_mul, norm_exp] at n
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [mul_pow, n, ← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add, Real.exp_le_exp, add_re,
      show (2 * action A D m z₀ / (b : ℂ) ^ 2 : ℂ) = ((2 / b ^ 2 : ℝ) : ℂ) * action A D m z₀ by push_cast; ring, re_ofReal_mul]
    have r := (neg_abs_le ε.re).trans' (neg_le_neg ((abs_re_le_norm ε).trans e1))
    have : C * b ^ 2 ≤ C * 1 := by gcongr; exact pow_le_one₀ hb.le hb1
    have e : (2 : ℕ) * ((action A D m z₀).re / b ^ 2) = 2 / b ^ 2 * (action A D m z₀).re := by push_cast; ring
    rw [e]; push_cast; linarith
  -- dominated convergence
  have dc : Tendsto (fun b : ℝ => ∫ y : ℝ, K b y / K b 0) (𝓝[>] 0) (𝓝 (∫ y : ℝ, exp (-(2 * a) * (y : ℂ) ^ 2))) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun y => g y * Real.exp C) ?_ ?_ (ig.mul_const _)
      (Eventually.of_forall fun y => ?_)
    · filter_upwards [ev] with b hb
      have h0 : 0 < (1 + b ^ 2 + z₀.re) / (2 * b) := by
        have : 0 < 1 + b ^ 2 + z₀.re := by nlinarith [sq_nonneg b]
        have := hb.1
        positivity
      have c1 : Continuous (K b) := by
        rw [show K b = _ from funext (hK b)]
        exact continuous_powKernel A D hb.1 _ h0 _
      exact (c1.div_const _).aestronglyMeasurable
    · filter_upwards [ev] with b hb
      refine Eventually.of_forall fun y => ?_
      rw [norm_div, div_le_iff₀ (norm_pos_iff.2 (nz b hb.1)), mul_assoc]
      have k := hg b hb.1 hb.2 y
      rw [← hK] at k
      exact k.trans (mul_le_mul_of_nonneg_left (low b hb.1 hb.2) (g0 y))
    · have := saddle_ratio A D m h1 h2 crit ha y
      rw [neg_mul]
      simpa only [hK] using this
  rw [integral_gaussian_complex (by simpa using a0)] at dc
  have sq : ((Real.pi / (2 * a) : ℂ) ^ (1 / 2 : ℂ)) ^ 2 = Real.pi / (2 * a) := by
    rw [← cpow_nat_mul]; norm_num
  -- the factor in front
  have one : Tendsto (fun b : ℝ => nrm b ^ (A + D) * K b 0 ^ 2 * exp (-((θ b : ℂ) * I) - 2 * action A D m z₀ / b ^ 2))
      (𝓝[>] 0) (𝓝 1) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have t0 : Tendsto (fun b : ℝ => 2 * (C * b ^ 2)) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun b : ℝ => 2 * (C * b ^ 2) := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    refine squeeze_zero' (Eventually.of_forall fun t => norm_nonneg _) ?_ t0
    filter_upwards [ev, t0.eventually (gt_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with b hb small
    obtain ⟨ε, e1, e2⟩ := mid b hb.1
    rw [e2, ← exp_add, ← exp_add, show (θ b : ℂ) * I + (2 * action A D m z₀ / b ^ 2 + ε) +
      (-((θ b : ℂ) * I) - 2 * action A D m z₀ / b ^ 2) = ε by ring]
    have : 0 ≤ C * b ^ 2 := by positivity
    exact (norm_exp_sub_one_le (e1.trans (by linarith))).trans (by linarith)
  have fin := one.mul (dc.pow 2)
  rw [one_mul, sq] at fin
  refine fin.congr' ?_
  filter_upwards [ev] with b hb
  have line : powLine A D ((1 + b ^ 2 + z₀.re) / (2 * b)) b (m / b) = ∫ y : ℝ, K b y := by
    rw [powLine, ← integral_sub_right_eq_self _ (-(z₀.im / (2 * b)))]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    beta_reduce
    rw [sub_neg_eq_add, hK]
  rw [line, integral_div, ← hθ]
  have := nz b hb.1
  field_simp

end Complex.StateHeight
