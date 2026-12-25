/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Polar parts balanced at a second point
-/

set_option autoImplicit false

open Polynomial

namespace Complex.LineResidue

/-- `A(u)` without its constant term and with the linear term `A₁ u` replaced by `A₁ (u - v)`. At `u = (s - a)⁻¹` and
`v = (s - b)⁻¹` this is the polar part at `a` made integrable on lines by balancing its simple pole at `b`. -/
def balancedPolar {R : Type*} [CommRing R] (A : R[X]) (u v : R) : R :=
  A.coeff 1 * (u - v) + ∑ r ∈ Finset.range A.natDegree, A.coeff (r + 2) * u ^ (r + 2)

/-- What the balanced polar part leaves out is analytic at `a`. -/
theorem eval_sub_balancedPolar {R : Type*} [CommRing R] (A : R[X]) (u v : R) :
    A.eval u - balancedPolar A u v = A.coeff 0 + A.coeff 1 * v := by
  have h : A.eval u = ∑ r ∈ Finset.range (A.natDegree + 2), A.coeff r * u ^ r :=
    eval_eq_sum_range' (by omega) _
  rw [h, Finset.sum_range_succ', Finset.sum_range_succ', balancedPolar]
  simp only [add_assoc, Nat.reduceAdd, zero_add, pow_one, pow_zero, mul_one]
  ring

end Complex.LineResidue
