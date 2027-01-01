import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Theorem15.TypeTwo

/-!
# McSpirit–Rolen, Theorem 1.5: `exists_direction`

A step of `Theorem15`.

Archimedean step: T2 exists_direction
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- A direction admissible at `w`, moved by a multiple of `2π` to within `π/2` of `arg w`. -/
theorem exists_direction {θ : ℝ} {w : ℂ} (h : 0 < Real.cos (θ - w.arg)) :
    ∃ θ' : ℝ, exp (θ' * I) = exp (θ * I) ∧ Real.cos θ' = Real.cos θ ∧ |θ' - w.arg| < π / 2 := by
  refine ⟨w.arg + (exp (((θ - w.arg : ℝ) : ℂ) * I)).arg, ?_, ?_, ?_⟩
  · push_cast
    have h1 := norm_mul_exp_arg_mul_I (exp (((θ - w.arg : ℝ) : ℂ) * I))
    rw [norm_exp_ofReal_mul_I, ofReal_one, one_mul] at h1
    push_cast at h1
    rw [add_mul, exp_add, h1, ← exp_add]; congr 1; ring
  · have h1 : exp (((w.arg + (exp (((θ - w.arg : ℝ) : ℂ) * I)).arg : ℝ) : ℂ) * I) =
        exp (θ * I) := by
      push_cast
      have h1 := norm_mul_exp_arg_mul_I (exp (((θ - w.arg : ℝ) : ℂ) * I))
      rw [norm_exp_ofReal_mul_I, ofReal_one, one_mul] at h1
      push_cast at h1
      rw [add_mul, exp_add, h1, ← exp_add]; congr 1; ring
    have := congrArg Complex.re h1
    rwa [exp_ofReal_mul_I_re, exp_ofReal_mul_I_re] at this
  · rw [add_sub_cancel_left, abs_arg_lt_pi_div_two_iff]
    left; rwa [exp_ofReal_mul_I_re]

end QOU.MassTheory.McSpiritRolenModularResurgence
