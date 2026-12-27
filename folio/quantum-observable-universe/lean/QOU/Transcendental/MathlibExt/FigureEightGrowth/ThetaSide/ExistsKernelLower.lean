import QOU.Transcendental.MathlibExt.FigureEightGrowth.Interpolation

/-!
# The interpolation on the side where the product is not small: `exists_kernel_lower`

A step of `ThetaSide`.

Archimedean step: T3 exists_kernel_lower
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwo_one continuousOn_cLiTwo_closedBall)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- `1 + e^{λ s}` is bounded below by `max 1 e^{Re λ s}`, up to a constant. -/
theorem exists_kernel_lower {l : ℂ} (hl : l.re ≠ 0) : ∃ c : ℝ, 0 < c ∧ ∀ s : ℝ,
    c ≤ ‖1 + exp (l * s)‖ ∧ c * Real.exp (l.re * s) ≤ ‖1 + exp (l * s)‖ := by
  have hn : ∀ s : ℝ, ‖exp (l * s)‖ = Real.exp (l.re * s) := fun s => by
    rw [norm_exp, Complex.re_mul_ofReal]
  set R := Real.log 2 / |l.re| with hR
  have hal : 0 < |l.re| := abs_pos.2 hl
  have hR0 : 0 ≤ R := by have := Real.log_nonneg (one_le_two); positivity
  have hcont : ContinuousOn (fun s : ℝ => ‖1 + exp (l * s)‖) (Icc (-R) R) := by fun_prop
  obtain ⟨z, -, hz⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 (by linarith)) hcont
  have hz0 : 0 < ‖1 + exp (l * z)‖ := by
    rw [norm_pos_iff]
    intro h
    have h1 : exp (l * z) = -1 := by linear_combination h
    have h2 := hn z
    rw [h1, norm_neg, norm_one] at h2
    have h3 : l.re * z = 0 := by rw [← Real.exp_eq_one_iff]; exact h2.symm
    have h4 : z = 0 := (mul_eq_zero.1 h3).resolve_left hl
    rw [h4] at h1; simp at h1
    norm_num at h1
  set m := ‖1 + exp (l * z)‖ with hm
  refine ⟨min (1 / 2) (m / 2), by positivity, fun s => ?_⟩
  by_cases hs : s ∈ Icc (-R) R
  · have h1 : m ≤ ‖1 + exp (l * s)‖ := hz hs
    have h2 : l.re * s ≤ Real.log 2 := by
      have a : |l.re * s| ≤ |l.re| * R := by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left (abs_le.2 hs) hal.le
      have b : |l.re| * R = Real.log 2 := by rw [hR]; field_simp
      linarith [le_abs_self (l.re * s)]
    have h3 : Real.exp (l.re * s) ≤ 2 := by
      rw [← Real.exp_log (zero_lt_two (α := ℝ))]; exact Real.exp_le_exp.2 h2
    constructor
    · exact (min_le_right _ _).trans (by linarith)
    · calc _ ≤ m / 2 * 2 := mul_le_mul (min_le_right _ _) h3 (Real.exp_pos _).le (by positivity)
        _ ≤ _ := by linarith
  · have h1 : R < |s| := by
      rw [mem_Icc, ← abs_le] at hs; exact not_le.1 hs
    have h2 : Real.log 2 < |l.re * s| := by
      rw [abs_mul]
      have : |l.re| * R = Real.log 2 := by rw [hR]; field_simp
      rw [← this]; exact mul_lt_mul_of_pos_left h1 hal
    have t1 : 1 - Real.exp (l.re * s) ≤ ‖1 + exp (l * s)‖ := by
      have := norm_sub_norm_le (1 : ℂ) (-exp (l * s))
      rw [norm_neg, hn, norm_one, sub_neg_eq_add] at this; exact this
    have t2 : Real.exp (l.re * s) - 1 ≤ ‖1 + exp (l * s)‖ := by
      have := norm_sub_norm_le (exp (l * s)) (-1 : ℂ)
      rw [norm_neg, hn, norm_one, sub_neg_eq_add, add_comm] at this; exact this
    have hp := Real.exp_pos (l.re * s)
    have hle : ∀ x : ℝ, 0 ≤ x → min (1 / 2) (m / 2) * x ≤ 1 / 2 * x := fun x hx =>
      mul_le_mul_of_nonneg_right (min_le_left _ _) hx
    rcases lt_abs.1 h2 with h3 | h3
    · have h4 : 2 < Real.exp (l.re * s) := by
        rw [← Real.exp_log (zero_lt_two (α := ℝ))]; exact Real.exp_lt_exp.2 h3
      exact ⟨(min_le_left _ _).trans (by linarith), (hle _ hp.le).trans (by linarith)⟩
    · have h4 : Real.exp (l.re * s) < 1 / 2 := by
        have : l.re * s < Real.log (1 / 2) := by rw [one_div, Real.log_inv]; linarith
        rw [← Real.exp_log (one_half_pos (α := ℝ))]; exact Real.exp_lt_exp.2 this
      exact ⟨(min_le_left _ _).trans (by linarith), (hle _ hp.le).trans (by linarith)⟩

end MathlibExt.FigureEightGrowth
