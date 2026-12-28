import QOU.Transcendental.MathlibExt.StateHeight.LogOneAddExp
import QOU.Transcendental.MathlibExt.StateHeight.CritAngle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The critical point of the mirror image of 5_2

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 exists_crit
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- **The critical point.** The action of `φ_b(w)³ e^{−πi(w² − Qw)}` has a critical point `z` with
`−7/10 < Re z < −2/3` and `Im z = 3 log p/(2π)`, where `p³ = p + 1`, `1.32 < p < 1.33`. Here `Y = 1 + e^{πiz}` is the root of
`Y³ − Y + 1 = 0` in the lower half plane, and `−p` is the real root. -/
theorem exists_crit : ∃ (z : ℂ) (p : ℝ), p ^ 3 = p + 1 ∧ 1.32 < p ∧ p < 1.33 ∧ z.im = 3 / (2 * Real.pi) * Real.log p ∧
    -(7 / 10) < z.re ∧ z.re < -(2 / 3) ∧ actionDer 1 2 0 z = 0 ∧
    (1 + exp (Real.pi * I * z)) ^ 3 = exp (Real.pi * I * z) := by
  have pi := Real.pi_pos
  obtain ⟨p, ⟨p1, p2⟩, hp⟩ : ∃ p ∈ Set.Ioo (1.32 : ℝ) 1.33, p ^ 3 - p = 1 :=
    intermediate_value_Ioo (f := fun p : ℝ => p ^ 3 - p) (by norm_num) (by fun_prop) ⟨by norm_num, by norm_num⟩
  have p0 : 0 < p := by linarith
  have hp' : p * (p ^ 2 - 1) = 1 := by linear_combination hp
  have q : 3 / 4 ≤ p ^ 2 - 1 := by nlinarith
  obtain ⟨s, s0, hs⟩ : ∃ s : ℝ, 0 < s ∧ s ^ 2 = 3 * p ^ 2 / 4 - 1 :=
    ⟨√(3 * p ^ 2 / 4 - 1), Real.sqrt_pos.2 (by linarith), Real.sq_sqrt (by linarith)⟩
  obtain ⟨Y, hY⟩ : ∃ Y : ℂ, Y = (p / 2 : ℝ) + (-s : ℝ) * I := ⟨_, rfl⟩
  have Yr : Y.re = p / 2 := by simp [hY]
  have Yi : Y.im = -s := by simp [hY]
  have Y0 : Y ≠ 0 := fun h => by rw [h] at Yi; simp at Yi; linarith
  have cub : Y ^ 3 = Y - 1 := by
    have hs' : (s : ℂ) ^ 2 = 3 * p ^ 2 / 4 - 1 := by exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hs
    have hp3 : (p : ℂ) ^ 3 - p = 1 := by exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hp
    have quad : Y ^ 2 - p * Y + (p ^ 2 - 1) = 0 := by
      rw [hY]; push_cast; linear_combination (s : ℂ) ^ 2 * I_sq - hs'
    linear_combination (Y + p) * quad - hp3
  have nY : ‖Y‖ ^ 2 = p ^ 2 - 1 := by rw [← normSq_eq_norm_sq, normSq_apply, Yr, Yi]; linear_combination hs
  have nY0 : 0 < ‖Y‖ := norm_pos_iff.2 Y0
  have lY : Real.log ‖Y‖ = -(Real.log p / 2) := by
    have : Real.log (‖Y‖ ^ 2) = -Real.log p := by
      rw [nY, ← Real.log_inv]; congr 1; field_simp; linarith
    rw [Real.log_pow] at this; push_cast at this; linarith
  have a1 : arg Y < 0 := arg_neg_iff.2 (by rw [Yi]; linarith)
  have a2 : -(Real.pi / 3) < arg Y := by
    rw [arg_of_re_nonneg (by rw [Yr]; positivity), Real.lt_arcsin_iff_sin_lt ⟨by linarith, by linarith⟩, Real.sin_neg,
      Real.sin_pi_div_three, Yi, neg_div, neg_lt_neg_iff, div_lt_iff₀ nY0]
    · refine lt_of_pow_lt_pow_left₀ 2 (by positivity) ?_
      rw [mul_pow, nY, div_pow, Real.sq_sqrt (by norm_num), hs]; linarith
    · rw [Yi]
      have : s ≤ ‖Y‖ := by have := abs_im_le_norm Y; rwa [Yi, abs_neg, abs_of_pos s0] at this
      exact ⟨by rw [le_div_iff₀ nY0]; linarith, by rw [div_le_iff₀ nY0]; linarith⟩
  obtain ⟨z, hz⟩ : ∃ z : ℂ, z = ((3 / Real.pi : ℝ) : ℂ) * (-I * log Y) := ⟨_, rfl⟩
  have zr : z.re = 3 / Real.pi * arg Y := by rw [hz, re_ofReal_mul]; simp [log_im]
  have zi : z.im = 3 / Real.pi * (Real.log p / 2) := by
    rw [hz, im_ofReal_mul, show (-I * log Y).im = -(log Y).re by simp, log_re, lY, neg_neg]
  have pz : Real.pi * I * z = 3 * log Y := by
    have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast pi.ne'
    rw [hz]; push_cast; field_simp; linear_combination (-log Y) * I_sq
  have ez : exp (Real.pi * I * z) = Y - 1 := by
    rw [pz, ← cub, show (3 * log Y : ℂ) = ((3 : ℕ) : ℂ) * log Y by norm_num, exp_nat_mul, exp_log Y0]
  -- the angle of `Y - 1`
  have r1 : -1 < z.re := by
    rw [zr, div_mul_eq_mul_div, lt_div_iff₀ pi]; linarith
  have r2 : z.re < 0 := by rw [zr]; exact mul_neg_of_pos_of_neg (by positivity) a1
  have nE : ‖Y - 1‖ ^ 2 = p ^ 2 - p := by
    rw [← normSq_eq_norm_sq, normSq_apply, sub_re, sub_im, Yr, Yi, one_re, one_im]; linear_combination hs
  have cE : (Y - 1).re = ‖Y - 1‖ * Real.cos (Real.pi * z.re) := by
    rw [← ez, norm_exp, show (Real.pi * I * z : ℂ) = ((-(Real.pi * z.im) : ℝ) : ℂ) + ((Real.pi * z.re : ℝ) : ℂ) * I by
      conv_lhs => rw [← re_add_im z]
      push_cast; linear_combination Real.pi * z.im * I_sq, exp_add, ← ofReal_exp, re_ofReal_mul, exp_ofReal_mul_I_re, add_re,
      ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
  rw [sub_re, Yr, one_re] at cE
  obtain ⟨lo, hi⟩ := crit_angle p1 p2 (by rw [← ez]; exact norm_pos_iff.2 (exp_ne_zero _)) nE r1 r2 cE
  refine ⟨z, p, by linarith, p1, p2, ?_, lo, hi, ?_, ?_⟩
  · rw [zi]; field_simp
  · have l := log_one_add_exp (z := z) (abs_lt.2 ⟨r1, by linarith⟩)
    rw [ez, add_sub_cancel] at l
    rw [actionDer]; push_cast
    linear_combination (-3 / 2) * l - (1 / 2 : ℂ) * pz
  · rw [ez, add_sub_cancel, cub]

end Complex.StateHeight
