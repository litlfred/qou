import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-!
# Laplace's method with a complex large parameter

The exponent is `N β G` with `G` real and `Re β > 0`, and the amplitude depends on `N`.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 complex_laplace
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

/-- **Laplace's method with a complex large parameter** `N β`, `Re β > 0`. -/
theorem complex_laplace {G : ℝ → ℝ} {a b y₀ c κ K : ℝ} {β A : ℂ} {F : ℕ → ℝ → ℂ}
    (hab : a ≤ b) (hy : y₀ ∈ Ioo a b) (hc : 0 < c) (hκ : 0 < κ) (hβ : 0 < β.re)
    (hG : ContinuousOn G (Icc a b))
    (hmax : ∀ y ∈ Icc a b, G y ≤ G y₀ - c * (y - y₀) ^ 2)
    (hder : Tendsto (fun y => (G y - G y₀) / (y - y₀) ^ 2) (𝓝[≠] y₀) (𝓝 (-(κ / 2))))
    (hF : ∀ᶠ N in atTop, ContinuousOn (F N) (Icc a b))
    (hK : ∀ᶠ N in atTop, ∀ y ∈ Icc a b, ‖F N y‖ ≤ K)
    (hA : ∀ t : ℝ, Tendsto (fun N : ℕ => F N (y₀ + t / √N)) atTop (𝓝 A)) :
    Tendsto (fun N : ℕ => (√N : ℂ) * ∫ y in a..b, exp (N * β * (G y - G y₀)) * F N y) atTop
      (𝓝 (A * (2 * Real.pi / (κ * β)) ^ (1 / 2 : ℂ))) := by
  set g : ℕ → ℝ → ℂ := fun N => (Icc a b).indicator fun y => exp (N * β * (G y - G y₀)) * F N y
    with hg
  have hgm : ∀ᶠ N in atTop, Measurable (g N) := by
    filter_upwards [hF] with N hN
    have hc1 : ContinuousOn (fun y => exp (N * β * (G y - G y₀)) * F N y) (Icc a b) := by
      refine ContinuousOn.mul ?_ hN
      refine Complex.continuous_exp.comp_continuousOn (continuousOn_const.mul ?_)
      exact (Complex.continuous_ofReal.comp_continuousOn hG).sub continuousOn_const
    refine measurable_of_restrict_of_restrict_compl (measurableSet_Icc (a := a) (b := b)) ?_ ?_
    · have : (Icc a b).domRestrict (g N) =
          (Icc a b).domRestrict fun y => exp (N * β * (G y - G y₀)) * F N y := by
        funext y; simp [hg]
      rw [this]; exact (continuousOn_iff_continuous_domRestrict.1 hc1).measurable
    · have : (Icc a b)ᶜ.domRestrict (g N) = fun _ => (0 : ℂ) := by
        funext y; 
        have := y.2
        simp only [hg, domRestrict_apply]
        exact indicator_of_notMem this _
      rw [this]; exact measurable_const
  have h1 : ∀ᶠ N : ℕ in atTop, (√N : ℂ) * ∫ y in a..b, exp (N * β * (G y - G y₀)) * F N y =
      ∫ t : ℝ, g N (y₀ + t / √N) := by
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hN' : 0 < √(N : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hN)
    rw [Measure.integral_comp_div (fun s => g N (y₀ + s)) (√(N : ℝ)), abs_of_pos hN',
      integral_add_left_eq_self (g N) y₀, hg, integral_indicator measurableSet_Icc,
      integral_Icc_eq_integral_Ioc, intervalIntegral.integral_of_le hab, Complex.real_smul]
  have hK0 : 0 ≤ K := by
    obtain ⟨N, hN⟩ := hK.exists
    exact (norm_nonneg _).trans (hN y₀ ⟨hy.1.le, hy.2.le⟩)
  have hs : ∀ t : ℝ, Tendsto (fun N : ℕ => t / √(N : ℝ)) atTop (𝓝 0) := fun t =>
    tendsto_const_nhds.div_atTop ((tendsto_atTop_atTop.2 fun b => ⟨b ^ 2, fun x hx =>
      (le_abs_self b).trans (Real.abs_le_sqrt hx)⟩ : Tendsto Real.sqrt atTop atTop).comp
      tendsto_natCast_atTop_atTop)
  have h2 : Tendsto (fun N : ℕ => ∫ t : ℝ, g N (y₀ + t / √N)) atTop
      (𝓝 (∫ t : ℝ, exp (-(κ * β / 2) * t ^ 2) * A)) := by
    refine tendsto_integral_filter_of_dominated_convergence
      (fun t : ℝ => K * Real.exp (-(β.re * c) * t ^ 2)) ?_ ?_ ?_ ?_
    · filter_upwards [hgm] with N hN
      exact (hN.comp (by fun_prop)).aestronglyMeasurable
    · filter_upwards [hK, eventually_gt_atTop 0] with N hN h0
      have h0' : (0 : ℝ) < N := by exact_mod_cast h0
      refine Eventually.of_forall fun t => ?_
      rw [hg]; dsimp only
      by_cases h : y₀ + t / √N ∈ Icc a b
      · rw [indicator_of_mem h, norm_mul, mul_comm K]
        refine mul_le_mul ?_ (hN _ h) (norm_nonneg _) (Real.exp_pos _).le
        rw [norm_exp, Real.exp_le_exp]
        have e : ((N : ℂ) * β * (G (y₀ + t / √N) - G y₀)).re = N * β.re *
            (G (y₀ + t / √N) - G y₀) := by
          have : (N : ℂ) * β * (G (y₀ + t / √N) - G y₀) =
            ((N * (G (y₀ + t / √N) - G y₀) : ℝ) : ℂ) * β := by push_cast; ring
          rw [this, Complex.re_ofReal_mul]; ring
        rw [e]
        have h3 := hmax _ h
        have h4 : (y₀ + t / √N - y₀) ^ 2 = t ^ 2 / N := by
          rw [add_sub_cancel_left, div_pow, Real.sq_sqrt h0'.le]
        rw [h4] at h3
        have h5 : N * β.re * (G (y₀ + t / √N) - G y₀) ≤ N * β.re * (-(c * (t ^ 2 / N))) := by
          refine mul_le_mul_of_nonneg_left (by linarith) (by positivity)
        refine h5.trans (le_of_eq ?_)
        field_simp
      · rw [indicator_of_notMem h, norm_zero]; positivity
    · exact (integrable_exp_neg_mul_sq (mul_pos hβ hc)).const_mul K
    · refine Eventually.of_forall fun t => ?_
      have hin : ∀ᶠ N : ℕ in atTop, y₀ + t / √N ∈ Icc a b := by
        have : Tendsto (fun N : ℕ => y₀ + t / √(N : ℝ)) atTop (𝓝 (y₀ + 0)) := (hs t).const_add _
        rw [add_zero] at this
        exact this (Icc_mem_nhds hy.1 hy.2)
      have hexp : Tendsto (fun N : ℕ => (N : ℝ) * (G (y₀ + t / √N) - G y₀)) atTop
          (𝓝 (-(κ / 2) * t ^ 2)) := by
        rcases eq_or_ne t 0 with rfl | ht
        · simp
        · have : Tendsto (fun N : ℕ => y₀ + t / √(N : ℝ)) atTop (𝓝[≠] y₀) := by
            refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
            · have : Tendsto (fun N : ℕ => y₀ + t / √(N : ℝ)) atTop (𝓝 (y₀ + 0)) :=
                (hs t).const_add _
              rwa [add_zero] at this
            · filter_upwards [eventually_gt_atTop 0] with N hN
              have : 0 < √(N : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hN)
              simp [ht, this.ne']
          refine ((hder.comp this).mul_const (t ^ 2)).congr' ?_
          filter_upwards [eventually_gt_atTop 0] with N hN
          have h0' : (0 : ℝ) < N := by exact_mod_cast hN
          simp only [Function.comp]
          rw [add_sub_cancel_left, div_pow, Real.sq_sqrt h0'.le]
          field_simp
      have h6 : Tendsto (fun N : ℕ => exp (N * β * (G (y₀ + t / √N) - G y₀)) * F N (y₀ + t / √N))
          atTop
          (𝓝 (exp (-(κ * β / 2) * t ^ 2) * A)) := by
        refine Tendsto.mul ?_ (hA t)
        have h7 := (Complex.continuous_ofReal.tendsto _).comp hexp
        have h8 := (Complex.continuous_exp.tendsto _).comp (h7.mul_const β)
        refine (h8.congr fun N => ?_).trans_eq ?_
        · simp only [Function.comp]; congr 1; push_cast; ring
        · congr 2; push_cast; ring
      refine h6.congr' ?_
      filter_upwards [hin] with N hN
      rw [hg]; dsimp only; rw [indicator_of_mem hN]
  have hb : 0 < (κ * β / 2 : ℂ).re := by
    have : (κ * β / 2 : ℂ) = ((κ / 2 : ℝ) : ℂ) * β := by push_cast; ring
    rw [this, Complex.re_ofReal_mul]; positivity
  have h9 : ∫ t : ℝ, exp (-(κ * β / 2) * t ^ 2) * A = A *
      (2 * Real.pi / (κ * β)) ^ (1 / 2 : ℂ) := by
    rw [integral_mul_const, integral_gaussian_complex hb, mul_comm]
    congr 2; field_simp
  rw [← h9]
  exact h2.congr' (h1.mono fun N h => h.symm)

end MathlibExt.FigureEightGrowth
