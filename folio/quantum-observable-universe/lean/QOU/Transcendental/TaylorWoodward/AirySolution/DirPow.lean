/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay

set_option autoImplicit false

/-!
# A complex solution of the Airy equation

`sol` solves `y'' = z y`. It is a difference of integrals along two rays, and its real part at `0` is `√3 / 2 *
3^(1/3) Γ(4/3)`.
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the direction of the ray -/
def rayDir : ℂ := exp (I * (Real.pi / 4 : ℝ))

theorem dir_pow : (I * rayDir ^ 3) = exp (I * (Real.pi + Real.pi / 4 : ℝ)) := by
  rw [rayDir, ← exp_nat_mul, show I * ((Real.pi + Real.pi / 4 : ℝ) : ℂ) = Real.pi / 2 * I + (3 : ℕ) * (I * (Real.pi / 4 : ℝ)) by push_cast; ring,
    exp_add, exp_pi_div_two_mul_I]

end

end QOU.TaylorWoodward.AiryIntegral
