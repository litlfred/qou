import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisScale
import QOU.Transcendental.QCalculus.FiveTwoResurgence.MirrorOne
import QOU.Transcendental.QCalculus.FiveTwoResurgence.SaddleValue
import QOU.Transcendental.MathlibExt.StateAxis.AxisZeroLe
import QOU.Transcendental.MathlibExt.StateAxis.CritTails
import QOU.Transcendental.MathlibExt.StateAxis.BentLe
import QOU.Transcendental.MathlibExt.StateAxis.SaddleNegOne
import QOU.Transcendental.MathlibExt.StateHeight.ActionConj

/-!
# Four integrals on the positive imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 imag_axis
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.StateHeight Complex.StateAxis in
/-- **Four integrals for `b² = it`**, with the exponents `Im e₀`, `−Im e₀`, `s`, `−s`, where `e₀ = expo z`, `s = thirdExpo c`. -/
theorem imag_axis {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') :
    ∃ C : ℝ, ∀ (t : ℝ) (b : ℂ), 0 < t → t ≤ 1 / 10 → 0 < b.re → b ^ 2 = t * I →
      t ^ 10 * (‖st G' 0 b‖ * Real.exp (-(expo z).im / t)) ≤ C ∧
      t ^ 10 * (‖st G 0 b‖ * Real.exp ((expo z).im / t)) ≤ C ∧
      t ^ 10 * (‖st G (-1) b‖ * Real.exp (-thirdExpo c / t)) ≤ C ∧
      t ^ 10 * (‖st G' 1 b‖ * Real.exp (thirdExpo c / t)) ≤ C := by
  have pi := Real.pi_pos
  have pi1 := Real.pi_gt_d2
  have pi2 := Real.pi_lt_d2
  have x1 := h.re1
  have x2 := h.re2
  obtain ⟨y1, y2⟩ := crit_im h.p1 h.p2 h.im
  obtain ⟨⟨u1, u2⟩, l1, l2⟩ := crit_tails x1 x2 y1 y2
  obtain ⟨c0, c1, cr⟩ := saddle_neg_one h.cubic h.p1 h.p2 h.hc
  have ei : (expo z).im = (action 1 2 0 z).im - Real.pi / 8 := by simp [expo]
  have im : ∀ w : ℂ, (-I * w).re = w.im := fun w => by simp
  obtain ⟨cc, cd⟩ := action_conj 2 1 0 (z := z) (abs_lt.2 ⟨by linarith, by linarith⟩)
  rw [neg_zero] at cc cd
  rw [h.crit, map_zero] at cd
  obtain ⟨C₁, h₁⟩ := axis_zero_le (A := 1) (D := 2) rfl one_pos two_pos hG' (z₀ := z) (by linarith) (by linarith) h.crit
    (by linarith) (by linarith) (κ := 1 / 20) (by norm_num) (fun E hE => by push_cast; linarith [u1 E hE])
    (fun E hE => by push_cast; linarith [u2 E hE])
  obtain ⟨C₂, h₂⟩ := axis_zero_le (A := 2) (D := 1) rfl two_pos one_pos hG (z₀ := (starRingEnd ℂ) z) (by rw [conj_re]; linarith)
    (by rw [conj_re]; linarith) cd (by rw [conj_re, conj_im]; linarith) (by rw [conj_re, conj_im]; linarith)
    (κ := 1 / 20) (by norm_num)
    (fun E hE => by rw [conj_re, conj_im, ← sub_eq_add_neg] at hE ⊢; push_cast; linarith [l1 E hE])
    (fun E hE => by rw [conj_re, conj_im, ← sub_eq_add_neg] at hE ⊢; push_cast; linarith [l2 E hE])
  obtain ⟨C₃, h₃⟩ := bent_le hG c0 c1 cr
  obtain ⟨C₄, C40, h₄⟩ := mirror_one hG' h.cubic (by linarith [h.p1])
  refine ⟨6 * |C₁| + 6 * |C₂| + 6 * |C₃| + C₄, fun t b ht t1 hr hb => ?_⟩
  have t2 : 2 * Real.pi * t ≤ 1 := by nlinarith
  have a1 := abs_nonneg C₁
  have a2 := abs_nonneg C₂
  have a3 := abs_nonneg C₃
  refine ⟨?_, ?_, ?_, ?_⟩
  · have k := (axis_scale ht (by linarith) hr hb (h₁ t b ht t2 (by nlinarith) hr hb)).2
    rw [im] at k
    rw [st, Int.cast_zero, zero_mul, ei, show (action 1 2 0 z).im - Real.pi / 8 =
      (action 1 2 0 z).im + (((1 : ℕ) : ℝ) * Real.pi / 4 - Real.pi / 8) - Real.pi / 4 by push_cast; ring]
    linarith
  · have k := (axis_scale ht (by linarith) hr hb (h₂ t b ht t2 (by rw [conj_re, conj_im]; nlinarith) hr hb)).2
    rw [im, cc, conj_im] at k
    rw [st, Int.cast_zero, zero_mul, ei, show (action 1 2 0 z).im - Real.pi / 8 =
      -(-(action 1 2 0 z).im + (((2 : ℕ) : ℝ) * Real.pi / 4 - Real.pi / 8) - Real.pi / 4) by push_cast; ring]
    linarith
  · have k := (axis_scale ht (by linarith) hr hb (h₃ t b ht t2 hr hb)).2
    rw [st, Int.cast_neg, Int.cast_one, neg_one_mul, thirdExpo]
    linarith
  · have k := h₄ t b ht t2 hr hb
    have cx : (3 * Real.log p) / Real.pi = c := by rw [h.hc]; ring
    rw [saddle_value, cx, show Real.pi / 4 - upper 2 (-1) (-1 + c * I) = -thirdExpo c by rw [thirdExpo]; ring] at k
    calc _ ≤ t ^ 10 * (C₄ * (1 / t) ^ 10 * Real.exp (-thirdExpo c / t) * Real.exp (thirdExpo c / t)) := by gcongr
      _ = C₄ * (t ^ 10 * (1 / t) ^ 10) * (Real.exp (-thirdExpo c / t) * Real.exp (thirdExpo c / t)) := by ring
      _ = C₄ := by
          rw [← mul_pow, mul_one_div_cancel ht.ne', one_pow, ← Real.exp_add, neg_div, neg_add_cancel, Real.exp_zero, mul_one, mul_one]
      _ ≤ _ := by linarith

end QOU.QCalculus.FiveTwoResurgence
