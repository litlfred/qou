import QOU.Transcendental.MathlibExt.StateHeight.KernelHalf
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The integrand of 5₂ on the line through b/2

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 powKernel_half
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.QCalculus.FigureEightResurgence (nrm) in
open Complex.Faddeev in
/-- **The integrand of `5₂` at `ζ = −1/b` is at most `1` on the line `Re w = b/2`.** -/
theorem powKernel_half {b : ℝ} (hb : 0 < b) (y : ℝ) :
    ‖powKernel 2 1 b (-(b : ℂ)⁻¹) (((b / 2 : ℝ) : ℂ) + y * I)‖ ≤ 1 := by
  have k := kernel_half hb y
  obtain ⟨w, hw⟩ : ∃ w : ℂ, w = ((b / 2 : ℝ) : ℂ) + y * I := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = Real.exp (Real.pi * y / b) := ⟨_, rfl⟩
  have r0 : 0 < r := hr ▸ Real.exp_pos _
  have r2 : Real.exp (2 * Real.pi * y / b) = r ^ 2 := by rw [hr, ← Real.exp_nat_mul]; congr 1; push_cast; ring
  have bc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have n1 : ‖nrm b‖ = 1 := by
    have e : (-(Real.pi * I * (((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6)) : ℂ) =
        ((-(Real.pi * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)) : ℝ) : ℂ) * I := by push_cast; ring
    rw [nrm, e, norm_exp_ofReal_mul_I]
  have g : ‖exp (-(Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w)))‖ = r⁻¹ := by
    have : (-(Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w)) : ℂ) = ((-(Real.pi * y / b) : ℝ) : ℂ) +
        ((Real.pi * (y ^ 2 + b ^ 2 / 4 + 1 / 2) : ℝ) : ℂ) * I := by
      rw [hw]; push_cast; field_simp
      linear_combination (16 * y - 16 * I * b * y ^ 2) * I_sq
    rw [this, exp_add, norm_mul, norm_exp_ofReal_mul_I, mul_one, ← ofReal_exp, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le,
      Real.exp_neg, hr]
  have q : ‖exp (2 * Real.pi * I * -(b : ℂ)⁻¹ * w)‖ = r ^ 2 := by
    have : (2 * Real.pi * I * -(b : ℂ)⁻¹ * w : ℂ) = ((2 * Real.pi * y / b : ℝ) : ℂ) + ((-Real.pi : ℝ) : ℂ) * I := by
      rw [hw]; push_cast; field_simp; linear_combination (-(2 * y) : ℂ) * I_sq
    rw [this, exp_add, norm_mul, norm_exp_ofReal_mul_I, mul_one, ← ofReal_exp, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le, r2]
  rw [← hw] at k ⊢
  obtain ⟨F, hF⟩ : ∃ F, F = ‖extension b w‖ := ⟨_, rfl⟩
  have F0 : 0 ≤ F := hF ▸ norm_nonneg _
  have kn : ‖nrm b * stateKernel b 0 w‖ = F ^ 2 * r⁻¹ := by
    rw [norm_mul, n1, one_mul, stateKernel, mul_zero, zero_mul, exp_zero, mul_one, norm_mul, norm_pow, g, hF]
  rw [kn, r2] at k
  -- `F² (1 + r²) = r²`
  have k2 : F ^ 2 * (1 + r ^ 2) = r ^ 2 := by
    have : (F ^ 2 * (1 + r ^ 2)) ^ 2 = (r ^ 2) ^ 2 := by
      calc _ = (F ^ 2 * r⁻¹) ^ 2 * (1 + r ^ 2) ^ 2 * r ^ 2 := by field_simp
        _ = _ := by rw [k]; ring
    exact (sq_eq_sq₀ (by positivity) (by positivity)).1 this
  have F1 : F ≤ 1 := by
    refine (sq_le_one_iff₀ F0).1 (le_of_mul_le_mul_right ?_ (by positivity : 0 < 1 + r ^ 2))
    rw [k2, one_mul]; linarith
  have e : ‖powKernel 2 1 b (-(b : ℂ)⁻¹) w‖ = F ^ 3 := by
    have g2 : exp (-((2 : ℕ) * (Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w)))) =
        exp (-(Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w))) ^ 2 := by rw [← exp_nat_mul]; congr 1; ring
    rw [powKernel, g2, norm_mul, norm_mul, norm_pow, norm_pow, g, q, ← hF]; field_simp
  rw [e]
  exact pow_le_one₀ F0 F1

end Complex.StateHeight
