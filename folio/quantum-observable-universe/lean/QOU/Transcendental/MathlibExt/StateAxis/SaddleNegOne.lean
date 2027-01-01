import QOU.Transcendental.MathlibExt.StateAxis.Defs
import QOU.Transcendental.MathlibExt.StateAxis.CritIm

/-!
# The saddle on the line Re z = -1

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 saddle_neg_one
-/

set_option autoImplicit false

namespace Complex.StateAxis


/-- The point `−1 + ic` with `c = 3 log p/π`, `p³ = p + 1`, is a critical point of the exponent of `5₂` for `m = −1`. -/
theorem saddle_neg_one {p c : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1.32 < p) (p2 : p < 1.33) (hc : c = 3 / Real.pi * Real.log p) :
    0.257 < c ∧ c < 0.2745 ∧ upperDer 2 (-1) (-1 + c * I) = 0 := by
  have pi := Real.pi_pos
  have p0 : 0 < p := by linarith
  obtain ⟨a, b⟩ := crit_im p1 p2 (y := c / 2) (by rw [hc]; field_simp)
  refine ⟨by linarith, by linarith, ?_⟩
  have e : 1 + exp (Real.pi * I * (-1 + c * I)) = ((Real.exp (-(2 * Real.log p)) : ℝ) : ℂ) := by
    have k : (Real.pi * I * (-1 + c * I) : ℂ) = ((-(3 * Real.log p) : ℝ) : ℂ) - Real.pi * I := by
      have : Real.pi * c = 3 * Real.log p := by rw [hc]; field_simp
      have : (Real.pi : ℂ) * c = 3 * Real.log p := by exact_mod_cast this
      push_cast
      linear_combination (Real.pi * c : ℂ) * I_sq - this
    rw [k, exp_sub, exp_pi_mul_I, ← ofReal_exp]
    have r : 1 - Real.exp (-(3 * Real.log p)) = Real.exp (-(2 * Real.log p)) := by
      rw [Real.exp_neg, Real.exp_neg, mul_comm 3, mul_comm 2, Real.exp_mul, Real.exp_mul, Real.exp_log p0]
      norm_cast
      field_simp
      linear_combination hp
    rw [← r]; push_cast; ring
  rw [upperDer, e, ← ofReal_log (Real.exp_pos _).le, Real.log_exp, hc]
  push_cast
  field_simp
  ring

end Complex.StateAxis
