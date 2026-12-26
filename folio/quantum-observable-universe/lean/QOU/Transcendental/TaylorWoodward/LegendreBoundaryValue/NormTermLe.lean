/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.LegendreConvolution
import QOU.Transcendental.TaylorWoodward.LegendreHalfSum
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Topology.Order.IntermediateValue

set_option autoImplicit false

/-!
# The value of `∑ g k w ^ k` on the unit circle

`f x = ∑ g k x ^ k` satisfies `f x ^ 2 * (1 - x) = 1` and has a positive real part in the open disc. By Abel's
theorem its boundary value `s` satisfies `s ^ 2 * (1 - w) = 1` and `0 ≤ Re s`.
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {x : ℂ}

theorem norm_term_le (x : ℂ) (k : ℕ) : ‖((gc k : ℝ) : ℂ) * x ^ k‖ ≤ ‖x‖ ^ k := by
  rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (gc_pos (R := ℝ) k).le]
  exact mul_le_of_le_one_left (by positivity) (gc_le_one k)

end

end MathlibExt.LegendreSum
