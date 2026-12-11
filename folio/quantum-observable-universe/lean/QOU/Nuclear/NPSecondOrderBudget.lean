import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The n–p cell at second order: the nucleon trace is fourth order, and one tower (2026-12-08)

Issue #13022, bean `qou-np2o`. Audit `docs/audits/2026-12-08-np-second-order-remainder.md` part 3;
probe `computations/probes/np_second_order/probe_budget.py` (preregistered, commit `07cc2926e`).

Ring-first (§7c): a commutative ring, `qi` the inverse of `q` through `q * qi = 1`, no fractions,
no measured value.

## What is proved

1. `negP_eq` and `trace_eq`: the plain trace of `V³` on a nucleon weight space, `t = −P·q⁻⁶`, is
   exactly `t = 3 − (q − q⁻¹)⁴·[3]` with `[3] = q² + 1 + q⁻²`. So `t/3` differs from 1 only at
   fourth order: the nucleon trace contributes nothing to the cell's second order.
2. `dressed_unit_weight`: in the jet-tower form `m = m⁽⁰⁾ + Σ_{n≥1} xⁿ Δ⁽ⁿ⁾`, written in closed
   form with `T·(1 − x) = 1`, the unit-weight reading `Δ⁽ⁿ⁾ = m⁽⁰⁾` gives `m = T·m⁽⁰⁾`.
   A free mass (`Δ⁽ⁿ⁾ = 0`) is `m⁽⁰⁾` (`dressed_free`).
3. `split_one_tower`: the difference of two dressed bound masses is `T` times the difference
   of their level-zero masses; `ratio_cancels_if_unit_dressed`: if the unit were dressed too, the
   tower would cancel from the ratio (cleared form).
4. `trace_twist_invariant`: conjugating by an invertible `J` (`Ji * J = 1`) leaves a trace
   unchanged, for any cyclic functional `tr : A → R` on any ring `A` of operators. With `J` a weight-zero Drinfeld twist (Drinfeld–Kohno), this is why the
   associator's second-order term does not reach the cell (audit part 4, reading A2).

## What is NOT claimed

That the electron is "free" in the sense of `prop:jet-tower-convergence` (`Δ⁽ⁿ⁾ = m⁽ⁿ⁾(free) −
m⁽ⁿ⁾(atom)` is zero for an unbound class mass). That is the reading the audit states. The
convergence of the series is `prop:jet-tower-convergence`, not reproved here.
-/

namespace QOU.Nuclear.NPSecondOrderBudget

variable {R : Type*} [CommRing R]

/-- The intertwiner polynomial (as in `NPSplitR2Structure.P`). -/
def P (q : R) : R := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- `q⁶·t = −P = 3q⁶ − (q² − 1)⁴(q⁴ + q² + 1)`. -/
theorem negP_eq (q : R) : -P q = 3 * q ^ 6 - (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by
  unfold P; ring

/-- `t = −P·qi⁶ = 3 − (q − qi)⁴·(q² + 1 + qi²)`: the nucleon trace over 3 is fourth order. -/
theorem trace_eq {q qi : R} (h : q * qi = 1) :
    -P q * qi ^ 6 = 3 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2) := by
  unfold P
  linear_combination
    (-q ^ 11 * qi ^ 5 - q ^ 10 * qi ^ 4 + 3 * q ^ 9 * qi ^ 5 - q ^ 9 * qi ^ 3 + 3 * q ^ 8 * qi ^ 4
      - q ^ 8 * qi ^ 2 - 3 * q ^ 7 * qi ^ 5 + 3 * q ^ 7 * qi ^ 3 - q ^ 7 * qi - 3 * q ^ 6 * qi ^ 4
      + 3 * q ^ 6 * qi ^ 2 - q ^ 6 + 5 * q ^ 5 * qi ^ 5 - 3 * q ^ 5 * qi ^ 3 + 3 * q ^ 5 * qi
      + 5 * q ^ 4 * qi ^ 4 - 3 * q ^ 4 * qi ^ 2 - q ^ 4 - 3 * q ^ 3 * qi ^ 5 + 5 * q ^ 3 * qi ^ 3
      + 4 * q ^ 3 * qi - 3 * q ^ 2 * qi ^ 4 - 3 * q ^ 2 * qi ^ 2 + 3 * q * qi ^ 5 + 4 * q * qi ^ 3
      + 3 * q * qi - qi ^ 4 + 3) * h

/-- Unit-weight tower: `m⁽⁰⁾ + x·T·m⁽⁰⁾ = T·m⁽⁰⁾` when `T·(1 − x) = 1`
(`Σ_{n≥1} xⁿ = x·T`). -/
theorem dressed_unit_weight {x T : R} (hT : T * (1 - x) = 1) (m0 : R) :
    m0 + x * T * m0 = T * m0 := by
  linear_combination (-m0) * hT

/-- A free mass has `Δ⁽ⁿ⁾ = 0` and is not dressed. -/
theorem dressed_free (x T m0 : R) : m0 + x * T * 0 = m0 := by ring

/-- Two dressed bound masses: their difference carries the tower once. -/
theorem split_one_tower {x T : R} (hT : T * (1 - x) = 1) (a b : R) :
    (a + x * T * a) - (b + x * T * b) = T * (a - b) := by
  linear_combination (b - a) * hT

/-- Cleared form of `T(a − b)/(T u) = (a − b)/u`: a dressed unit would cancel the tower. -/
theorem ratio_cancels_if_unit_dressed (T a b u : R) :
    (T * a - T * b) * u = (a - b) * (T * u) := by ring

/-- Non-vacuity: at `x = 0`, `T = 1` satisfies the hypothesis. -/
example : (1 : ℤ) * (1 - 0) = 1 := by ring

/-- A twist does not change a trace: `tr(J X Ji) = tr X` when `Ji * J = 1`, for any cyclic
functional `tr` (`tr (X Y) = tr (Y X)`) on a ring `A` of operators. -/
theorem trace_twist_invariant {A : Type*} [Ring A] (tr : A → R)
    (htr : ∀ X Y : A, tr (X * Y) = tr (Y * X)) (J Ji X : A) (hJ : Ji * J = 1) :
    tr (J * X * Ji) = tr X := by
  rw [mul_assoc, htr, mul_assoc, hJ, mul_one]

end QOU.Nuclear.NPSecondOrderBudget
