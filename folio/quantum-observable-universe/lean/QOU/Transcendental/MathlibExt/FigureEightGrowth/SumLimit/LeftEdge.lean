import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.HalfSinhInvEq

/-!
# The limit of the sum: `left_edge`

A step of `SumLimit`.

Archimedean step: T3 left_edge
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- the left edge, by Laplace's method -/
theorem left_edge (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) :
    Tendsto (fun N : ℕ => (√N : ℂ) * ((∫ y in (0 : ℝ)..(2 * Real.pi), sumKernel u N (y * I)) *
      exp (-(N * rateB u * growthG u (2 * Real.pi - saddleAngle u))))) atTop
      (𝓝 (halfSinhInv u * (2 * Real.pi / ((2 * Real.sin (saddleAngle u) : ℝ) * rateB u)) ^
          (1 / 2 : ℂ))) := by
  have hpi := Real.pi_pos
  have hp := xiOf_norm_pos hu
  have hm := saddleAngle_mem hu hu1
  have hm2 := hm.2
  set y₀ := 2 * Real.pi - saddleAngle u with hy0
  have hsin : 0 < Real.sin (saddleAngle u) := Real.sin_pos_of_pos_of_lt_pi hm.1 (by linarith)
  obtain ⟨c, hc, hmax⟩ := growthG_quadratic hu hu1
  obtain ⟨C, hC, hI⟩ := interp_half_eq hu
  have hre : (-(2 * Real.pi) / xiOf u : ℂ).re ≠ 0 := by
    rw [kernel_axis_re]; exact neg_ne_zero.2 (by positivity)
  obtain ⟨k, hk, hker⟩ := exists_kernel_lower hre
  have hGc : Continuous (growthG u) :=
    continuous_iff_continuousAt.2 fun y => (hasDerivAt_growthG hu y).continuousAt
  set F : ℕ → ℝ → ℂ := fun N y => sumKernel u N (y * I) * exp (-(N * rateB u * growthG u y)) with hF
  have hkn : ∀ (N : ℕ) (y : ℝ), k ≤ ‖1 + exp (2 * Real.pi * I * (y * I) / (xiOf u / N))‖ :=
      fun N y => by
    rw [kernel_axis]; exact (hker (N * y)).1
  have hform : ∀ N : ℕ, 0 < N → ∀ y : ℝ, ∃ r : ℂ, ‖r‖ ≤ C / N ∧
      F N y = exp r * halfSinhInv u * (1 + exp (2 * Real.pi * I * (y * I) / (xiOf u / N)))⁻¹ :=
          fun N hN y => by
    obtain ⟨r, -, hr, e⟩ := hI N hN (y * I) (by simp) (by simpa using hu.le)
    refine ⟨r, hr (by simp), ?_⟩
    have : exp (N * rateB u * growthG u y) * exp (-(N * rateB u * growthG u y)) = 1 := by
      rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
    rw [hF]; dsimp only
    unfold sumKernel halfSinhInv
    rw [e, growth_factor, Complex.exp_add]
    linear_combination (exp r * (exp (-(u / 2)) / (1 - exp (-u))) *
      (1 + exp (2 * Real.pi * I * (y * I) / (xiOf u / N)))⁻¹) * this
  have hL := complex_laplace (G := growthG u) (a := 0) (b := 2 * Real.pi) (y₀ := y₀) (c := c)
    (κ := 2 * Real.sin (saddleAngle u)) (K := Real.exp C * ‖halfSinhInv u‖ * k⁻¹) (β := rateB u)
    (A := halfSinhInv u) (F := F) (by positivity) ⟨by linarith, by linarith [hm.1]⟩ hc
        (by positivity)
    (by rw [rateB_re]; positivity) hGc.continuousOn hmax (growthG_second hu hu1) ?_ ?_ ?_
  · refine hL.congr fun N => ?_
    congr 1
    rw [← intervalIntegral.integral_mul_const]
    refine intervalIntegral.integral_congr fun y _ => ?_
    simp only [hF]
    have : exp (N * rateB u * (growthG u y - growthG u y₀)) * exp (-(N * rateB u * growthG u y)) =
        exp (-(N * rateB u * growthG u y₀)) := by rw [← Complex.exp_add]; congr 1; ring
    linear_combination (sumKernel u N (y * I)) * this
  · filter_upwards [eventually_gt_atTop 0] with N hN
    refine Continuous.continuousOn ?_
    rw [hF]
    refine Continuous.mul ?_ (by fun_prop)
    unfold sumKernel
    refine Continuous.mul ?_ (Continuous.inv₀ (by fun_prop) fun y => norm_pos_iff.1
        (hk.trans_le (hkn N y)))
    refine continuous_iff_continuousAt.2 fun y => ?_
    exact (differentiableAt_interp_half hu hN (w := y * I) (by simpa using hu.le)).continuousAt.comp
      (f := fun y : ℝ => (y : ℂ) * I) (by fun_prop)
  · filter_upwards [eventually_gt_atTop 0] with N hN y _
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
    obtain ⟨r, hr, e⟩ := hform N hN y
    rw [e, norm_mul, norm_mul, norm_inv, norm_exp]
    have h1 : r.re ≤ C := (re_le_norm r).trans (hr.trans (div_le_self hC.le hN1))
    have h2 := inv_anti₀ hk (hkn N y)
    gcongr
  · intro t
    have hs : Tendsto (fun N : ℕ => y₀ + t / √(N : ℝ)) atTop (𝓝 y₀) := by
      have : Tendsto (fun N : ℕ => t / √(N : ℝ)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop ((tendsto_atTop_atTop.2 fun b => ⟨b ^ 2, fun x hx =>
          (le_abs_self b).trans (Real.abs_le_sqrt hx)⟩ : Tendsto Real.sqrt atTop atTop).comp
          tendsto_natCast_atTop_atTop)
      simpa using this.const_add y₀
    have hy0p : 0 < y₀ := by linarith
    -- the kernel tends to 1
    have h1 : Tendsto (fun N : ℕ => exp (2 * Real.pi * I *
        (((y₀ + t / √N : ℝ) : ℂ) * I) / (xiOf u / N)))
        atTop (𝓝 0) := by
      rw [tendsto_zero_iff_norm_tendsto_zero]
      have h2 : Tendsto (fun N : ℕ => (N : ℝ) * (y₀ + t / √N)) atTop atTop :=
        Tendsto.atTop_mul_pos hy0p tendsto_natCast_atTop_atTop hs
      have hb : 0 < 2 * Real.pi * u / ‖xiOf u‖ ^ 2 := by positivity
      have h3 := Real.tendsto_exp_neg_atTop_nhds_zero.comp (h2.const_mul_atTop hb)
      refine h3.congr fun N => ?_
      rw [kernel_axis, norm_exp, Complex.re_mul_ofReal, kernel_axis_re]
      simp only [Function.comp]; congr 1; ring
    choose! r hr he using hform
    have h4 : Tendsto (fun N : ℕ => r N (y₀ + t / √N)) atTop (𝓝 0) := by
      refine squeeze_zero_norm' ?_ (tendsto_const_div_atTop_nhds_zero_nat C)
      filter_upwards [eventually_gt_atTop 0] with N hN
      exact hr N hN _
    have h5 := (((Complex.continuous_exp.tendsto 0).comp h4).mul_const (halfSinhInv u)).mul
      ((h1.const_add 1).inv₀ (by norm_num))
    rw [Complex.exp_zero, one_mul, add_zero, inv_one, mul_one] at h5
    refine h5.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    exact (he N hN _).symm

end MathlibExt.FigureEightGrowth
