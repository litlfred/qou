import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The γγ bond `V³` deviates from `1` at order `h⁴` on every H₃ block

Bean `qou-qqm4`. The ruled γγ bond is `V(s)³` with `V = σ_s σ_{s+1}⁻¹`
(owner card 1 of 2026-11-25). In the Iwahori–Hecke algebra `H₃(q)`, with
`σ² = h σ + 1` and `h = q − q⁻¹`, `V` acts as `1` on the trivial and sign
blocks (`q · q⁻¹ = (−q⁻¹)(−q) = 1`). This file computes the remaining block,
the irreducible two-dimensional one, over any field with `q ≠ 0` and `q² + 1 ≠ 0`:

* `S0`, `S1` (seminormal form) satisfy the quadratic and braid relations
  (`S0_quadratic`, `S1_quadratic`, `braid`), so the statement is about a genuine
  representation;
* `trace V = −1 − h²` and `det V = 1`;
* `trace (V³) = 2 − 3 h⁴ − h⁶` (`trace_V_cube`).

So every block character of `V³ − 1` is `O(h⁴)`. Consequence used in
`computations/probes/qqm4_gg_c2/`: on a word `Y` with `Y = 1 + O(h²)` the
trace difference `tr Y − tr (Y · V³)` has no `ε²` or `ε³` term (`q = 1 + ε`).
No numerical value of `q` enters.
-/

namespace QOU.MassTheory.GammaGammaBondTraceOrder

open Matrix

variable {R : Type*} [Field R]

/-- `h = q − q⁻¹`. -/
def hq (q : R) : R := q - q⁻¹

/-- First generator on the two-dimensional block. -/
def S0 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -q⁻¹]

/-- Second generator on the two-dimensional block (seminormal gauge). -/
def S1 (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-1 / (q * (q ^ 2 + 1)), (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2;
     1, q ^ 3 / (q ^ 2 + 1)]

/-- `σ⁻¹ = σ − h` on the block. -/
def S1inv (q : R) : Matrix (Fin 2) (Fin 2) R := S1 q - hq q • (1 : Matrix (Fin 2) (Fin 2) R)

/-- The γγ letter `V = σ₀ σ₁⁻¹`. -/
def V (q : R) : Matrix (Fin 2) (Fin 2) R := S0 q * S1inv q

variable {q : R}

theorem S0_quadratic (hq0 : q ≠ 0) :
    S0 q * S0 q = hq q • S0 q + 1 := by
  ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [S0, hq, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem S1_quadratic (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    S1 q * S1 q = hq q • S1 q + 1 := by
  ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [S1, hq, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem braid (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    S0 q * S1 q * S0 q = S1 q * S0 q * S1 q := by
  ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- `S1inv` is the inverse of `S1`: the defining identity of `σ⁻¹ = σ − h`. -/
theorem S1_mul_S1inv (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    S1 q * S1inv q = 1 := by
  rw [S1inv, Matrix.mul_sub, S1_quadratic hq0 hq2, Matrix.mul_smul, Matrix.mul_one]
  abel

theorem trace_V (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    (V q).trace = -1 - hq q ^ 2 := by
  rw [Matrix.trace_fin_two]
  simp only [V, Matrix.mul_apply, Fin.sum_univ_two]
  simp [S0, S1inv, S1, hq]
  field_simp
  ring

theorem det_V (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    (V q).det = 1 := by
  rw [Matrix.det_fin_two]
  simp only [V, Matrix.mul_apply, Fin.sum_univ_two]
  simp [S0, S1inv, S1, hq]
  field_simp
  ring

/-- Cayley–Hamilton for a `2 × 2` matrix of determinant one:
`trace (M³) = (trace M)³ − 3 trace M`. -/
theorem trace_cube_of_det_one (M : Matrix (Fin 2) (Fin 2) R) (hM : M.det = 1) :
    (M ^ 3).trace = M.trace ^ 3 - 3 * M.trace := by
  rw [Matrix.det_fin_two] at hM
  simp only [pow_succ, pow_zero, Matrix.one_mul, Matrix.trace, Matrix.diag,
    Fin.sum_univ_two, Matrix.mul_apply]
  linear_combination (-3 * (M 0 0 + M 1 1)) * hM

/-- **The γγ bond on the two-dimensional block:** `trace (V³) = 2 − 3h⁴ − h⁶`.
At `h = 0` this is `2 = trace 1`; the first deviation is `−3 h⁴`. -/
theorem trace_V_cube (hq0 : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    (V q ^ 3).trace = 2 - 3 * hq q ^ 4 - hq q ^ 6 := by
  rw [trace_cube_of_det_one _ (det_V hq0 hq2), trace_V hq0 hq2]
  ring

end QOU.MassTheory.GammaGammaBondTraceOrder
