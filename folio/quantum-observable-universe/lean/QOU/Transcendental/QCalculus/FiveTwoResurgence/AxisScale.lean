import QOU.Transcendental.QCalculus.FiveTwoResurgence.Defs
import QOU.Transcendental.MathlibExt.StateAxis.AxisRoot

/-!
# The normalising factor on the imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 axis_scale
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- On the imaginary axis `|half b| ≤ 3 e^{−π/(4t)}`, so a bound with `e^{Q/t}` becomes one with `e^{(Q − π/4)/t}`. -/
theorem axis_scale {t C Q : ℝ} (ht : 0 < t) (t1 : t ≤ 1) {b g : ℂ} (hr : 0 < b.re) (hb : b ^ 2 = t * I)
    (h : ‖g‖ ≤ C * (b.re⁻¹ * Real.exp (Q / t))) :
    ‖half b‖ ≤ 3 * Real.exp (-(Real.pi / 4) / t) ∧ t ^ 10 * (‖half b * g‖ * Real.exp (-(Q - Real.pi / 4) / t)) ≤ 6 * |C| := by
  have pi := Real.pi_pos
  have tc : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  obtain ⟨-, et⟩ := Complex.StateAxis.axis_root ht hb
  have hh : ‖half b‖ ≤ 3 * Real.exp (-(Real.pi / 4) / t) := by
    have e : (-(Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 4)) : ℂ).re = Real.pi / 4 * t + -(Real.pi / 4) / t := by
      have : (-(Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 4)) : ℂ) =
          ((Real.pi / 4 * t + -(Real.pi / 4) / t : ℝ) : ℂ) + ((-(3 * Real.pi / 4) : ℝ) : ℂ) * I := by
        rw [inv_pow, hb, mul_inv, inv_I]; push_cast; field_simp
        linear_combination (-((t : ℂ) ^ 2) + 1) * I_sq
      rw [this, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
    rw [half, norm_exp, e, Real.exp_add]
    gcongr
    have : Real.pi / 4 * t ≤ 1 := by nlinarith [Real.pi_le_four]
    exact (Real.exp_le_exp.2 this).trans (by linarith [Real.exp_one_lt_d9])
  refine ⟨hh, ?_⟩
  have a0 := abs_nonneg C
  have b1 : b.re ≤ 1 := by nlinarith
  have tb : t ^ 10 * b.re⁻¹ ≤ 2 := by
    have : t ^ 10 * b.re⁻¹ = t ^ 9 * (2 * b.re) := by rw [pow_succ t 9]; nth_rw 2 [← et]; field_simp
    rw [this]
    have t9 : t ^ 9 ≤ 1 := pow_le_one₀ ht.le t1
    exact (mul_le_mul t9 (by linarith : 2 * b.re ≤ 2) (by positivity) zero_le_one).trans (one_mul _).le
  have cancel : Real.exp (-(Real.pi / 4) / t) * Real.exp (Q / t) * Real.exp (-(Q - Real.pi / 4) / t) = 1 := by
    rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_zero]; congr 1; ring
  replace h := h.trans (mul_le_mul_of_nonneg_right (le_abs_self C) (by positivity))
  rw [norm_mul]
  calc _ ≤ t ^ 10 * (3 * Real.exp (-(Real.pi / 4) / t) * (|C| * (b.re⁻¹ * Real.exp (Q / t))) *
        Real.exp (-(Q - Real.pi / 4) / t)) := by gcongr
    _ = 3 * |C| * (t ^ 10 * b.re⁻¹) *
        (Real.exp (-(Real.pi / 4) / t) * Real.exp (Q / t) * Real.exp (-(Q - Real.pi / 4) / t)) := by ring
    _ ≤ 3 * |C| * 2 := by rw [cancel, mul_one]; gcongr
    _ = _ := by ring

end QOU.QCalculus.FiveTwoResurgence
