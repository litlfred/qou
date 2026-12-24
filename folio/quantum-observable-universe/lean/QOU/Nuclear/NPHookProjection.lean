import QOU.Nuclear.NPSecondOrderBudget
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The n–p cell on the (2,1) hook block: no second-order content (2026-12-13)

Attack 5 of `docs/audits/2026-12-13-recent-results-vs-accuracy-gaps.md` §3.5. Audit
`docs/audits/2026-12-13-np-hook-projection.md`; probe `computations/probes/np_hook_projection/`
(preregistered, commit `8d7707c8e`).

Ring-first (§7c): a commutative ring, `qi` the inverse of `q` through `q * qi = 1`, no fractions,
no measured value.

The hook idempotent `e = K/(P P′)` of `H₃(q)` (PR #14113, `Sm36HookIdempotent`) is central and
cuts out the two-dimensional (2,1) block. On that block `H₃(q)` acts by the representation
`a = σ₀ = [[q, 1], [0, −qi]]`, `b = σ₁ = [[−qi, 0], [1, q]]` of #14113, so the hook-projected
per-state readout of the nucleon core `V³`, `V = σ₀σ₁⁻¹`, is `tr(V³)/2` on this representation.

## What is proved

1. `bInv_mul`, `mul_bInv`: `b⁻¹ = [[−q, 0], [1, qi]]`; `V_eq`: `V = [[1 − q², qi], [−qi, −qi²]]`.
2. `chi21_eq`: `tr(V³) = 2 − (q − qi)⁴·(q² + 1 + qi²)` on the (2,1) block.
3. `chi21_eq_trace_sub_one`: `tr(V³) = t − 1`, with `t = −P·qi⁶` the plain trace on a nucleon weight
   space (`NPSecondOrderBudget`); the dropped 1 is the `(3)` block (`V` acts there by `q·qi = 1`).
4. `hook_minus_wired`: `3·tr(V³) − 2·t = −(q − qi)⁴·(q² + 1 + qi²)`. So the per-state hook value
   `tr(V³)/2` and the wired `t/3` differ only at fourth order in `q − 1`: the hook projection
   cannot carry the cell's second-order remainder.
5. `markov_y21_D`: under convention D (`y_(1³) = 0`, `tr_M σ = q³/(q² + 1)`) the Markov weight of
   the block is `y_(2,1) = q²/(q² + 1)²`, i.e. `4·y_(2,1) = 1/cosh² ln q`: weighting the block by
   its Markov share is second order with negative sign (wrong direction).
6. `formB_trace`, `formB_trace_inv`: `tr σ = q − qi`, `tr σ⁻¹ = −(q − qi)` on the block, so the
   second-row ratio `tr σ / tr σ⁻¹` is `−1`: the Form B readout has no content on this block.

## What is NOT claimed

That the per-state value on the block is independent of the trace functional is the Wedderburn
fact that `e H₃(q) e` is a full 2×2 matrix algebra for generic `q`; it is used in the audit, not
reproved here. Nothing about which reading is right; the comparison with measurement is in the audit.
-/

namespace QOU.Nuclear.NPHookProjection

open Matrix

variable {R : Type*} [CommRing R]

/-- `σ₀` on the (2,1) block (PR #14113, `rep2`). -/
def a (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, -qi]
/-- `σ₁` on the (2,1) block. -/
def b (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-qi, 0; 1, q]
/-- `σ₁⁻¹` on the (2,1) block. -/
def bInv (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-q, 0; 1, qi]
/-- `σ₀⁻¹` on the (2,1) block. -/
def aInv (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![qi, 1; 0, -q]

theorem bInv_mul {q qi : R} (h : q * qi = 1) : bInv q qi * b q qi = 1 := by
  rw [bInv, b, mul_fin_two, one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linear_combination h

theorem mul_bInv {q qi : R} (h : q * qi = 1) : b q qi * bInv q qi = 1 := by
  rw [bInv, b, mul_fin_two, one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linear_combination h

theorem aInv_mul {q qi : R} (h : q * qi = 1) : aInv q qi * a q qi = 1 := by
  rw [aInv, a, mul_fin_two, one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> linear_combination h

/-- `V = σ₀σ₁⁻¹` on the block. -/
def V (q qi : R) : Matrix (Fin 2) (Fin 2) R := a q qi * bInv q qi

theorem V_eq (q qi : R) : V q qi = !![1 - q ^ 2, qi; -qi, -qi ^ 2] := by
  rw [V, a, bInv, mul_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp <;> ring

/-- The (2,1) character of `V³`. -/
theorem chi21_eq {q qi : R} (h : q * qi = 1) :
    trace (V q qi * V q qi * V q qi) = 2 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2) := by
  rw [V_eq, mul_fin_two, mul_fin_two, trace_fin_two]
  simp only [of_apply, cons_val', cons_val_zero, cons_val_one, empty_val', cons_val_fin_one]
  linear_combination
    (-4 * q ^ 4 + 7 * q ^ 3 * qi - 8 * q ^ 2 * qi ^ 2 + 3 * q ^ 2 + 7 * q * qi ^ 3 + q * qi
      - 4 * qi ^ 4 + 3 * qi ^ 2 + 1) * h

/-- The block value is the weight-space trace minus the `(3)` block's `1`. -/
theorem chi21_eq_trace_sub_one {q qi : R} (h : q * qi = 1) :
    trace (V q qi * V q qi * V q qi) = -NPSecondOrderBudget.P q * qi ^ 6 - 1 := by
  rw [chi21_eq h, NPSecondOrderBudget.trace_eq h]
  ring

/-- Hook per-state minus wired per-state, cleared: `3·χ − 2·t = −(q − qi)⁴[3]` (fourth order). -/
theorem hook_minus_wired {q qi : R} (h : q * qi = 1) :
    3 * trace (V q qi * V q qi * V q qi) - 2 * (-NPSecondOrderBudget.P q * qi ^ 6)
      = -((q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2)) := by
  rw [chi21_eq h, NPSecondOrderBudget.trace_eq h]
  ring

/-- Markov weight of the (2,1) block under convention D. -/
theorem markov_y21_D {q qi y3 y21 : R} (h : q * qi = 1) (hy1 : y3 + 2 * y21 = 1)
    (hy2 : (q * y3 + (q - qi) * y21) * (q ^ 2 + 1) = q ^ 3) :
    y21 * (q ^ 2 + 1) ^ 2 = q ^ 2 := by
  linear_combination (-q) * hy2 + (q ^ 2 * (q ^ 2 + 1)) * hy1 + (-(q ^ 2 + 1) * y21) * h

/-- Form B on the block: `tr σ = q − qi`. -/
theorem formB_trace (q qi : R) : trace (a q qi) = q - qi := by
  rw [a, trace_fin_two]; simp; ring

/-- Form B on the block: `tr σ⁻¹ = −(q − qi)`, so `tr σ / tr σ⁻¹ = −1`. -/
theorem formB_trace_inv (q qi : R) : trace (aInv q qi) = -(q - qi) := by
  rw [aInv, trace_fin_two]; simp; ring

/-- Non-vacuity: at `q = 2`, `qi = 1/2` over `ℚ` the block value is `2 − (3/2)⁴·(21/4) ≠ 2`. -/
example : trace (V (2 : ℚ) (1 / 2) * V 2 (1 / 2) * V 2 (1 / 2)) = 2 - (3 / 2) ^ 4 * (21 / 4) := by
  rw [chi21_eq (by norm_num)]; norm_num

end QOU.Nuclear.NPHookProjection
