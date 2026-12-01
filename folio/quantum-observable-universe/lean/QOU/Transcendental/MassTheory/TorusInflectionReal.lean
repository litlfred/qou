import QOU.MassTheory.TorusInflection
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Trigonometric inflection parameters for `(2, q)`-torus curves

Real-trigonometric companion to `QOU.MassTheory.TorusInflection` inside the
`QOU/Transcendental/` analytic boundary (`qou-dk7p`), proving that
`t_k = (2k + 1)π/q` (`k < q`) give `q` distinct parameter values with
`cos(q t_k) = -1`.

-- Ref: [leitner2026] mass-theory/frenet-framing-is-not-an-invariant; beans `qou-m3sh`, `qou-dk7p`.
-/

set_option autoImplicit false

namespace QOU.Mass.TorusInflection

/-- At `t_k = (2k + 1)π/q` one has `cos(q t_k) = -1`. -/
theorem cos_q_mul_inflection (q : ℕ) (hq : 0 < q) (k : ℕ) :
    Real.cos ((q : ℝ) * ((2 * k + 1) * Real.pi / q)) = -1 := by
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have h : (q : ℝ) * ((2 * k + 1) * Real.pi / q) = Real.pi + k * (2 * Real.pi) := by
    field_simp
    ring
  rw [h, Real.cos_add_nat_mul_two_pi, Real.cos_pi]

/-- The `q` parameters `t_k`, `k < q`, are distinct: the inflections come `q` at a time. -/
theorem inflection_params_injective (q : ℕ) :
    Function.Injective (fun k : Fin q => (2 * (k : ℝ) + 1) * Real.pi / q) := by
  intro a b hab
  have hpi := Real.pi_pos
  simp only at hab
  have h : (2 * (a : ℝ) + 1) * Real.pi = (2 * (b : ℝ) + 1) * Real.pi := by
    rcases Nat.eq_zero_or_pos q with hq | hq
    · exact absurd a.isLt (by simp [hq])
    · have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
      exact (div_left_inj' hq').1 hab
  have h2 : (a : ℝ) = b := by
    have := mul_right_cancel₀ hpi.ne' h
    linarith
  exact Fin.ext (by exact_mod_cast h2)

end QOU.Mass.TorusInflection
