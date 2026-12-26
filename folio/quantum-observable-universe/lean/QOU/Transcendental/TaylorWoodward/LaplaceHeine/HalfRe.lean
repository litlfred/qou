/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.LegFold

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `half_re`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- the half sum as a real part -/
theorem half_re (θ : ℝ) (m N : ℕ) : √(2 * m + 1) * ∑ k ∈ range N, gc (m - k) * gc k * Real.cos ((m - 2 * k) * θ) =
    (Complex.exp ((m * θ : ℝ) * Complex.I) * ∑ k ∈ range N, ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) *
      Complex.exp ((-2 * θ : ℝ) * Complex.I) ^ k).re := by
  rw [mul_sum, mul_sum, Complex.re_sum]
  refine sum_congr rfl fun k _ => ?_
  rw [← Complex.exp_nat_mul, mul_left_comm (Complex.exp _), ← Complex.exp_add,
    show ((m * θ : ℝ) : ℂ) * Complex.I + k * (((-2 * θ : ℝ) : ℂ) * Complex.I) = (((m - 2 * k) * θ : ℝ) : ℂ) * Complex.I by
      push_cast; ring, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re]
  ring

end

end MathlibExt.LegendreSum
