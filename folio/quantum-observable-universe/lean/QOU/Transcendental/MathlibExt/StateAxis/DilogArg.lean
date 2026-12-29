import QOU.Transcendental.MathlibExt.StateAxis.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The arguments of the two infinite products

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 dilog_arg
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- For `b² = it` and `z = 2bw − 1 − b²`: `q = e^{−2πt}`, `X = Y e^{−πt}` with `Y = −e^{πiz}`, and the products of the dual
variables have sizes `e^{−2π/t}` and `e^{−π(1 − Re z)/t}`. -/
theorem dilog_arg {t : ℝ} (ht : 0 < t) {b w z : ℂ} (hb : b ^ 2 = t * I) (hw : 2 * b * w = 1 + b ^ 2 + z) :
    nome b = exp (-((2 * Real.pi * t : ℝ) : ℂ)) ∧
      expMul b w = -exp (Real.pi * I * z) * exp (-(((2 * Real.pi * t : ℝ) : ℂ) / 2)) ∧
      ‖dualNome b‖ = Real.exp (-(2 * Real.pi / t)) ∧
      ‖dualNome b * expMul b⁻¹ w‖ = Real.exp (-(Real.pi * (1 - z.re) / t)) := by
  have t0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have b0 : b ≠ 0 := by rintro rfl; simp at hb; exact ht.ne' hb
  have d : dualNome b = exp ((-(2 * Real.pi / t) : ℝ) : ℂ) := by
    rw [dualNome]; congr 1
    rw [show b⁻¹ * b⁻¹ = (b ^ 2)⁻¹ by rw [sq, mul_inv], hb]; push_cast; field_simp
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [nome]; congr 1
    rw [← sq, hb]; push_cast; linear_combination (2 * Real.pi * t : ℂ) * I_sq
  · rw [expMul, show w * (2 * Real.pi * I * b) = Real.pi * I * (2 * b * w) by ring, hw, hb,
      show (Real.pi * I * (1 + t * I + z) : ℂ) = Real.pi * I + Real.pi * I * z + -(((2 * Real.pi * t : ℝ) : ℂ) / 2) by
        push_cast; linear_combination (Real.pi * t : ℂ) * I_sq, exp_add, exp_add, exp_pi_mul_I]
    ring
  · rw [d, norm_exp, ofReal_re]
  · have e : w * (2 * Real.pi * I * b⁻¹) = ((Real.pi / t : ℝ) : ℂ) * (1 + t * I + z) := by
      have : w * (2 * Real.pi * I * b⁻¹) = Real.pi * I * (2 * b * w) / b ^ 2 := by field_simp
      rw [this, hw, hb]; push_cast; field_simp
    rw [d, expMul, e, ← exp_add, norm_exp, add_re, ofReal_re, re_ofReal_mul]
    congr 1
    simp
    field_simp; ring

end Complex.StateAxis
