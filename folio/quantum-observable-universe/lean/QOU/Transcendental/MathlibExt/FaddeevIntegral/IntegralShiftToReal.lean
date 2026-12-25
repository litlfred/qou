/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `integral_shift_to_real`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric intervalIntegral

namespace Complex.Faddeev

/-- shifting a horizontal line down to the real axis -/
theorem integral_shift_to_real {R : ℂ → ℂ} {U : Set ℂ} {c C X : ℝ} (hc : 0 < c)
    (hsub : ∀ s : ℂ, 0 ≤ s.im → s.im ≤ c → s ∈ U) (hU : IsOpen U) (hR : DifferentiableOn ℂ R U)
    (hb : ∀ s : ℂ, 0 ≤ s.im → s.im ≤ c → X ≤ |s.re| → ‖R s‖ ≤ C / s.re ^ 2) :
    (∀ y, 0 ≤ y → y ≤ c → Integrable fun x : ℝ => R (x + y * I)) ∧
    ∫ x : ℝ, R (x + c * I) = ∫ x : ℝ, R x := by
  have hint : ∀ y, 0 ≤ y → y ≤ c → Integrable fun x : ℝ => R (x + y * I) := by
    intro y h0 h1
    have hcont : Continuous fun x : ℝ => R (x + y * I) := by
      rw [continuous_iff_continuousAt]; intro x
      have hm : (x : ℂ) + y * I ∈ U := hsub _ (by simpa using h0) (by simpa using h1)
      exact ContinuousAt.comp (g := R) (f := fun x : ℝ => (x : ℂ) + y * I)
        (hR.differentiableAt (hU.mem_nhds hm)).continuousAt (by fun_prop)
    -- compare with 1/(1+x²)
    obtain ⟨M, hM⟩ := (isCompact_Icc (a := -(|X| + 1)) (b := |X| + 1)).exists_bound_of_continuousOn hcont.continuousOn
    refine ((integrable_inv_one_add_sq).const_mul (|M| * (1 + (|X| + 1) ^ 2) + 2 * |C|)).mono'
      hcont.aestronglyMeasurable (Eventually.of_forall fun x => ?_)
    have hp : 0 < 1 + x ^ 2 := by positivity
    rw [← div_eq_mul_inv, le_div_iff₀ hp]
    have hX := abs_nonneg X
    rcases le_or_gt |x| (|X| + 1) with h | h
    · have h2 := (hM x (abs_le.1 h)).trans (le_abs_self M)
      have h3 : x ^ 2 ≤ (|X| + 1) ^ 2 := by rw [← sq_abs x]; gcongr
      calc _ ≤ |M| * (1 + (|X| + 1) ^ 2) := by gcongr
        _ ≤ _ := by linarith [abs_nonneg C]
    · have h2 := hb ((x : ℂ) + y * I) (by simpa using h0) (by simpa using h1)
        (by simp; linarith [le_abs_self X])
      have h3 : 1 ≤ x ^ 2 := by rw [← sq_abs]; nlinarith
      have h4 : ‖R (x + y * I)‖ ≤ |C| / x ^ 2 := h2.trans (by simp; gcongr; exact le_abs_self C)
      calc _ ≤ |C| / x ^ 2 * (1 + x ^ 2) := by gcongr
        _ ≤ |C| / x ^ 2 * (2 * x ^ 2) := by gcongr; linarith
        _ = 2 * |C| := by
          have hx0 : x ^ 2 ≠ 0 := by positivity
          rw [mul_left_comm, div_mul_cancel₀ _ hx0]
        _ ≤ _ := by have : 0 ≤ |M| * (1 + (|X| + 1) ^ 2) := by positivity
                    linarith
  refine ⟨hint, ?_⟩
  have i0 : Integrable fun x : ℝ => R x := by simpa using hint 0 le_rfl hc.le
  have ic := hint c hc.le le_rfl
  have hrect : ∀ T : ℝ, 0 ≤ T → (∫ x in (-T)..T, R x) - (∫ x in (-T)..T, R (x + c * I))
      = -(I * (∫ y in (0:ℝ)..c, R (T + y * I))) + I * (∫ y in (0:ℝ)..c, R ((-T : ℝ) + y * I)) := by
    intro T hT
    have := integral_boundary_rect_eq_zero_of_differentiableOn R (⟨-T, 0⟩ : ℂ) (⟨T, c⟩ : ℂ)
      (hR.mono fun s hs => by
        have h2 := hs.2
        simp only [mem_preimage, uIcc_of_le hc.le] at h2
        exact hsub s h2.1 h2.2)
    simp only [ofReal_zero, zero_mul, add_zero, smul_eq_mul] at this
    linear_combination this
  have hv : ∀ ε : ℝ, |ε| = 1 → Tendsto (fun T : ℝ => ∫ y in (0:ℝ)..c, R ((ε * T : ℝ) + y * I)) atTop (𝓝 0) := by
    intro ε hε
    have hbd : Tendsto (fun T : ℝ => C / T ^ 2 * |c - 0|) atTop (𝓝 0) := by
      simpa using ((tendsto_pow_atTop two_ne_zero).const_div_atTop C).mul_const |c - 0|
    refine squeeze_zero_norm' ?_ hbd
    filter_upwards [eventually_ge_atTop (max X 0)] with T hT
    have h2 : |ε * T| = T := by rw [abs_mul, hε, one_mul, abs_of_nonneg ((le_max_right _ _).trans hT)]
    refine norm_integral_le_of_norm_le_const fun y hy => ?_
    rw [uIoc_of_le hc.le] at hy
    have h3 := hb ((ε * T : ℝ) + y * I) (by simpa using hy.1.le) (by simpa using hy.2)
      (by simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self, add_zero]
          rw [h2]; exact (le_max_left _ _).trans hT)
    refine h3.trans (le_of_eq ?_)
    simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self, add_zero]
    rw [← sq_abs, h2]
  have l1 := (intervalIntegral_tendsto_integral i0 tendsto_neg_atTop_atBot tendsto_id).sub
    (intervalIntegral_tendsto_integral ic tendsto_neg_atTop_atBot tendsto_id)
  have l2 := (((hv 1 (by simp)).const_mul I).neg).add ((hv (-1) (by simp)).const_mul I)
  have h := tendsto_nhds_unique (l1.congr' ((eventually_ge_atTop 0).mono fun T hT => by
    have := hrect T hT; simpa using this)) (by simpa using l2)
  exact (sub_eq_zero.1 h).symm

end Complex.Faddeev
