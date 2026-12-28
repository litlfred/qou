import QOU.Transcendental.MathlibExt.StateHeight.SegmentLe
import QOU.Transcendental.MathlibExt.StateHeight.PowKernelLineLe
import QOU.Transcendental.MathlibExt.PowerStateExtension.PowStateNegEq

/-!
# The size of the state integral of the mirror image of 5_2 at -1/b

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_state_neg_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open MeasureTheory Set Filter Topology Complex.Faddeev in
/-- **The state integral with `φ_b(w)³ e^{−πi(w² − Qw)}` at `ζ = −1/b`** is at most a multiple of `b⁻¹ e^{−Re action(z₀)/b²}` for
small real `b > 0`, where `z₀` is the critical point for `ζ = 0`. The path is broken at the height of `z₀`. -/
theorem norm_state_neg_le {G : ℂ → ℂ → ℂ} (hG : IsPower 1 2 G) {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0) (h3 : 0 < z₀.im)
    (h4 : z₀.im ≤ 1 / 6) (crit : actionDer 1 2 0 z₀ = 0) : ∃ C : ℝ, ∀ b : ℝ, 0 < b → b ^ 2 ≤ z₀.im → 3 * b ^ 2 ≤ 1 + z₀.re →
      ‖G (-(b : ℂ)⁻¹) b‖ ≤ C * (b⁻¹ * Real.exp (-(action 1 2 0 z₀).re / b ^ 2)) := by
  have pi := Real.pi_pos
  obtain ⟨g, ig, g0, hg⟩ := powKernel_line_le (A := 1) (D := 2) (by norm_num) h1 h2 crit
  obtain ⟨C, C0, hC⟩ := segment_le h1 h2 h3 h4 crit
  obtain ⟨M, hM⟩ : ∃ M, M = ∫ y, g y := ⟨_, rfl⟩
  have M0 : 0 ≤ M := hM ▸ integral_nonneg g0
  refine ⟨M + 8 * M + C, fun b hb b1 b2 => ?_⟩
  have hτ : 0 < b ^ 2 := by positivity
  have lt1 : b < 1 := by nlinarith
  have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have bi : 1 < b⁻¹ := (one_lt_inv₀ hb).2 lt1
  obtain ⟨h, hh⟩ : ∃ h, h = (1 + b ^ 2 + z₀.re) / (2 * b) := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = z₀.im / (2 * b) := ⟨_, rfl⟩
  have e2 : 2 * b * h = 1 + b ^ 2 + z₀.re := by rw [hh]; field_simp
  have ev : 2 * b * v = z₀.im := by rw [hv]; field_simp
  have h0 : 0 < h := by rw [hh]; apply div_pos <;> nlinarith
  have hlt : h < (b + b⁻¹) / 2 := by
    have : (b + b⁻¹) / 2 = (1 + b ^ 2) / (2 * b) := by field_simp; ring
    rw [this, hh]; exact div_lt_div_of_pos_right (by linarith) (by positivity)
  have vb : b / 2 ≤ v := by rw [hv, div_le_div_iff₀ two_pos (by positivity)]; nlinarith
  obtain ⟨W, hW⟩ : ∃ W, W = Real.exp ((action 1 2 0 z₀).re / b ^ 2) := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R, R = Real.exp (-(action 1 2 0 z₀).re / b ^ 2) := ⟨_, rfl⟩
  have R0 : 0 < R := hR ▸ Real.exp_pos _
  have W0 : 0 < W := hW ▸ Real.exp_pos _
  -- the two values of the action
  have two : (action 1 2 0 z₀).re + Real.pi * z₀.im ≤ -(action 1 2 0 z₀).re := by
    have := action_left h1 h2 h3 h4 crit h1 le_rfl
    rwa [re_add_im, re_action_neg_one] at this
  have WR : W * Real.exp (2 * Real.pi * b⁻¹ * v) ≤ R := by
    rw [hW, hR, ← Real.exp_add, show 2 * Real.pi * b⁻¹ * v = Real.pi * z₀.im / b ^ 2 by rw [hv]; field_simp, ← add_div]
    gcongr
  have WR' : W ≤ R := by
    refine le_trans ?_ WR
    have v0 : 0 < v := by linarith
    exact le_mul_of_one_le_right W0.le (Real.one_le_exp (by positivity))
  have line : ∀ y : ℝ, ‖powKernel 1 2 b 0 (h + y * I)‖ ≤ g (y - v) * W := by
    intro y
    have := hg b hb lt1.le (y - v)
    rwa [← hh, ← hv, sub_add_cancel, ofReal_zero, zero_div, ← hW] at this
  have igv : Integrable fun y => g (y - v) := ig.comp_sub_right v
  have sub : ∀ (S : Set ℝ) (c : ℝ), 0 ≤ c → ∫ y in S, g (y - v) * c ≤ M * c := by
    intro S c hc
    rw [integral_mul_const, hM, ← integral_sub_right_eq_self g v]
    exact mul_le_mul_of_nonneg_right (setIntegral_le_integral igv (Eventually.of_forall fun y => g0 _)) hc
  have ker : ∀ w : ℂ, powKernel 1 2 b 0 w * exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * w) = powKernel 1 2 b (-(b : ℂ)⁻¹) w := by
    intro w
    rw [powKernel, powKernel, mul_zero, zero_mul, exp_zero, mul_one]; congr 2; ring
  rw [pow_state_neg_eq (A := 1) (D := 2) rfl le_rfl (by norm_num) hG hb lt1 h0 hlt vb, Complex.HalfStrip.broken]
  simp only [ker]
  have p1 : ‖∫ y in Iic v, powKernel 1 2 b (-(b : ℂ)⁻¹) (h + y * I)‖ ≤ M * R := by
    refine (norm_integral_le_of_norm_le (igv.integrableOn.mul_const R)
      ((ae_restrict_iff' measurableSet_Iic).2 (Eventually.of_forall fun y hy => ?_))).trans (sub _ _ R0.le)
    have f : ‖exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * (h + y * I))‖ ≤ Real.exp (2 * Real.pi * b⁻¹ * v) := by
      rw [norm_exp, show -(2 * Real.pi * I * (b : ℂ)⁻¹) * (h + y * I) =
        ((2 * Real.pi * b⁻¹ * y : ℝ) : ℂ) + ((-(2 * Real.pi * b⁻¹ * h) : ℝ) : ℂ) * I by
          push_cast; linear_combination (-(2 * Real.pi * (b : ℂ)⁻¹ * y)) * I_sq, add_re, ofReal_re, re_ofReal_mul, I_re,
        mul_zero, add_zero]
      have := mem_Iic.1 hy
      gcongr
    rw [← ker, norm_mul]
    calc _ ≤ g (y - v) * W * Real.exp (2 * Real.pi * b⁻¹ * v) :=
          mul_le_mul (line y) f (norm_nonneg _) (mul_nonneg (g0 _) W0.le)
      _ = g (y - v) * (W * Real.exp (2 * Real.pi * b⁻¹ * v)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left WR (g0 _)
  have p2 : ‖∫ y in Ioi v, powKernel 1 2 b (-(b : ℂ)⁻¹) (((h - b⁻¹ : ℝ) : ℂ) + y * I)‖ ≤ M * (8 * R) := by
    refine (norm_integral_le_of_norm_le (igv.integrableOn.mul_const (8 * R))
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun y hy => ?_))).trans (sub _ _ (by positivity))
    have s := shift_inv_le hb (w := ((h - b⁻¹ : ℝ) : ℂ) + y * I) (by simpa using vb.trans (mem_Ioi.1 hy).le)
    rw [show ((h - b⁻¹ : ℝ) : ℂ) + y * I + (b : ℂ)⁻¹ = h + y * I by push_cast; ring] at s
    calc _ ≤ 8 * (g (y - v) * W) := s.trans (by gcongr; exact line y)
      _ ≤ 8 * (g (y - v) * R) := by gcongr; exact g0 _
      _ = _ := by ring
  have p3 : ‖I * ∫ x in (h - b⁻¹)..h, powKernel 1 2 b (-(b : ℂ)⁻¹) (x + v * I)‖ ≤ C * R * b⁻¹ := by
    rw [norm_mul, norm_I, one_mul]
    refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := C * R) fun x hx => ?_).trans
      (le_of_eq (by rw [show h - (h - b⁻¹) = b⁻¹ by ring, abs_of_pos (by positivity)]))
    rw [uIoc_of_le (by linarith)] at hx
    have t1 : 2 * b * (h - b⁻¹) ≤ 2 * b * x := by have := hx.1; gcongr
    have t2 : 2 * b * x ≤ 2 * b * h := by have := hx.2; gcongr
    have t3 : 2 * b * (h - b⁻¹) = 2 * b * h - 2 := by field_simp
    rw [hR]
    refine hC b hb b1 b2 (2 * b * x - 1 - b ^ 2) (by linarith) (by linarith) _ ?_
    rw [← ev]; push_cast; ring
  refine (norm_add₃_le.trans (add_le_add (add_le_add p1 p2) p3)).trans ?_
  have q : R ≤ b⁻¹ * R := by nlinarith
  calc _ = (M + 8 * M) * R + C * (b⁻¹ * R) := by ring
    _ ≤ (M + 8 * M) * (b⁻¹ * R) + C * (b⁻¹ * R) := by gcongr
    _ = _ := by rw [hR]; ring

end Complex.StateHeight
