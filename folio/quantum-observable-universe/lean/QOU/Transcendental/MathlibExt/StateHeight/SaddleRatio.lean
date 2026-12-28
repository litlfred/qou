import QOU.Transcendental.MathlibExt.StateHeight.PowKernelSq
import QOU.Transcendental.MathlibExt.StateHeight.RootNearOne
import QOU.Transcendental.MathlibExt.StateHeight.SecondOrder
import QOU.Transcendental.MathlibExt.StateHeight.ActionDeriv
import QOU.Transcendental.MathlibExt.StateHeight.ContinuousPowKernel

/-!
# The shape of the integrand near a critical point

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 saddle_ratio
-/

set_option autoImplicit false

namespace Complex.StateHeight

open QOU.QCalculus.FigureEightResurgence (nrm)
open Complex.Faddeev
open Set Filter Topology

/-- **On the line through a critical point** the integrand, divided by its value at the critical point, tends to `e^{−2ay²}`,
where `a` is the second derivative of the action. -/
theorem saddle_ratio (A D : ℕ) (m : ℝ) {z₀ a : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0) (crit : actionDer A D m z₀ = 0)
    (ha : HasDerivAt (actionDer A D m) a z₀) (y : ℝ) :
    Tendsto (fun b : ℝ => powKernel A D b (m / b) (((1 + b ^ 2 + z₀.re) / (2 * b) : ℝ) + ((y + z₀.im / (2 * b) : ℝ) : ℂ) * I) /
      powKernel A D b (m / b) (((1 + b ^ 2 + z₀.re) / (2 * b) : ℝ) + ((0 + z₀.im / (2 * b) : ℝ) : ℂ) * I)) (𝓝[>] 0)
      (𝓝 (exp (-(2 * a * y ^ 2)))) := by
  obtain ⟨C, C0, hC⟩ := powKernel_sq A D m (μ := 1 + z₀.re) (R := ‖z₀‖ + 2 * |y|) (by linarith) (by positivity)
  obtain ⟨K, hK⟩ : ∃ K : ℝ → ℝ → ℂ, ∀ b x, K b x =
      powKernel A D b (m / b) (((1 + b ^ 2 + z₀.re) / (2 * b) : ℝ) + ((x + z₀.im / (2 * b) : ℝ) : ℂ) * I) := ⟨_, fun _ _ => rfl⟩
  obtain ⟨s, hs⟩ : ∃ s : ℝ → ℝ → ℂ, ∀ b x, s b x = (action A D m (z₀ + b * (2 * x * I)) - action A D m z₀) / (b : ℂ) ^ 2 :=
    ⟨_, fun _ _ => rfl⟩
  have rez : ∀ b x : ℝ, (z₀ + b * (2 * x * I)).re = z₀.re := fun b x => by simp
  -- the quotient is close to the exponential
  have key : ∀ b : ℝ, 0 < b → b ≤ 1 → 4 * C * b ^ 2 < 1 → ‖K b y / K b 0 * exp (-s b y) - 1‖ ≤ 4 * C * b ^ 2 := by
    intro b hb hb1 small
    have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
    have h0 : 0 < (1 + b ^ 2 + z₀.re) / (2 * b) := by
      have : 0 < 1 + z₀.re := by linarith
      have : 0 < 1 + b ^ 2 + z₀.re := by nlinarith [sq_nonneg b]
      positivity
    have pt : ∀ x ∈ uIcc 0 y, ∃ ε : ℂ, ‖ε‖ ≤ C * b ^ 2 ∧ nrm b ^ (A + D) * K b x ^ 2 =
        exp (((Real.pi * ((A - D) / 4 * (1 + b ^ 2) ^ 2 / b ^ 2 + 2 * m * (1 + b ^ 2) / b ^ 2) : ℝ) : ℂ) * I) *
          exp (2 * action A D m (z₀ + b * (2 * x * I)) / b ^ 2 + ε) := fun x hx => by
      rw [hK]
      refine hC b hb _ _ (by rw [rez, abs_of_neg h2]; linarith) ?_ ?_
      · refine (norm_add_le _ _).trans ?_
        have hx' : |x| ≤ |y| := by simpa using abs_sub_left_of_mem_uIcc hx
        rw [norm_mul, norm_mul, norm_mul, norm_I, norm_real, norm_real, Real.norm_of_nonneg hb.le, Real.norm_eq_abs, mul_one,
          show ‖(2 : ℂ)‖ = 2 by norm_num]
        have : b * (2 * |x|) ≤ 1 * (2 * |y|) := by gcongr
        linarith
      · conv_rhs => rw [← re_add_im z₀]
        push_cast; field_simp; ring
    have nz : ∀ x ∈ uIcc 0 y, K b x ≠ 0 := fun x hx e => by
      obtain ⟨ε, -, h⟩ := pt x hx
      rw [e, zero_pow two_ne_zero, mul_zero] at h
      exact mul_ne_zero (exp_ne_zero _) (exp_ne_zero _) h.symm
    have s0 : s b 0 = 0 := by rw [hs]; simp
    refine root_near_one (r := fun x => K b x / K b 0 * exp (-s b x)) ?_ ?_ small fun x hx => ?_
    · have c1 : Continuous (K b) := by
        rw [show K b = _ from funext (hK b)]
        exact continuous_powKernel A D hb _ h0 _
      have c2 : Continuous (s b) := by
        rw [show s b = _ from funext (hs b)]
        refine ((continuous_iff_continuousAt.2 fun x => ?_).sub continuous_const).div_const _
        have k := (action_deriv A D m (z := z₀ + b * (2 * x * I)) (by rw [rez, abs_lt]; exact ⟨h1, by linarith⟩)).1.continuousAt
        exact ContinuousAt.comp (g := action A D m) (f := fun x : ℝ => z₀ + b * (2 * x * I)) k (by fun_prop)
      exact (c1.div_const _).mul (continuous_exp.comp c2.neg)
    · simp only [s0, neg_zero, exp_zero, mul_one]
      exact div_self (nz 0 left_mem_uIcc)
    · obtain ⟨ε, e1, e2⟩ := pt x hx
      obtain ⟨ε', e1', e2'⟩ := pt 0 left_mem_uIcc
      have n0 : nrm b ^ (A + D) ≠ 0 := pow_ne_zero _ (exp_ne_zero _)
      have q : (K b x / K b 0 * exp (-s b x)) ^ 2 = exp (ε - ε') := by
        have : K b x ^ 2 / K b 0 ^ 2 = exp (2 * s b x + (ε - ε')) := by
          rw [← mul_div_mul_left _ _ n0, e2, e2', mul_div_mul_left _ _ (exp_ne_zero _), ← exp_sub, hs]
          congr 1
          simp only [ofReal_zero, mul_zero, zero_mul, add_zero]
          ring
        rw [mul_pow, div_pow, this, ← exp_nat_mul, ← exp_add]
        congr 1; push_cast; ring
      have le : ‖ε - ε'‖ ≤ 2 * C * b ^ 2 := (norm_sub_le _ _).trans (by linarith)
      rw [q]
      refine (norm_exp_sub_one_le (le.trans (by linarith))).trans (by linarith)
  -- the limit
  have lim : Tendsto (fun b : ℝ => K b y / K b 0 * exp (-s b y)) (𝓝[>] 0) (𝓝 1) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have t0 : Tendsto (fun b : ℝ => 4 * C * b ^ 2) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun b : ℝ => 4 * C * b ^ 2 := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    refine squeeze_zero' (Eventually.of_forall fun t => norm_nonneg _) ?_ t0
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (zero_lt_one : (0 : ℝ) < 1)),
      t0.eventually (gt_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with b b1 b2 b3 using key b b1 b2 b3
  have st : ∀ᶠ z in 𝓝 z₀, HasDerivAt (action A D m) (actionDer A D m z) z := by
    have : ∀ᶠ z : ℂ in 𝓝 z₀, |z.re| < 1 :=
      (continuous_abs.comp continuous_re).continuousAt.eventually (gt_mem_nhds (by
        simp only [Function.comp, abs_lt]; exact ⟨h1, by linarith⟩))
    filter_upwards [this] with z hz using (action_deriv A D m hz).1
  have so := second_order st ha crit (2 * y * I)
  have e : a * (2 * y * I) ^ 2 / 2 = -(2 * a * y ^ 2) := by linear_combination 2 * a * y ^ 2 * I_sq
  rw [e] at so
  have := lim.mul ((continuous_exp.tendsto _).comp so)
  rw [one_mul] at this
  refine this.congr fun b => ?_
  simp only [Function.comp]
  rw [← hs, mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one, hK, hK]

end Complex.StateHeight
