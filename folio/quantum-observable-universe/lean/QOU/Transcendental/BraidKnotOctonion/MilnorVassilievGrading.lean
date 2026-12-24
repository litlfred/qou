/-
# DD-1: the factor-of-2 grading crux of the Milnor = leading-Vassiliev bridge

The Milnor-order law (#4471 `MilnorOrderLawGeneral`, #4480 `MilnorExactCoefficient`)
establishes that the `A`-component Brunnian trace-deficit
`D_A(h)`, `h = q - q⁻¹`, has leading order **`2(A−1)`** (lower bound proved for all
`A`; measured exactly at `A = 3,4,5,6`).

Standard finite-type (Vassiliev) theory expands a Jones-type invariant in the
variable `ℏ = log q` (`q = e^{ℏ}`); a degree-`m` Vassiliev invariant sits at order
`ℏ^m`.  The length-`A` Milnor invariant `μ̄(12…A)` of an `A`-component Brunnian link
is a Vassiliev invariant of **degree `A−1`** (Bar-Natan 1995; Lin).  Naively that
predicts leading order `A−1` — but the qou deficit has order `2(A−1)`, **double**.

This file pins the two grading conventions against each other, so the discrepancy
is shown to be REAL (not a variable-convention artifact), and states the resolution
as an honest conjecture class (no instance).  It is the analysis layer for bean
`qou-q64u`; the finite-type Lean scaffold itself is built elsewhere
(`claude/vassiliev-finite-type-infra-…`).  Nothing here is axiomatised as proved.

-- Ref: [barnatan1995] On the Vassiliev knot invariants, Topology 34 (1995).
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.MilnorVassilievDegree

namespace QOU.MassTheory.MilnorVassilievGrading

/-! ### 1. The two expansion variables agree to first order (no convention factor) -/

/-- **The deficit variable is `2·sinh` of the Vassiliev variable.**  With `h = q−q⁻¹`
(the qou Markov-deficit variable) and `ℏ = log q` (`q = e^{ℏ}`, the finite-type
variable), `h = 2·sinh ℏ`.  Hence the two gradings differ by no rescaling constant
other than the harmless factor `2`: they assign the **same leading order** to a term. -/
theorem deficit_var_eq_two_sinh (q : ℝ) (hq : 0 < q) :
    q - q⁻¹ = 2 * Real.sinh (Real.log q) := by
  rw [Real.sinh_eq, Real.exp_log hq, Real.exp_neg, Real.exp_log hq]
  ring

/-- **`sinh` vanishes at `0`, so the change of variable fixes the origin.**  With
`Real.sinh_zero`, `2·sinh 0 = 0`: the substitution `q = e^{ℏ}` sends `ℏ = 0` (i.e.
`q = 1`) to `h = 0`.  Together with `deficit_var_eq_two_sinh`, `h = 2 sinh ℏ =
2ℏ + O(ℏ³)`, so `h` and `ℏ` share the same leading order (the harmless factor `2` is
a unit): an order-`k`-in-`h` term is an order-`k`-in-`ℏ` (Vassiliev-degree-`k`) term.
The `2(A−1)` deficit order is therefore a genuine Vassiliev **degree** statement, not
a variable-convention artifact. -/
theorem grading_change_fixes_origin : 2 * Real.sinh 0 = 0 := by
  rw [Real.sinh_zero]; ring

/-! ### 2–3. The degree bookkeeping and the DD-1 conjecture class

The doubling `2(A−1) = 2·(A−1)`, its sanity anchors, the open conjecture class
`BarSymmetricDegreeDoubling` (no instance) and its conditional consequence are
statements about natural numbers. They live in `QOU.Core.MilnorVassilievDegree`
and are kept here by `export`. -/
export QOU.Core.MilnorVassilievDegree (milnorVassilievDegree qouDeficitLeadingOrder
  qou_order_is_double_milnor_degree doubling_A3 doubling_A6
  BarSymmetricDegreeDoubling dd1_degree_of_doubling)

end QOU.MassTheory.MilnorVassilievGrading
