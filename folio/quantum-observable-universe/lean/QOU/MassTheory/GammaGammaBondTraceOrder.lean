import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The γγ bond `V³` deviates from `1` at order `h⁴` on every H₃ block

Bean `qou-qqm4`. The ruled γγ bond is `V(s)³` with `V = σ_s σ_{s+1}⁻¹`
(owner card 1 of 2026-11-25). In the Iwahori–Hecke algebra `H₃(q)`, with
`σ² = h σ + 1` and `h = q − q⁻¹`, `V` acts as `1` on the trivial and sign
blocks (`q · q⁻¹ = (−q⁻¹)(−q) = 1`). This file computes the remaining block,
the irreducible two-dimensional one, over any commutative ring with `q` and `q² + 1` units
(over a field: `q ≠ 0`, `q² + 1 ≠ 0`; §7c, bean qou-8318):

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

variable {R : Type*} [CommRing R]

/-- `h = q − q⁻¹`, for an invertible parameter `q : Rˣ`. -/
def hq (q : Rˣ) : R := q - ↑q⁻¹

/-- First generator on the two-dimensional block. -/
def S0 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![(q : R), 0; 0, -↑q⁻¹]

/-- Second generator on the two-dimensional block (seminormal gauge); `(q² + 1)⁻¹` is
`Ring.inverse`, a genuine inverse when `q² + 1` is a unit. -/
noncomputable def S1 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![-(↑q⁻¹ * Ring.inverse ((q : R) ^ 2 + 1)),
      ((q : R) ^ 4 + (q : R) ^ 2 + 1) * Ring.inverse ((q : R) ^ 2 + 1) ^ 2;
     1, (q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)]

/-- `σ⁻¹ = σ − h` on the block. -/
noncomputable def S1inv (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  S1 q - hq q • (1 : Matrix (Fin 2) (Fin 2) R)

/-- The γγ letter `V = σ₀ σ₁⁻¹`. -/
noncomputable def V (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := S0 q * S1inv q

variable {q : Rˣ}

theorem S0_quadratic : S0 q * S0 q = hq q • S0 q + 1 := by
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [S0, hq, Matrix.mul_apply, Fin.sum_univ_two] <;> linear_combination hqi

theorem S1_quadratic (hq2 : IsUnit ((q : R) ^ 2 + 1)) :
    S1 q * S1 q = hq q • S1 q + 1 := by
  have e := Ring.mul_inverse_cancel _ hq2
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [S1, hq, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination ((q : R)^8*Ring.inverse ((q : R) ^ 2 + 1)^3*(↑q⁻¹ : R)^2
      + 2*(q : R)^6*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R)^2 - (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^3
      + (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)^2
      + 2*(q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R)^2 - 2*(q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^3
      + 2*(q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R)^2 - 2*(q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^3
      + 2*(q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1) - (q : R)*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R) - Ring.inverse ((q : R) ^ 2 + 1)^3 - Ring.inverse ((q : R) ^ 2 + 1)^2
      + Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^2 + Ring.inverse ((q : R) ^ 2 + 1) + 1) * e
      + (-Ring.inverse ((q : R) ^ 2 + 1)^2*((q : R)^2 + 1)^2*((q : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) + (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2 + (q : R)*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) + (q : R)*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R) - (q : R)*(↑q⁻¹ : R)
      + Ring.inverse ((q : R) ^ 2 + 1)^2 - 1)) * hqi
  · linear_combination (Ring.inverse ((q : R) ^ 2 + 1)^2*((q : R)^2 - (q : R) + 1)*((q : R)^2
      + (q : R) + 1)*((q : R)^8*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - (q : R)^7*Ring.inverse ((q : R) ^ 2 + 1)^3
      + 2*(q : R)^6*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - 2*(q : R)^5*Ring.inverse ((q : R) ^ 2 + 1)^3
      + (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^3
      + (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2 - (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)
      + (q : R)*Ring.inverse ((q : R) ^ 2 + 1)^2 + (q : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R) - (↑q⁻¹ : R))) * e + (-(q : R)*Ring.inverse ((q : R) ^ 2 + 1)^5*((q : R)^2
      + 1)^3*((q : R)^2*Ring.inverse ((q : R) ^ 2 + 1) - 1)*((q : R)^2 - (q : R) + 1)*((q : R)^2
      + (q : R) + 1)) * hqi
  · linear_combination ((q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R) - (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1) + (q : R) - (↑q⁻¹ : R)) * e
      + (-(q : R)*Ring.inverse ((q : R) ^ 2 + 1)*((q : R)^2
      + 1)*((q : R)^2*Ring.inverse ((q : R) ^ 2 + 1) - 1)) * hqi
  · linear_combination ((q : R)^9*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - (q : R)^8*Ring.inverse ((q : R) ^ 2 + 1)^3
      + 2*(q : R)^7*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - 2*(q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^3
      + 2*(q : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - 2*(q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^3
      + (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1) + 2*(q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) + (q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R) - 2*(q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^3 - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2 + (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) + (q : R)*Ring.inverse ((q : R) ^ 2 + 1)^3*(↑q⁻¹ : R)
      + (q : R)*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R) - Ring.inverse ((q : R) ^ 2
      + 1)^3 - Ring.inverse ((q : R) ^ 2 + 1)^2 + Ring.inverse ((q : R) ^ 2 + 1) + 1) * e
      + (-Ring.inverse ((q : R) ^ 2 + 1)^2*((q : R)^2 + 1)^2*((q : R)^6*Ring.inverse ((q : R) ^ 2
      + 1)^2 + (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^2 - (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1) + (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2 + Ring.inverse ((q : R) ^ 2
      + 1)^2 - 1)) * hqi

theorem braid (hq2 : IsUnit ((q : R) ^ 2 + 1)) :
    S0 q * S1 q * S0 q = S1 q * S0 q * S1 q := by
  have e := Ring.mul_inverse_cancel _ hq2
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (Ring.inverse ((q : R) ^ 2 + 1)*((q : R)^7*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + 2*(q : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - 2*(q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)
      + 2*(q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)^2
      + (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1) - 2*(q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)
      + (q : R)*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)^2 + (q : R)*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R)^2 + (q : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R) - Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R) - Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R))) * e + (-Ring.inverse ((q : R) ^ 2 + 1)^3*((q : R)^2
      + 1)^2*((q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)
      + (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R) - (q : R)^2*(↑q⁻¹ : R) - (q : R)
      + Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R))) * hqi
  · linear_combination ((q : R)*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)*((q : R)^2 - (q : R)
      + 1)*((q : R)^2 + (q : R) + 1)) * e
  · linear_combination ((q : R)*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R) - Ring.inverse ((q : R) ^ 2 + 1) + 1) * e + (-Ring.inverse ((q : R) ^ 2
      + 1)*((q : R)^2 + 1)*(Ring.inverse ((q : R) ^ 2 + 1) - 1)) * hqi
  · linear_combination (-(q : R)*Ring.inverse ((q : R) ^ 2
      + 1)*((q : R)^7*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + (q : R)^6*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^5*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + (q : R)^5*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)
      + 2*(q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - 2*(q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R)^2 - (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - 2*(q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R)^2 - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^2*(↑q⁻¹ : R)^2 - Ring.inverse ((q : R) ^ 2 + 1)^2 - Ring.inverse ((q : R) ^ 2
      + 1))) * e + ((q : R)*Ring.inverse ((q : R) ^ 2 + 1)^4*((q : R)^2 + 1)^2*((q : R)^4
      + (q : R)^3*(↑q⁻¹ : R) + (q : R)^2 + (q : R)*(↑q⁻¹ : R) + 1)) * hqi

/-- `S1inv` is the inverse of `S1`: the defining identity of `σ⁻¹ = σ − h`. -/
theorem S1_mul_S1inv (hq2 : IsUnit ((q : R) ^ 2 + 1)) :
    S1 q * S1inv q = 1 := by
  rw [S1inv, Matrix.mul_sub, S1_quadratic hq2, Matrix.mul_smul, Matrix.mul_one]
  abel

theorem trace_V (hq2 : IsUnit ((q : R) ^ 2 + 1)) :
    (V q).trace = -1 - hq q ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hq2
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  rw [Matrix.trace_fin_two]
  simp only [V, Matrix.mul_apply, Fin.sum_univ_two]
  simp [S0, S1inv, S1, hq]
  · linear_combination (-1) * e + (-Ring.inverse ((q : R) ^ 2 + 1)*((q : R)^2 + 1)) * hqi

theorem det_V (hq2 : IsUnit ((q : R) ^ 2 + 1)) :
    (V q).det = 1 := by
  have e := Ring.mul_inverse_cancel _ hq2
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  rw [Matrix.det_fin_two]
  simp only [V, Matrix.mul_apply, Fin.sum_univ_two]
  simp [S0, S1inv, S1, hq]
  · linear_combination ((q : R)^9*Ring.inverse ((q : R) ^ 2 + 1)^3*(↑q⁻¹ : R)^3
      + (q : R)^9*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)^3
      + 3*(q : R)^7*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R)^3 - (q : R)^7*Ring.inverse ((q : R) ^ 2 + 1)^3*(↑q⁻¹ : R)
      + (q : R)^7*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^3 - (q : R)^7*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^3*(↑q⁻¹ : R)^2
      + (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)^2
      + 3*(q : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R)^3 - 2*(q : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - 2*(q : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^3*(↑q⁻¹ : R)^2
      + (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^2
      + (q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R)^3 - 2*(q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^3
      + (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R) + (q : R)^3*(↑q⁻¹ : R)
      + (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^2
      + (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - 2*(q : R)^2*(↑q⁻¹ : R)^2 - (q : R)*Ring.inverse ((q : R) ^ 2
      + 1)^3*(↑q⁻¹ : R) - (q : R)*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + (q : R)*(↑q⁻¹ : R)^3 + Ring.inverse ((q : R) ^ 2 + 1) + 1) * e
      + (-Ring.inverse ((q : R) ^ 2 + 1)^2*((q : R)^2 + 1)^2*((q : R)^6*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 + (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^2
      + (q : R)^5*Ring.inverse ((q : R) ^ 2 + 1)^2*(↑q⁻¹ : R)
      + (q : R)^5*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)
      + 2*(q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R)^2 - (q : R)^4*(↑q⁻¹ : R)^2 + (q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)^3*(↑q⁻¹ : R) + (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R)^2 - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^2
      + (q : R)^2*(↑q⁻¹ : R)^2 + (q : R)*Ring.inverse ((q : R) ^ 2
      + 1)^2*(↑q⁻¹ : R) - (q : R)*(↑q⁻¹ : R) - 1)) * hqi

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
theorem trace_V_cube (hq2 : IsUnit ((q : R) ^ 2 + 1)) :
    (V q ^ 3).trace = 2 - 3 * hq q ^ 4 - hq q ^ 6 := by
  rw [trace_cube_of_det_one _ (det_V hq2), trace_V hq2]
  ring

end QOU.MassTheory.GammaGammaBondTraceOrder
