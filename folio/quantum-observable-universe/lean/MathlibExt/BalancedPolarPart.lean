/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Polar parts balanced at a second point
-/

set_option autoImplicit false

open Polynomial

namespace Complex.LineResidue

/-- the polar part made integrable on lines, the simple pole being balanced at `b` -/
noncomputable def balancedPolar {K : Type*} [Field K] (b a : K) (A : K[X]) (s : K) : K :=
  A.coeff 1 * ((s - a)⁻¹ - (s - b)⁻¹) + ∑ r ∈ Finset.range A.natDegree, A.coeff (r + 2) * (s - a)⁻¹ ^ (r + 2)

/-- What the balanced polar part leaves out is analytic at `a`. -/
theorem eval_sub_balancedPolar {K : Type*} [Field K] (b a : K) (A : K[X]) (s : K) :
    A.eval (s - a)⁻¹ - balancedPolar b a A s = A.coeff 0 + A.coeff 1 * (s - b)⁻¹ := by
  have h : A.eval (s - a)⁻¹ = ∑ r ∈ Finset.range (A.natDegree + 2), A.coeff r * (s - a)⁻¹ ^ r :=
    eval_eq_sum_range' (by omega) _
  rw [h, Finset.sum_range_succ', Finset.sum_range_succ', balancedPolar]
  simp only [add_assoc, Nat.reduceAdd, zero_add, pow_one, pow_zero, mul_one]
  ring

end Complex.LineResidue
