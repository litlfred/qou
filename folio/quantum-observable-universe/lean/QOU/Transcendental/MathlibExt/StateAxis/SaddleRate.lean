import QOU.Transcendental.MathlibExt.StateAxis.DilogLe
import QOU.Transcendental.MathlibExt.StateAxis.Defs
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The rate at the third saddle

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 saddle_rate
-/

set_option autoImplicit false

namespace Complex.StateAxis


open QOU.MathlibExt (cLiTwo) in
/-- The rate at the saddle `−1 + ic`. -/
theorem saddle_rate {p c : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1.32 < p) (c0 : 0 < c) (c1 : c < 0.2745)
    (hc : c = 3 / Real.pi * Real.log p) : -2 ≤ upper 2 (-1) (-1 + c * I) - Real.pi / 4 ∧
      upper 2 (-1) (-1 + c * I) - Real.pi / 4 ≤ -0.4 := by
  have pi := Real.pi_pos
  have pi1 := Real.pi_gt_d2
  have pi2 := Real.pi_lt_d2
  have p0 : 0 < p := by linarith
  have pw : Real.exp (-(3 * Real.log p)) = (p + 1)⁻¹ := by
    rw [← hp, Real.exp_neg, mul_comm, Real.exp_mul, Real.exp_log p0]; norm_cast
  have q1 : (p + 1)⁻¹ ≤ 0.4311 := by rw [inv_le_comm₀ (by linarith) (by norm_num)]; norm_num; linarith
  have q0 : 0 < (p + 1)⁻¹ := by positivity
  have mono : ∀ r s : ℝ, 0 ≤ r → r ≤ s → s < 1 → r + r ^ 2 / (4 * (1 - r)) ≤ s + s ^ 2 / (4 * (1 - s)) := fun r s h0 h1 h2 => by
    have : 0 < 1 - s := by linarith
    gcongr
  have e : -exp (Real.pi * I * (-1 + c * I)) = ((p + 1)⁻¹ : ℝ) := by
    have k : (Real.pi * I * (-1 + c * I) : ℂ) = ((-(3 * Real.log p) : ℝ) : ℂ) - Real.pi * I := by
      have : (Real.pi : ℂ) * c = 3 * Real.log p := by
        have : Real.pi * c = 3 * Real.log p := by rw [hc]; field_simp
        exact_mod_cast this
      push_cast; linear_combination (Real.pi * c : ℂ) * I_sq - this
    rw [k, exp_sub, exp_pi_mul_I, ← pw, ofReal_exp]; ring
  have s : ((-1 + c * I : ℂ) ^ 2).re = 1 - c ^ 2 := by rw [sq, mul_re]; simp; ring
  have s1 : (-1 + c * I : ℂ).re = -1 := by simp
  rw [upper, e, s, s1]
  have nw : ‖(((p + 1)⁻¹ : ℝ) : ℂ)‖ = (p + 1)⁻¹ := by rw [norm_real, Real.norm_of_nonneg q0.le]
  have d1 := dilog_le (x := (((p + 1)⁻¹ : ℝ) : ℂ)) (by rw [nw]; linarith)
  rw [nw] at d1
  have dl := (abs_le.1 ((abs_re_le_norm (cLiTwo (((p + 1)⁻¹ : ℝ) : ℂ))).trans (d1.trans (mono _ _ q0.le q1 (by norm_num))))).1
  have d := (re_le_norm (cLiTwo (((p + 1)⁻¹ : ℝ) : ℂ))).trans d1
  generalize (cLiTwo (((p + 1)⁻¹ : ℝ) : ℂ)).re = L at *
  have d' : L ≤ 0.513 := (d.trans (mono _ _ q0.le q1 (by norm_num))).trans (by norm_num)
  have dl' : -0.513 ≤ L := le_trans (by norm_num) dl
  have f' : -0.2453 ≤ 3 / (2 * Real.pi) * L := by
    rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]; nlinarith
  have f : 3 / (2 * Real.pi) * L ≤ 0.2453 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith
  have c2 : c ^ 2 ≤ 0.0754 := by nlinarith
  have c3 : 0 ≤ c ^ 2 := sq_nonneg c
  push_cast
  constructor <;> nlinarith

end Complex.StateAxis
