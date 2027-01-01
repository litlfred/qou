import QOU.Transcendental.MathlibExt.StateHeight.ActionLeft
import QOU.Transcendental.MathlibExt.StateHeight.NormPowKernelLe
import QOU.Transcendental.MathlibExt.StateHeight.TanLe
import QOU.Transcendental.MathlibExt.StateHeight.ShiftBLe
import QOU.Transcendental.MathlibExt.StateHeight.ShiftInvLe

/-!
# The integrand on the horizontal segment

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 segment_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- **On the horizontal segment of the broken line** the integrand with frequency `−1/b` is at most a multiple of
`e^{−Re action(z₀)/b²}`. To the right of `Re z = −1` this is the bound for `m = −1`; to the left the shift by `1/b` leads to the
bound for `m = 0`; near `Re z = −1` the shift by `b` leads back to the first case. -/
theorem segment_le {z₀ : ℂ} (h1 : -1 < z₀.re) (h2 : z₀.re < 0) (h3 : 0 < z₀.im) (h4 : z₀.im ≤ 1 / 6)
    (crit : actionDer 1 2 0 z₀ = 0) : ∃ C : ℝ, 0 < C ∧ ∀ b : ℝ, 0 < b → b ^ 2 ≤ z₀.im → 3 * b ^ 2 ≤ 1 + z₀.re →
      ∀ t : ℝ, z₀.re - 2 ≤ t → t ≤ z₀.re → ∀ w : ℂ, 2 * b * w = 1 + b ^ 2 + (t + z₀.im * I) →
        ‖powKernel 1 2 b (-(b : ℂ)⁻¹) w‖ ≤ C * Real.exp (-(action 1 2 0 z₀).re / b ^ 2) := by
  have pi := Real.pi_pos
  obtain ⟨μ, hμ⟩ : ∃ μ, μ = 1 - Real.exp (-(Real.pi * z₀.im)) := ⟨_, rfl⟩
  have μ0 : 0 < μ := by rw [hμ, sub_pos, Real.exp_lt_one_iff]; simp only [neg_lt_zero]; positivity
  have μ1 : μ ≤ 1 := by rw [hμ]; linarith [Real.exp_pos (-(Real.pi * z₀.im))]
  refine ⟨8 * Real.exp (3 / 2) * (μ ^ 3)⁻¹, by positivity, fun b hb b1 b2 t t1 t2 w hw => ?_⟩
  have hbc : 0 < (b : ℂ).re := by simpa using hb
  have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hτ : 0 < b ^ 2 := by positivity
  obtain ⟨R, hR⟩ : ∃ R, R = Real.exp (-(action 1 2 0 z₀).re / b ^ 2) := ⟨_, rfl⟩
  have R0 : 0 < R := hR ▸ Real.exp_pos _
  have re : ∀ t : ℝ, (t + z₀.im * I : ℂ).re = t := fun t => by simp
  have o : 1 ≤ (μ ^ 3)⁻¹ := (one_le_inv₀ (by positivity)).2 (pow_le_one₀ μ0.le μ1)
  -- the bound of the kernel by the action, for all lines at distance `b²` from `±1`
  have ker : ∀ (m : ℝ) (t : ℝ) (w : ℂ), |t| ≤ 1 - b ^ 2 → 2 * b * w = 1 + b ^ 2 + (t + z₀.im * I) →
      (action 1 2 m (t + z₀.im * I)).re ≤ -(action 1 2 0 z₀).re → ‖powKernel 1 2 b (m / b) w‖ ≤ Real.exp (3 / 2) * R := by
    intro m t w ht hw ha
    refine (norm_powKernel_le 1 2 m hb (z := t + z₀.im * I) (by rw [re]; linarith) hw).trans ?_
    rw [re, hR, ← Real.exp_add]
    refine Real.exp_le_exp.2 ?_
    have T := tan_le (abs_nonneg t) hτ ht
    have a : (action 1 2 m (t + z₀.im * I)).re / b ^ 2 ≤ -(action 1 2 0 z₀).re / b ^ 2 := by gcongr
    push_cast; linarith
  have case1 : ∀ (t : ℝ) (w : ℂ), -1 + b ^ 2 ≤ t → t ≤ z₀.re → 2 * b * w = 1 + b ^ 2 + (t + z₀.im * I) →
      ‖powKernel 1 2 b (-(b : ℂ)⁻¹) w‖ ≤ Real.exp (3 / 2) * R := by
    intro t w t1 t2 hw
    have := ker (-1) t w (by rw [abs_le]; constructor <;> linarith) hw (action_left h1 h2 h3 h4 crit (by linarith) t2)
    rwa [show (((-1 : ℝ) : ℂ) / b) = -(b : ℂ)⁻¹ by push_cast; ring] at this
  rw [← hR]
  have E0 := Real.exp_pos (3 / 2 : ℝ)
  have fin : ∀ M : ℝ, M ≤ 8 * (Real.exp (3 / 2) * R) → M ≤ 8 * Real.exp (3 / 2) * (μ ^ 3)⁻¹ * R := fun M hM => by
    refine hM.trans ?_
    calc _ = 8 * Real.exp (3 / 2) * 1 * R := by ring
      _ ≤ _ := by gcongr
  rcases le_total (-1 + b ^ 2) t with c1 | c1
  · refine fin _ ((case1 t w c1 t2 hw).trans ?_)
    nlinarith [mul_pos E0 R0]
  rcases le_total (-1 - b ^ 2) t with c2 | c2
  · -- the shift by `b`
    have k := case1 (t + 2 * b ^ 2) (w + b) (by linarith) (by linarith) (by push_cast; linear_combination hw)
    have q : μ ^ 3 * ‖powKernel 1 2 b (-(b : ℂ)⁻¹) w‖ ≤ Real.exp (3 / 2) * R := by
      rw [hμ]; exact (shift_b_le hb h3 hw).trans k
    rw [← le_div_iff₀' (by positivity)] at q
    refine q.trans ?_
    rw [div_eq_mul_inv]
    nlinarith [mul_pos (mul_pos E0 R0) (inv_pos.2 (pow_pos μ0 3))]
  · -- the shift by `1/b`
    have im : w.im = z₀.im / (2 * b) := by
      have := congrArg im hw
      rw [show (2 * b * w : ℂ) = ((2 * b : ℝ) : ℂ) * w by push_cast; ring, im_ofReal_mul,
        show (1 + b ^ 2 + (t + z₀.im * I) : ℂ) = ((1 + b ^ 2 + t : ℝ) : ℂ) + ((z₀.im : ℝ) : ℂ) * I by push_cast; ring,
        add_im, ofReal_im, im_ofReal_mul, I_im] at this
      rw [eq_div_iff (by positivity)]; linarith
    have s := shift_inv_le hb (w := w) (by
      rw [im, div_le_div_iff₀ two_pos (by positivity)]; nlinarith)
    have k := ker 0 (t + 2) (w + (b : ℂ)⁻¹) (by rw [abs_le]; constructor <;> linarith) (by
      push_cast; rw [mul_add, hw]; field_simp; ring) (by
        exact (action_horizontal h1 h2 crit).2.2.2 (t + 2) (by linarith) (by linarith))
    rw [ofReal_zero, zero_div] at k
    exact fin _ (s.trans (by gcongr))

end Complex.StateHeight
