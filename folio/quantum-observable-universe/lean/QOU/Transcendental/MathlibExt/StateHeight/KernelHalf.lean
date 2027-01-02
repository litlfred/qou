import QOU.Transcendental.MathlibExt.StateHeight.KernelReflect
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelShift

/-!
# The dilogarithm kernel on the line through b/2

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 kernel_half
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.QCalculus.FigureEightResurgence (nrm kernel_conj kernel_shift) in
/-- **On the line `Re w = b/2`** the normalised kernel has absolute value `1/(2 cosh(πy/b))`. -/
theorem kernel_half {b : ℝ} (hb : 0 < b) (y : ℝ) :
    ‖nrm b * Complex.Faddeev.stateKernel b 0 (((b / 2 : ℝ) : ℂ) + y * I)‖ ^ 2 * (1 + Real.exp (2 * Real.pi * y / b)) ^ 2 =
      Real.exp (2 * Real.pi * y / b) := by
  obtain ⟨w, hw⟩ : ∃ w : ℂ, w = ((b / 2 : ℝ) : ℂ) + y * I := ⟨_, rfl⟩
  obtain ⟨u, hu⟩ : ∃ u, u = (starRingEnd ℂ) w := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = Real.exp (2 * Real.pi * y / b) := ⟨_, rfl⟩
  have r0 : 0 < r := hr ▸ Real.exp_pos _
  have bi : 0 < b⁻¹ := inv_pos.2 hb
  have bc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have wr : w.re = b / 2 := by rw [hw]; simp
  have ue : u = ((b / 2 : ℝ) : ℂ) - y * I := by
    rw [hu, hw, map_add, map_mul, conj_ofReal, conj_ofReal, conj_I]; ring
  have X : exp (2 * Real.pi * I * (b : ℂ)⁻¹ * u) = ((-r : ℝ) : ℂ) := by
    have : (2 * Real.pi * I * (b : ℂ)⁻¹ * u : ℂ) = ((2 * Real.pi * y / b : ℝ) : ℂ) + Real.pi * I := by
      rw [ue]; push_cast; field_simp; linear_combination (-(2 * y) : ℂ) * I_sq
    rw [this, exp_add, exp_pi_mul_I, hr]; push_cast; ring
  have X1 : exp (2 * Real.pi * I * (b : ℂ)⁻¹ * u) ≠ 1 := by
    rw [X]; intro h
    have : -r = 1 := by exact_mod_cast h
    linarith
  have s := congrArg norm (kernel_shift (by simpa using hb) X1)
  have rf := congrArg norm (kernel_reflect hb (w := w) (v := u + (b : ℂ)⁻¹) (by rw [wr]; positivity) (by rw [wr]; linarith)
    (by rw [ue, hw]; push_cast; ring))
  have cj := congrArg norm (kernel_conj hb (w := w) (by rw [wr]; positivity) (by rw [wr]; linarith))
  rw [norm_conj, ← hu] at cj
  have n1 : ‖nrm b‖ = 1 := by
    have e : (-(Real.pi * I * (((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6)) : ℂ) =
        ((-(Real.pi * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)) : ℝ) : ℂ) * I := by push_cast; ring
    rw [nrm, e, norm_exp_ofReal_mul_I]
  have e2 : exp (-(2 * Real.pi * I * (b : ℂ)⁻¹) * u) = (exp (2 * Real.pi * I * (b : ℂ)⁻¹ * u))⁻¹ := by
    rw [← exp_neg]; congr 1; ring
  rw [e2, X, norm_neg, norm_mul, norm_div, norm_inv, norm_pow, norm_real, Real.norm_eq_abs, abs_neg, abs_of_pos r0,
    show (1 : ℂ) - ((-r : ℝ) : ℂ) = ((1 + r : ℝ) : ℂ) by push_cast; ring, norm_real, Real.norm_of_nonneg (by linarith)] at s
  rw [norm_mul, norm_mul, norm_mul, n1, one_mul, one_mul, norm_one] at rf
  rw [norm_mul, norm_mul, n1, one_mul, one_mul] at cj
  rw [← hw, ← hr, norm_mul, n1, one_mul]
  rw [← cj] at s
  obtain ⟨S, hS⟩ : ∃ S, S = ‖Complex.Faddeev.stateKernel b 0 w‖ := ⟨_, rfl⟩
  rw [← hS] at rf s ⊢
  have p : (1 + r) ≠ 0 := by positivity
  generalize ‖Complex.Faddeev.stateKernel b 0 (u + (b : ℂ)⁻¹)‖ = T at s rf
  field_simp at s
  linear_combination S * s + r * rf

end Complex.StateHeight
