import QOU.Transcendental.MathlibExt.StateAxis.DilogLe
import QOU.Transcendental.MathlibExt.StateAxis.MirrorRateNum
import QOU.Transcendental.MathlibExt.StateAxis.UpperEqAction
import QOU.Transcendental.MathlibExt.StateAxis.CritIm

/-!
# The rate at the critical point of the mirror image

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 mirror_rate
-/

set_option autoImplicit false

namespace Complex.StateAxis


open Complex.StateHeight in
open QOU.MathlibExt (cLiTwo) in
/-- The rate at the critical point of the mirror image. -/
theorem mirror_rate {z : ℂ} {p : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1.32 < p) (p2 : p < 1.33) (hz : z.im = 3 / (2 * Real.pi) * Real.log p)
    (x1 : -(7 / 10) < z.re) (x2 : z.re < -(2 / 3)) : -2 ≤ (action 1 2 0 z).im - Real.pi / 8 ∧
      (action 1 2 0 z).im - Real.pi / 8 ≤ 0.15 := by
  have pi := Real.pi_pos
  have pi1 := Real.pi_gt_d2
  have pi2 := Real.pi_lt_d2
  have p0 : 0 < p := by linarith
  obtain ⟨y1, y2⟩ := crit_im p1 p2 hz
  have lg : Real.pi * z.im = 3 / 2 * Real.log p := by rw [hz]; field_simp
  have pw : Real.exp (-(3 * Real.log p)) = (p + 1)⁻¹ := by
    rw [← hp, Real.exp_neg, mul_comm, Real.exp_mul, Real.exp_log p0]; norm_cast
  have q1 : (p + 1)⁻¹ ≤ 0.4311 := by rw [inv_le_comm₀ (by linarith) (by norm_num)]; norm_num; linarith
  have q0 : 0 < (p + 1)⁻¹ := by positivity
  have mono : ∀ r s : ℝ, 0 ≤ r → r ≤ s → s < 1 → r + r ^ 2 / (4 * (1 - r)) ≤ s + s ^ 2 / (4 * (1 - s)) := fun r s h0 h1 h2 => by
    have : 0 < 1 - s := by linarith
    gcongr
  have u := (upper_eq_action (A := 1) (D := 2) rfl 0 (z := z) (abs_lt.2 ⟨by linarith, by linarith⟩)).1 (by linarith)
  have e : (-I * action 1 2 0 z).re = (action 1 2 0 z).im := by simp
  rw [e, upper] at u
  obtain ⟨w, hw⟩ : ∃ w, w = -exp (Real.pi * I * z) := ⟨_, rfl⟩
  have nw : ‖w‖ = Real.exp (-(Real.pi * z.im)) := by
    rw [hw, norm_neg, norm_exp]; congr 1; simp
  have nw2 : ‖w‖ ^ 2 = (p + 1)⁻¹ := by
    rw [nw, ← pw, ← Real.exp_nat_mul]; congr 1; rw [lg]; push_cast; ring
  have nw3 : ‖w‖ ≤ 0.6566 := by nlinarith [norm_nonneg w]
  have d₀ := ((dilog_le (x := w) (by linarith)).trans (mono _ _ (norm_nonneg _) nw3 (by norm_num)))
  have d := (re_le_norm _).trans d₀
  have dl := (abs_le.1 ((abs_re_le_norm _).trans d₀)).1
  rw [← hw] at u
  have d' : (cLiTwo w).re ≤ 0.971 := d.trans (by norm_num)
  have dl' : -0.971 ≤ (cLiTwo w).re := le_trans (by norm_num) dl
  have s : (z ^ 2).re = z.re ^ 2 - z.im ^ 2 := by rw [sq, mul_re]; ring
  have s1 : 0.425 ≤ (z ^ 2).re := by rw [s]; nlinarith
  have s2 : (z ^ 2).re ≤ 0.49 := by rw [s]; nlinarith
  push_cast at u
  exact mirror_rate_num d' dl' s1 s2 (by linarith)

end Complex.StateAxis
