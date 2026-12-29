import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.NormSqLe

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `qCoeff_sq`

A step of `ThetaDual`.

Archimedean step: T2 qCoeff_sq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem qCoeff_sq {C : ℝ} (hC : 0 ≤ C) (h : ∀ n, ‖g n‖ ≤ C) (h0 : g 0 = 0) : QCoeff (sq g) where
  zero := by simp [sq, h0]
  summable y hy := by
    have h1 : Summable fun n : ℕ => C * Real.exp (n * -(2 * π * y)) :=
      (Real.summable_exp_nat_mul_iff.2
          (by have := Real.pi_pos; nlinarith [mul_pos this hy])).mul_left C
    refine h1.of_nonneg_of_le (fun _ => by positivity) fun n => ?_
    rw [show -(2 * π * y * n) = n * -(2 * π * y) by ring]
    exact mul_le_mul_of_nonneg_right (norm_sq_le hC h n) (Real.exp_pos _).le

end MathlibExt.PartialTheta
