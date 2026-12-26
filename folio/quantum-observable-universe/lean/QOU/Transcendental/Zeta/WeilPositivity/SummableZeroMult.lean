import QOU.Transcendental.Zeta.WeilPositivity.ZeroDivisorRiemannXi
import QOU.Transcendental.Zeta.WeilPositivity.ReMemOfZeroMultNeZero
import QOU.Transcendental.Zeta.WeilPositivity.RiemannXiOrder
import QOU.Transcendental.MathlibExt.ExponentOfConvergence.SummableDivisorMulRpowNeg

/-!
# A convergent sum over the zeros of `ξ`

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 summable_zeroMult
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

/-- `Σ_ρ mult(ρ) / (1 + |ρ - 1/2|³)` converges. -/
theorem summable_zeroMult :
    Summable fun ρ : ℂ => (zeroMult ρ : ℝ) * (1 + ‖ρ - 1 / 2‖ ^ 3)⁻¹ := by
  have h := ExponentOfConvergence.summable_divisor_mul_rpow_neg (σ := 3) riemannXi_order
    (by rw [riemannXi_zero]; norm_num) (by norm_num) (by norm_num)
  refine Summable.of_nonneg_of_le (fun ρ => by positivity) (fun ρ => ?_) (h.mul_left 4)
  rw [zeroDivisor_riemannXi, Int.cast_natCast]
  rcases eq_or_ne (zeroMult ρ) 0 with h0 | h0
  · simp [h0]
  have hρ : ρ ≠ 0 := by rintro rfl; simpa using (re_mem_of_zeroMult_ne_zero h0).1
  have hn : 0 < ‖ρ‖ := norm_pos_iff.mpr hρ
  have h3 : ‖ρ‖ ^ (-3 : ℝ) = (‖ρ‖ ^ 3)⁻¹ := by
    rw [Real.rpow_neg hn.le]; norm_cast
  have h4 : ‖ρ‖ ≤ ‖ρ - 1 / 2‖ + 1 / 2 := by
    simpa using norm_add_le (ρ - 1 / 2) (1 / 2 : ℂ)
  have h5 : ‖ρ‖ ^ 3 ≤ 4 * (1 + ‖ρ - 1 / 2‖ ^ 3) := by
    set a := ‖ρ - 1 / 2‖
    have ha : 0 ≤ a := norm_nonneg _
    calc ‖ρ‖ ^ 3 ≤ (a + 1 / 2) ^ 3 := by gcongr
      _ ≤ _ := by nlinarith [mul_nonneg (add_nonneg ha (by norm_num : (0:ℝ) ≤ 1 / 2)) (sq_nonneg (a - 1 / 2))]
  rw [h3, mul_left_comm]
  gcongr
  rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), inv_mul_le_iff₀ (by positivity)]
  linarith

end QOU.Transcendental.Zeta.Weil
