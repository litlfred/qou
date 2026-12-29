import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MathlibExt.StateAxis.ExtensionUpper
import QOU.Transcendental.MathlibExt.StateAxis.KernelEq
import QOU.Transcendental.MathlibExt.StateAxis.PhaseDefs
import QOU.Transcendental.MathlibExt.StateAxis.QPochHalfNear

/-!
# The integrand above the real axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 kernel_exact
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open QOU.MathlibExt (cLiTwo) in
open QOU.QCalculus.GaroufalidisWheelerTheoremOneFour in
open MathlibExt.QPochhammerTheta in
open Complex.Faddeev in
/-- **For `b² = it` and `Im z ≥ δ`, `Re z ≤ 0` the integrand is `e^{phase(z)/t}`** times a constant of absolute value one, with a
relative error `O(t)`. -/
theorem kernel_exact {A D : ℕ} (hAD : A + D = 3) (m : ℝ) {δ : ℝ} (hδ : 0 < δ) : ∃ C : ℝ, 0 ≤ C ∧ ∀ (t : ℝ) (b w z : ℂ), 0 < t →
    2 * Real.pi * t ≤ 1 → 0 < b.re → b ^ 2 = t * I → 2 * b * w = 1 + b ^ 2 + z → δ ≤ z.im → z.re ≤ 0 →
    ∃ ε : ℂ, ‖ε‖ ≤ C * t ∧ powKernel A D b (m / b) w = exp (phase A m z / t + Real.pi * I * (A / 2 + m) + ε) := by
  have pi := Real.pi_pos
  have pi3 := Real.pi_gt_d2
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = Real.exp (-(Real.pi * δ)) := ⟨_, rfl⟩
  have ρ1 : ρ < 1 := by rw [hρ, Real.exp_lt_one_iff]; nlinarith
  have ρi : 0 < (1 - ρ)⁻¹ := inv_pos.2 (by linarith)
  refine ⟨3 * (8 + 4 * Real.pi * (1 - ρ)⁻¹) + A * Real.pi / 4, by positivity, fun t b w z ht h1 hr hb hw hy hx => ?_⟩
  obtain ⟨a1, a2, a3, a4⟩ := dilog_arg ht hb hw
  have tt : t ≤ 1 / 6 := by nlinarith
  have hi : 0 < b.im := by
    have := congrArg im hb
    rw [sq, mul_im, im_ofReal_mul, I_im] at this
    by_contra h
    nlinarith
  have hY : ‖-exp (Real.pi * I * z)‖ ≤ ρ := by
    rw [norm_neg, norm_exp, show (Real.pi * I * z : ℂ) = ((Real.pi : ℝ) : ℂ) * (I * z) by ring, re_ofReal_mul, I_mul_re, hρ]
    exact Real.exp_le_exp.2 (by nlinarith)
  obtain ⟨r, hr1, hr2⟩ := qPoch_half_near (h := 2 * Real.pi * t) (by positivity) ρ1 hY
  rw [← a1, ← a2] at hr1
  have E := extension_eq_div hr hi (w := w) (by rw [hr1]; exact exp_ne_zero _)
  -- the factor with the dual nome
  have ex : ∀ x : ℝ, 0 < x → Real.exp (-x) ≤ x⁻¹ := fun x hx => by
    rw [Real.exp_neg]; exact inv_anti₀ hx (by linarith [Real.add_one_le_exp x])
  have hq : ‖dualNome b‖ ≤ 1 / 2 := by
    rw [a3]
    refine (ex _ (by positivity)).trans ?_
    rw [inv_div, div_le_iff₀ (by positivity)]; nlinarith
  obtain ⟨u, hu⟩ : ∃ u, u = ‖dualNome b * expMul b⁻¹ w‖ := ⟨_, rfl⟩
  have u0 : 0 ≤ u := hu ▸ norm_nonneg _
  have u1 : u ≤ t / 3 := by
    rw [hu, a4]
    refine (Real.exp_le_exp.2 (neg_le_neg (show Real.pi / t ≤ Real.pi * (1 - z.re) / t by gcongr; nlinarith))).trans ?_
    refine (ex _ (by positivity)).trans ?_
    rw [inv_div]
    exact div_le_div_of_nonneg_left ht.le (by norm_num) (by linarith)
  obtain ⟨P, hP⟩ : ∃ P, P = qPochInf (dualNome b * expMul b⁻¹ w) (dualNome b) := ⟨_, rfl⟩
  have P1 : ‖P - 1‖ ≤ 4 * u := by
    have n := qPoch_near (x := dualNome b * expMul b⁻¹ w) (q := dualNome b) (by linarith)
    rw [← hP, ← hu] at n
    have i : (1 - ‖dualNome b‖)⁻¹ ≤ 2 := by
      rw [inv_le_comm₀ (by linarith) two_pos]; linarith
    have k : u * (1 - ‖dualNome b‖)⁻¹ ≤ 2 * u := by nlinarith
    have e := Real.abs_exp_sub_one_le (x := 2 * u) (by rw [abs_of_nonneg (by linarith)]; linarith)
    rw [abs_of_nonneg (by linarith : 0 ≤ 2 * u)] at e
    have e' := (le_abs_self _).trans e
    have := Real.exp_le_exp.2 k
    linarith
  have Pn : ‖P - 1‖ ≤ 1 / 2 := P1.trans (by linarith)
  have P0 : P ≠ 0 := by
    rintro h; rw [h] at Pn; norm_num at Pn
  have L : ‖log P‖ ≤ 8 * t := by
    have := norm_log_one_add_half_le_self (z := P - 1) Pn
    rw [add_sub_cancel] at this
    linarith
  -- the elementary factors
  have t0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast pi.ne'
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have w' : w = (1 + b ^ 2 + z) / (2 * b) := by rw [← hw]; field_simp
  have e1 : -(A * (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))) = -(A * Real.pi / (4 * t)) * (z ^ 2 - (1 + t * I) ^ 2) := by
    have : w ^ 2 - (b + b⁻¹) * w = (z ^ 2 - (1 + b ^ 2) ^ 2) / (4 * b ^ 2) := by rw [w']; field_simp; ring
    rw [this, hb]; field_simp
  have e2 : 2 * Real.pi * I * (m / b) * w = Real.pi * m / t * (1 + t * I + z) := by
    have : 2 * Real.pi * I * (m / b) * w = Real.pi * I * m * (2 * b * w) / b ^ 2 := by field_simp
    rw [this, hw, hb]; field_simp
  refine ⟨3 * (log P + r) - A * Real.pi / 4 * t, ?_, ?_⟩
  · refine (norm_sub_le _ _).trans ?_
    have n1 : ‖(A * Real.pi / 4 * t : ℂ)‖ = A * Real.pi / 4 * t := by
      rw [show (A * Real.pi / 4 * t : ℂ) = ((A * Real.pi / 4 * t : ℝ) : ℂ) by push_cast; ring, norm_real, Real.norm_of_nonneg (by positivity)]
    have n2 : ‖log P + r‖ ≤ 8 * t + 2 * (2 * Real.pi * t) * (1 - ρ)⁻¹ := (norm_add_le _ _).trans (add_le_add L hr2)
    rw [n1, norm_mul, show ‖(3 : ℂ)‖ = 3 by norm_num]
    calc _ ≤ 3 * (8 * t + 2 * (2 * Real.pi * t) * (1 - ρ)⁻¹) + A * Real.pi / 4 * t := by gcongr
      _ = _ := by ring
  · rw [powKernel, e1, e2, hAD, E, ← hP, hr1, div_eq_mul_inv, ← exp_neg, mul_pow]
    conv_lhs => rw [← exp_log P0]
    rw [← exp_nat_mul, ← exp_nat_mul, ← exp_add, ← exp_add, ← exp_add]
    congr 1
    rw [phase]; push_cast; field_simp
    linear_combination (2 * A * Real.pi ^ 2 * t ^ 2 : ℂ) * I_sq

end Complex.StateAxis
