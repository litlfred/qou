import QOU.Transcendental.QCalculus.FigureEightResurgence.ExponentNear
import QOU.Transcendental.QCalculus.FigureEightResurgence.SecJump
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelSaddleLine
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# The leading coefficient

One step of the chain in `FigureEightResurgence.lean`.

Laplace's method on the line through the saddle. The bound on this line does not depend on `t`, so the limit
goes under the integral, and the Gaussian integral is `3^{−1/4}`.

Archimedean step: T3 state_limit
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The leading coefficient**: `J₀(√t) e^{V/(2πt)} → 3^{−1/4}` as `t → 0+`. -/
theorem state_limit {G : ℂ → ℂ → ℂ} (hG : IsState G) :
    Tendsto (fun t : ℝ => secL G (-(t : ℂ))) (𝓝[>] 0) (𝓝 (((3 : ℝ) ^ (-(1 / 4) : ℝ) : ℝ) : ℂ)) := by
  have gauss : ∫ y : ℝ, exp (-((√3 * Real.pi * y ^ 2 : ℝ) : ℂ)) = (((3 : ℝ) ^ (-(1 / 4) : ℝ) : ℝ) : ℂ) := by
    have h3 : 0 < √3 := Real.sqrt_pos.2 (by norm_num)
    have e : ∀ y : ℝ, exp (-((√3 * Real.pi * y ^ 2 : ℝ) : ℂ)) = ((Real.exp (-(√3 * Real.pi) * y ^ 2) : ℝ) : ℂ) := fun y => by
      push_cast; congr 1; ring
    simp_rw [e]
    rw [integral_complex_ofReal, integral_gaussian, show Real.pi / (√3 * Real.pi) = (√3)⁻¹ by field_simp]
    congr 1
    rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_neg (by norm_num), ← Real.rpow_mul (by norm_num)]
    norm_num
  -- the integral over the line through the saddle
  let H : ℝ → ℝ → ℂ := fun t y => exp (volR / t - ∫ s in Ioi (0 : ℝ), expo t (-(2 / 3) + (2 * y * √t : ℝ) * I) s)
  have line : ∀ t : ℝ, 0 < t → t ≤ 1 → secL G (-(t : ℂ)) = ∫ y : ℝ, H t y ∧
      (∀ y : ℝ, ‖H t y‖ ≤ 2 * Real.exp (-(1 / 15 * |y|))) ∧ AEStronglyMeasurable (H t) volume := by
    intro t t0 t1
    have hb : 0 < √t := Real.sqrt_pos.2 t0
    have hb1 : √t ≤ 1 := Real.sqrt_le_one.2 t1
    have w2 : √t ^ 2 = t := Real.sq_sqrt t0.le
    obtain ⟨-, l1, -⟩ := sec_jump hG t0 t1
    obtain ⟨b, hbt⟩ : ∃ b, b = √t := ⟨_, rfl⟩
    simp only [H]
    rw [← hbt] at hb hb1 w2 l1 ⊢
    obtain ⟨h, hh⟩ : ∃ h, h = (1 / 3 + b ^ 2) / (2 * b) := ⟨_, rfl⟩
    have h0 : 0 < h := by rw [hh]; positivity
    have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
    have q : (b + b⁻¹) / 2 - h = 1 / (3 * b) := by rw [hh]; field_simp; ring
    have e2 : 2 * b * h = 1 / 3 + b ^ 2 := by rw [hh]; field_simp
    have e2c : (2 * b * h : ℂ) = 1 / 3 + b ^ 2 := by
      have := congrArg (fun x : ℝ => (x : ℂ)) e2
      push_cast at this; exact this
    have q0 : 0 < 1 / (3 * b) := by positivity
    have pt : ∀ y : ℝ, nrm b * Complex.Faddeev.stateKernel b 0 (h + y * I) * exp (volR / t) =
        exp (volR / t - ∫ s in Ioi (0 : ℝ), expo t (-(2 / 3) + (2 * y * b : ℝ) * I) s) := by
      intro y
      rw [kernel_eq_exp hb (by simpa using h0) (by
        simp only [add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
        have := inv_pos.2 hb; linarith), ← exp_add, w2,
        show (2 * b * (h + y * I) - 1 - b ^ 2 : ℂ) = -(2 / 3) + (2 * y * b : ℝ) * I by
          push_cast; linear_combination e2c]
      congr 1; ring
    refine ⟨?_, fun y => ?_, ?_⟩
    · rw [l1, J0, state_eq_line hG (by simpa using hb) h0 (by rw [Q, zero_re, abs_zero, q]; exact q0),
        Complex.Faddeev.lineState, ← integral_const_mul, ← integral_mul_const]
      exact integral_congr_ae (Eventually.of_forall pt)
    · rw [← pt, norm_mul, norm_exp, show (volR / t : ℂ) = ((volR / t : ℝ) : ℂ) by push_cast; rfl, ofReal_re]
      have k := kernel_saddle_line hb hb1 y (w := h + y * I) (by push_cast; linear_combination e2c)
      rw [w2] at k
      calc _ ≤ 2 * Real.exp (-(volR / t)) * Real.exp (-(|y| / 15)) * Real.exp (volR / t) := by gcongr
        _ = 2 * Real.exp (-(|y| / 15)) * (Real.exp (-(volR / t)) * Real.exp (volR / t)) := by ring
        _ = _ := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]; ring_nf
    · have i := (lineState_eq (b := b) (ζ := 0) (by simpa using hb) h0 le_rfl (by rw [Q, zero_re, abs_zero, q]; exact q0)).1
      exact ((i.aestronglyMeasurable.const_mul _).mul_const _).congr (Eventually.of_forall pt)
  rw [← gauss]
  have dc : Tendsto (fun t : ℝ => ∫ y : ℝ, H t y) (𝓝[>] 0) (𝓝 (∫ y : ℝ, exp (-((√3 * Real.pi * y ^ 2 : ℝ) : ℂ)))) := by
    have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, 0 < t ∧ t ≤ 1 := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with t h1 h2
        using ⟨h1, h2⟩
    refine tendsto_integral_filter_of_dominated_convergence (fun y => 2 * Real.exp (-(1 / 15 * |y|))) ?_ ?_
      ((RamanujanMaster.integrable_exp_neg_mul_abs (by norm_num)).const_mul 2) (Eventually.of_forall fun y => ?_)
    · filter_upwards [ev] with t ht using (line t ht.1 ht.2).2.2
    · filter_upwards [ev] with t ht using Eventually.of_forall (line t ht.1 ht.2).2.1
    · obtain ⟨K, hK⟩ := exponent_near y
      refine (continuous_exp.tendsto _).comp ?_
      rw [tendsto_iff_norm_sub_tendsto_zero]
      have t0 : Tendsto (fun t : ℝ => √t * K) (𝓝[>] 0) (𝓝 0) := by
        have : Continuous fun t : ℝ => √t * K := by fun_prop
        simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
      refine squeeze_zero' (Eventually.of_forall fun t => norm_nonneg _) ?_ t0
      filter_upwards [ev] with t ht
      rw [sub_neg_eq_add]; exact hK t ht.1 ht.2
  refine dc.congr' ?_
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with t h1 h2
  exact (line t h1 h2).1.symm

end QOU.QCalculus.FigureEightResurgence
