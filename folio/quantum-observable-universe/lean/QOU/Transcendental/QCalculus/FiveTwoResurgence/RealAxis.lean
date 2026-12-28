import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.QCalculus.FiveTwoResurgence.StConj
import QOU.Transcendental.MathlibExt.StateHeight.NormPowLineLe
import QOU.Transcendental.MathlibExt.StateHeight.NormPowLineNegLe
import QOU.Transcendental.MathlibExt.StateHeight.NormStateNegLe
import QOU.Transcendental.MathlibExt.StateAxis.CritIm
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq

/-!
# The integrals on the positive real axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 real_axis
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.StateHeight in
/-- **All integrals for real `b = √t`**, with the exponents `Re e₀ < 0`, `−Re e₀`, `0`, where `e₀ = expo z`. -/
theorem real_axis {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') :
    ∃ C : ℝ, ∀ t : ℝ, 0 < t → t ≤ 1 / 10 →
      t ^ 10 * (‖st G' 0 (√t : ℝ)‖ * Real.exp (-(expo z).re / t)) ≤ C ∧
      t ^ 10 * (‖st G' (-1) (√t : ℝ)‖ * Real.exp ((expo z).re / t)) ≤ C ∧
      t ^ 10 * ‖st G (-1) (√t : ℝ)‖ ≤ C ∧
      (∀ m : ℤ, ‖st G (-m) (√t : ℝ)‖ = ‖st G' m (√t : ℝ)‖) ∧
      ‖st G' 0 (√t : ℝ)‖ * Real.exp (-(expo z).re / t) ≤ C := by
  have ev : (expo z).re = (action 1 2 0 z).re := by simp [expo]
  obtain ⟨y1, y2⟩ := Complex.StateAxis.crit_im h.p1 h.p2 h.im
  have x1 := h.re1
  have x2 := h.re2
  obtain ⟨C₀, h₀⟩ := norm_powLine_le (A := 1) (D := 2) (by norm_num) (z₀ := z) (by linarith) (by linarith) h.crit
  obtain ⟨C₁, h₁⟩ := norm_state_neg_le hG' (z₀ := z) (by linarith) (by linarith) (by linarith) (by linarith) h.crit
  refine ⟨|C₀| + |C₁| + 6, fun t t0 t1 => ?_⟩
  obtain ⟨b, hb⟩ : ∃ b, b = √t := ⟨_, rfl⟩
  have b0 : 0 < b := hb ▸ Real.sqrt_pos.2 t0
  have b2 : b ^ 2 = t := hb ▸ Real.sq_sqrt t0.le
  have b1 : b ≤ 1 / 2 := by nlinarith
  have bc : (b : ℂ) ≠ 0 := by exact_mod_cast b0.ne'
  have bre : 0 < (b : ℂ).re := by simpa using b0
  have bn : ‖(b : ℂ)‖ < 1 := by rw [norm_real, Real.norm_of_nonneg b0.le]; linarith
  have hh : ‖half b‖ = 1 := by
    have e : (-(Real.pi * I * (((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 4)) : ℂ) =
        ((-(Real.pi * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 4)) : ℝ) : ℂ) * I := by push_cast; ring
    rw [half, e, norm_exp_ofReal_mul_I]
  have t10 : t ^ 10 ≤ t ^ 4 := pow_le_pow_of_le_one t0.le (by linarith) (by norm_num)
  have t41 : t ^ 4 ≤ 1 := pow_le_one₀ t0.le (by linarith)
  have a0 := abs_nonneg C₀
  have a1 := abs_nonneg C₁
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have cancel : ∀ v : ℝ, Real.exp (v / t) * Real.exp (-v / t) = 1 := fun v => by
    rw [← Real.exp_add, ← Real.exp_zero]; congr 1; ring
  rw [← hb, ev]
  have main : ‖st G' 0 b‖ * Real.exp (-(action 1 2 0 z).re / t) ≤ C₀ := by
    have s : InStrip 1 2 ((1 + b ^ 2 + z.re) / (2 * b)) b 0 := by
      have : (b + b⁻¹) / 2 - (1 + b ^ 2 + z.re) / (2 * b) = -z.re / (2 * b) := by field_simp; ring
      have k : 0 < -z.re / (2 * b) := by apply div_pos <;> linarith
      constructor <;> rw [Q, this, zero_re] <;> push_cast <;> linarith
    have k := h₀ b b0 (by linarith)
    rw [ofReal_zero, zero_div, ← isPower_eq hG' bre bn (div_pos (by nlinarith) (by linarith)) s, b2] at k
    rw [st, Int.cast_zero, zero_mul, norm_mul, hh, one_mul]
    calc _ ≤ C₀ * Real.exp ((action 1 2 0 z).re / t) * Real.exp (-(action 1 2 0 z).re / t) := by gcongr
      _ = C₀ := by rw [mul_assoc C₀, cancel, mul_one]
  have la := le_abs_self C₀
  refine ⟨?_, ?_, ?_, fun m => ?_, by linarith⟩
  · refine (mul_le_mul (t10.trans t41) (main.trans la) (by positivity) zero_le_one).trans ?_
    linarith
  · have k := h₁ b b0 (by rw [b2]; linarith) (by rw [b2]; linarith)
    rw [b2] at k
    rw [st, Int.cast_neg, Int.cast_one, neg_one_mul, norm_mul, hh, one_mul]
    have tb : t ^ 10 * b⁻¹ ≤ 1 := by
      have : t ^ 10 * b⁻¹ = b ^ 19 := by rw [← b2]; field_simp
      rw [this]; exact pow_le_one₀ b0.le (by linarith)
    calc _ ≤ t ^ 10 * (C₁ * (b⁻¹ * Real.exp (-(action 1 2 0 z).re / t)) * Real.exp ((action 1 2 0 z).re / t)) := by gcongr
      _ = C₁ * (t ^ 10 * b⁻¹) * (Real.exp ((action 1 2 0 z).re / t) * Real.exp (-(action 1 2 0 z).re / t)) := by ring
      _ ≤ |C₁| * 1 := by
          rw [cancel, mul_one]
          exact (mul_le_mul_of_nonneg_right (le_abs_self C₁) (by positivity)).trans (mul_le_mul_of_nonneg_left tb a1)
      _ ≤ _ := by linarith
  · have k := norm_powLine_neg_le b0 b1
    have bi : 0 < b⁻¹ := inv_pos.2 b0
    have s : InStrip 2 1 (b / 4) b (-(b : ℂ)⁻¹) := by
      constructor <;> rw [Q, neg_re, ← ofReal_inv, ofReal_re] <;> push_cast <;> linarith
    rw [← isPower_eq hG bre bn (by positivity) s] at k
    rw [st, Int.cast_neg, Int.cast_one, neg_one_mul, norm_mul, hh, one_mul]
    calc _ ≤ t ^ 10 * (6 * b⁻¹ ^ 7) := by gcongr
      _ = 6 * b ^ 13 := by rw [← b2]; field_simp
      _ ≤ 6 * 1 := by gcongr; exact pow_le_one₀ b0.le (by linarith)
      _ ≤ _ := by linarith
  · have k := (st_conj rfl two_ne_zero one_ne_zero hG hG' (-m) bre bn).2
    rw [conj_ofReal, neg_neg] at k
    rw [k, norm_conj]

end QOU.QCalculus.FiveTwoResurgence
