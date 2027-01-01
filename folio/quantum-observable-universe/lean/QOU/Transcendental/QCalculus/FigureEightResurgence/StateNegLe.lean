import QOU.Transcendental.QCalculus.FigureEightResurgence.StateNegEq
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelRightLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelSaddleLine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The size of the state integral at `ζ = −1/b` for real `b`

One step of the chain in `FigureEightResurgence.lean`.

On both vertical parts of the broken line the integrand is as small as on the line through the saddle. On
the segment it is at most the value at the other saddle.

Archimedean step: T3 state_neg_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The state integral at `ζ = −1/b` is at most a multiple of `b⁻¹ e^{V/(2πb²)}`** for `0 < b ≤ 1`. -/
theorem state_neg_le {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1) :
    ‖nrm b * G (-(b : ℂ)⁻¹) b‖ ≤
      (300 * Real.exp Real.pi + 4 * Real.exp (4 * Real.pi)) * (b⁻¹ * Real.exp (volR / b ^ 2)) := by
  obtain ⟨h, hh⟩ : ∃ h, h = (1 / 3 + b ^ 2) / (2 * b) := ⟨_, rfl⟩
  have pi := Real.pi_pos
  have hbi : 1 ≤ b⁻¹ := (one_le_inv₀ hb).2 hb1
  have e2 : 2 * b * h = 1 / 3 + b ^ 2 := by rw [hh]; field_simp
  have e2c : (2 * b * h : ℂ) = 1 / 3 + b ^ 2 := by
    have := congrArg (fun x : ℝ => (x : ℂ)) e2
    push_cast at this; exact this
  have bbc : (b : ℂ) * (b : ℂ)⁻¹ = 1 := mul_inv_cancel₀ (by exact_mod_cast hb.ne')
  obtain ⟨W, hW⟩ : ∃ W, W = Real.exp (-(volR / b ^ 2)) := ⟨_, rfl⟩
  have line : ∀ y : ℝ, ‖nrm b * Complex.Faddeev.stateKernel b 0 (h + y * I)‖ ≤ 2 * W * Real.exp (-(1 / 15 * |y|)) := by
    intro y
    have := kernel_saddle_line hb hb1 y (w := h + y * I) (by push_cast; linear_combination e2c)
    rwa [show |y| / 15 = 1 / 15 * |y| by ring, ← hW] at this
  have il : Integrable fun y : ℝ => 2 * W * Real.exp (-(1 / 15 * |y|)) :=
    (RamanujanMaster.integrable_exp_neg_mul_abs (by norm_num)).const_mul _
  have vl : ∫ y : ℝ, 2 * W * Real.exp (-(1 / 15 * |y|)) = 60 * W := by
    rw [integral_const_mul, integral_comp_abs (f := fun x : ℝ => Real.exp (-(1 / 15 * x)))]
    have := integral_exp_mul_Ioi (a := -(1 / 15)) (by norm_num) 0
    simp only [neg_mul, mul_zero, Real.exp_zero] at this
    rw [this]; ring
  have W0 : 0 < W := hW ▸ Real.exp_pos _
  have pos : ∀ y : ℝ, 0 ≤ 2 * W * Real.exp (-(1 / 15 * |y|)) := fun y => by positivity
  have sub : ∀ (S : Set ℝ) (c : ℝ), 0 ≤ c → ∫ y in S, c * (2 * W * Real.exp (-(1 / 15 * |y|))) ≤ c * (60 * W) := by
    intro S c hc
    rw [integral_const_mul, ← vl]
    exact mul_le_mul_of_nonneg_left (setIntegral_le_integral il (Eventually.of_forall pos)) hc
  -- the factor of the frequency
  have fac : ∀ x y : ℝ, y ≤ b / 2 → ‖exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * (x + y * I))‖ ≤ Real.exp Real.pi := by
    intro x y hy
    rw [norm_exp, show -(2 * Real.pi * I * (b : ℂ)⁻¹) * (x + y * I) =
      ((2 * Real.pi * b⁻¹ * y : ℝ) : ℂ) + ((-(2 * Real.pi * b⁻¹ * x) : ℝ) : ℂ) * I by
        push_cast; linear_combination (-(2 * Real.pi * (b : ℂ)⁻¹ * y)) * I_sq, add_re, ofReal_re, re_ofReal_mul, I_re,
      mul_zero, add_zero]
    refine Real.exp_le_exp.2 ?_
    have : 2 * Real.pi * b⁻¹ * y ≤ 2 * Real.pi * b⁻¹ * (b / 2) := by gcongr
    refine this.trans (le_of_eq ?_)
    field_simp
  rw [state_neg_eq hG hb hh, Complex.HalfStrip.broken, mul_add, mul_add]
  have p1 : ‖nrm b * ∫ y in Iic (b / 2), Complex.Faddeev.stateKernel b 0 (h + y * I) *
      exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * (h + y * I))‖ ≤ Real.exp Real.pi * (60 * W) := by
    rw [← integral_const_mul]
    refine (norm_integral_le_of_norm_le (il.integrableOn.const_mul (Real.exp Real.pi))
      ((ae_restrict_iff' measurableSet_Iic).2 (Eventually.of_forall fun y hy => ?_))).trans (sub _ _ (Real.exp_pos _).le)
    rw [← mul_assoc, norm_mul, mul_comm]
    exact mul_le_mul (fac h y hy) (line y) (norm_nonneg _) (Real.exp_pos _).le
  have p2 : ‖nrm b * ∫ y in Ioi (b / 2), Complex.Faddeev.stateKernel b 0 (((h - b⁻¹ : ℝ) : ℂ) + y * I) *
      exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * (((h - b⁻¹ : ℝ) : ℂ) + y * I))‖ ≤ 4 * (60 * W) := by
    rw [← integral_const_mul]
    refine (norm_integral_le_of_norm_le (il.integrableOn.const_mul 4)
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun y hy => ?_))).trans (sub _ _ (by norm_num))
    have s := kernel_shift_le hb (w := ((h - b⁻¹ : ℝ) : ℂ) + y * I) (by simpa using (mem_Ioi.1 hy).le)
    rw [show ((h - b⁻¹ : ℝ) : ℂ) + y * I + (b : ℂ)⁻¹ = h + y * I by push_cast; ring] at s
    calc _ ≤ ‖nrm b‖ * (4 * ‖Complex.Faddeev.stateKernel b 0 (h + y * I)‖) := by rw [norm_mul]; gcongr
      _ = 4 * ‖nrm b * Complex.Faddeev.stateKernel b 0 (h + y * I)‖ := by rw [norm_mul]; ring
      _ ≤ _ := by gcongr; exact line y
  obtain ⟨R, hR⟩ : ∃ R, R = Real.exp (3 * Real.pi) * Real.exp (volR / b ^ 2) := ⟨_, rfl⟩
  have R0 : 0 < R := by rw [hR]; positivity
  have p3 : ‖nrm b * (I * ∫ x in (h - b⁻¹)..h, Complex.Faddeev.stateKernel b 0 (x + ((b / 2 : ℝ) : ℂ) * I) *
      exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * (x + ((b / 2 : ℝ) : ℂ) * I)))‖ ≤ 4 * Real.exp Real.pi * R * b⁻¹ := by
    rw [mul_left_comm, norm_mul, norm_I, one_mul, ← intervalIntegral.integral_const_mul]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := 4 * Real.exp Real.pi * R) fun x hx => ?_).trans
      (le_of_eq (by rw [show h - (h - b⁻¹) = b⁻¹ by ring, abs_of_pos (by positivity)]))
    rw [uIoc_of_le (by linarith)] at hx
    have hx1 : 2 * b * x ≤ 1 / 3 + b ^ 2 := by rw [← e2]; have := hx.2; gcongr
    have hx0 : 1 / 3 + b ^ 2 - 2 ≤ 2 * b * x := by
      have h1 : 2 * b * (h - b⁻¹) ≤ 2 * b * x := by have := hx.1; gcongr
      have h2 : 2 * b * (h - b⁻¹) = 1 / 3 + b ^ 2 - 2 := by rw [mul_sub, e2]; field_simp
      linarith
    have e1 : 1 ≤ Real.exp Real.pi := Real.one_le_exp pi.le
    rcases le_total (b ^ 2) (2 * b * x) with hc | hc
    · have k := kernel_right_le hb (x := 2 * b * x - 1 - b ^ 2) (by linarith) (by linarith)
        (w := x + ((b / 2 : ℝ) : ℂ) * I) (by push_cast; ring)
      rw [← hR] at k
      calc _ = ‖nrm b * Complex.Faddeev.stateKernel b 0 (x + ((b / 2 : ℝ) : ℂ) * I)‖ *
            ‖exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * (x + ((b / 2 : ℝ) : ℂ) * I))‖ := by
            rw [← mul_assoc, norm_mul]
        _ ≤ R * Real.exp Real.pi := by gcongr; exact fac x _ le_rfl
        _ ≤ _ := by nlinarith [mul_pos R0 (Real.exp_pos Real.pi)]
    · have k := kernel_right_le hb (x := 2 * b * x + 1 - b ^ 2) (by linarith) (by linarith)
        (w := x + ((b / 2 : ℝ) : ℂ) * I + (b : ℂ)⁻¹) (by push_cast; linear_combination 2 * bbc)
      rw [← hR] at k
      have s := kernel_shift_le hb (w := x + ((b / 2 : ℝ) : ℂ) * I) (by simp)
      calc _ ≤ ‖nrm b‖ * (4 * ‖Complex.Faddeev.stateKernel b 0 (x + ((b / 2 : ℝ) : ℂ) * I + (b : ℂ)⁻¹)‖) := by
            rw [norm_mul]; gcongr
        _ = 4 * ‖nrm b * Complex.Faddeev.stateKernel b 0 (x + ((b / 2 : ℝ) : ℂ) * I + (b : ℂ)⁻¹)‖ := by
            rw [norm_mul]; ring
        _ ≤ 4 * R := by gcongr
        _ ≤ _ := by nlinarith
  refine (norm_add₃_le.trans (add_le_add (add_le_add p1 p2) p3)).trans ?_
  have v0 : 0 ≤ volR := by
    obtain ⟨-, h1, h2⟩ := integral_le_vol (x := 0) le_rfl zero_le_one
    exact (setIntegral_nonneg measurableSet_Ioi h1).trans h2
  have w1 : W ≤ b⁻¹ * Real.exp (volR / b ^ 2) := by
    have a : W ≤ 1 := by rw [hW]; exact Real.exp_le_one_iff.2 (by have : 0 ≤ volR / b ^ 2 := by positivity
                                                                  linarith)
    have c : 1 ≤ Real.exp (volR / b ^ 2) := Real.one_le_exp (by positivity)
    nlinarith
  have e4 : Real.exp (4 * Real.pi) = Real.exp Real.pi * Real.exp (3 * Real.pi) := by rw [← Real.exp_add]; ring_nf
  have e1 : 1 ≤ Real.exp Real.pi := Real.one_le_exp pi.le
  calc _ ≤ 300 * Real.exp Real.pi * W + 4 * Real.exp Real.pi * R * b⁻¹ := by nlinarith
    _ ≤ 300 * Real.exp Real.pi * (b⁻¹ * Real.exp (volR / b ^ 2)) + 4 * Real.exp Real.pi * R * b⁻¹ := by gcongr
    _ = _ := by rw [e4, hR]; ring

end QOU.QCalculus.FigureEightResurgence
