import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel

/-!
# Resurgence of partial theta series: the lateral sums as ray integrals: `exp_rot`

A step of `LateralSum`.

Archimedean step: T2 exp_rot
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The point of the upper half-plane at the coordinate `x`. -/
noncomputable def toUpper (b : ℕ) (x : ℂ) : ℂ := I / (2 * π * b * x)

theorem exp_rot {x : ℂ} (hx : x ≠ 0) {ε β : ℝ} (hβ : β = π / 2 - x.arg - ε) :
    exp (-(β * I)) = x / ‖x‖ * exp (ε * I) * -I := by
  have h4 : (‖x‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 hx).ne'
  have h2 : x / ‖x‖ = exp (x.arg * I) := by
    rw [div_eq_iff h4, mul_comm]; exact (norm_mul_exp_arg_mul_I x).symm
  have h3 : -I = exp (-(π / 2 * I)) := by rw [exp_neg, exp_pi_div_two_mul_I, inv_I]
  rw [h2, h3, ← exp_add, ← exp_add, hβ]; congr 1; push_cast; ring

end MathlibExt.PartialTheta
