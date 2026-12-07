import QOU.MassTheory.TorusInflection
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `TorusInflectionReal`, step 1 of 2: `cos_q_mul_inflection`

Split from `QOU.Transcendental.MassTheory.TorusInflectionReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TorusInflectionReal.lean`.

Archimedean step: T3 cos_q_mul_inflection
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

end QOU.Mass.TorusInflection
