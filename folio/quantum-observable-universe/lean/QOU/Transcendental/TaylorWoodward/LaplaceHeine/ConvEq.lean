/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreBoundaryValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.NatAntidiagonal

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials

`legSum θ m = P_m (cos θ)`, given by its cosine sum. For `0 < θ < π`,
`√(2 m + 1) P_m (cos θ) - 2 / √(π sin θ) * cos ((m + 1/2) θ - π/4)` tends to zero.
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- the Legendre polynomial `P_m` at `cos θ` -/
def legSum (θ : ℝ) (m : ℕ) : ℝ := ∑ p ∈ antidiagonal m, gc p.1 * gc p.2 * Real.cos ((p.1 - p.2) * θ)

theorem conv_eq (θ : ℝ) (m : ℕ) : conv (fun k => ((gc k : ℝ) : ℂ)) (Complex.exp (θ * Complex.I)) (Complex.exp (-(θ * Complex.I))) m =
    ∑ p ∈ antidiagonal m, ((gc p.1 * gc p.2 : ℝ) : ℂ) * Complex.exp (((p.1 - p.2) * θ : ℝ) * Complex.I) := by
  refine sum_congr rfl fun p _ => ?_
  rw [← Complex.exp_nat_mul, ← Complex.exp_nat_mul]
  push_cast
  rw [show ((p.1 : ℂ) - p.2) * θ * Complex.I = p.1 * (θ * Complex.I) + p.2 * -(θ * Complex.I) by ring, Complex.exp_add]
  ring

end

end MathlibExt.LegendreSum
