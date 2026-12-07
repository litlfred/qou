import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Complex.Basic

/-!
# The majorant `2^{−n−1} A (n+1)^i` is summable
-/

set_option autoImplicit false

namespace QOU.Transcendental.Core.HasseControl

open QOU.Core.NewtonDifference Finset

/-- The majorant `2^{−n−1} A (n+1)^i` is summable. -/
theorem summable_majorant (A : ℝ) (i : ℕ) :
    Summable fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) * (A * ((n : ℝ) + 1) ^ i) := by
  have h := (summable_nat_add_iff 1).2
    (summable_pow_mul_geometric_of_norm_lt_one (R := ℝ) i (r := 1 / 2) (by norm_num))
  refine (h.mul_left A).congr fun n => ?_
  push_cast; ring


end QOU.Transcendental.Core.HasseControl
