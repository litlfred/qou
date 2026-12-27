import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.IntervalCases
import Mathlib.Algebra.Ring.Defs

/-!
# Is a gravity vertex operator expected? Dimension counts (scope (a), nothing wired)

Two exact statements behind the decision in the audit `2026-12-19-gravity-vertex-operator-expectation`.

* Classical count: the traceless symmetric square of a rank `d` object has dimension
  `d (d + 1) / 2 - 1`, written without division as `2 (t + 1) = d (d + 1)`.  It is zero exactly when
  `d = 1`, and five exactly when `d = 3`.  So a residual of rank one has no traceless symmetric channel,
  and the five-dimensional spin-two channel needs a rank-three residual.
* Quantum count over any commutative ring with `q * qi = 1`: the residual of the vacuum object has
  dimension `[2] - 1`.  It differs from the trivial dimension `1` by `(q - 1)^2 qi` and from the
  spin-one dimension `[3]` by `(q^2 + 1) (q^2 - q + 1) qi^2`.

No measured value enters.  Whether the symmetric-square trace channel `P_0` is the one built from
evaluation and coevaluation is the open premise of the graviton candidate; it is not assumed here.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.GravityVertexExpectation

/-- Rank-one residual: no traceless symmetric channel. -/
theorem traceless_sym2_zero_iff (d t : ℕ) (hd : 1 ≤ d) (h : 2 * (t + 1) = d * (d + 1)) :
    t = 0 ↔ d = 1 := by
  constructor
  · intro ht
    subst ht
    nlinarith
  · intro hd1
    subst hd1
    omega

/-- Spin-two (dimension five) traceless symmetric channel needs a rank-three residual. -/
theorem traceless_sym2_five_iff (d t : ℕ) (hd : 1 ≤ d) (h : 2 * (t + 1) = d * (d + 1)) :
    t = 5 ↔ d = 3 := by
  constructor
  · intro ht
    subst ht
    have : d * (d + 1) = 12 := by omega
    have hd3 : d ≤ 3 := by nlinarith
    interval_cases d <;> omega
  · intro hd3
    subst hd3
    omega

variable {R : Type*} [CommRing R]

/-- The residual dimension `[2] - 1` exceeds the trivial dimension by `(q - 1)^2 q⁻¹`. -/
theorem residual_dim_sub_one (q qi : R) (h : q * qi = 1) :
    (q + qi - 1) - 1 = (q - 1) ^ 2 * qi := by
  linear_combination (2 - q) * h

/-- The residual dimension differs from the spin-one dimension by `(q^2+1)(q^2-q+1) q⁻²`. -/
theorem spin_one_sub_residual_dim (q qi : R) (h : q * qi = 1) :
    (q ^ 2 + 1 + qi ^ 2) - (q + qi - 1) = (q ^ 2 + 1) * (q ^ 2 - q + 1) * qi ^ 2 := by
  linear_combination (-((q ^ 2 - q + 2) * (1 + q * qi) - qi)) * h

/-- The bidoublet `V ⊗ V*` has dimension `[2]^2`; removing the singlet vacuum leaves `[3]`, the spin-one dimension. -/
theorem bidoublet_minus_singlet (q qi : R) (h : q * qi = 1) :
    (q + qi) ^ 2 - 1 = q ^ 2 + 1 + qi ^ 2 := by
  linear_combination 2 * h

end QOU.EightfoldWay.GravityVertexExpectation
