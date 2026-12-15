import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-!
# The Hecke character table on cycle-type words is invertible at `n = 4, 5`

The Jones–Markov system of `conj:alpha-k-derivation-procedure` is
`Σ_λ χ_λ(w_μ) y_λ = z^{n − len μ}`, where `w_μ` is the cycle-type word
(`σ₁ ⋯ σ_{μ₁−1}`, then the same on the next block of strands, …) and `χ_λ` is the
character of the Hecke algebra `H_n(q)` with `(T − q)(T + q⁻¹) = 0`.
Multiplying row `μ` by `q^{ℓ(w_μ)}` (`ℓ(w_μ) = n − len μ`) turns every entry into a
polynomial in `Q = q²` with integer coefficients. These are the matrices `charTableH4`
and `charTableH5` below; their entries were computed from Hoefsmit's seminormal form in
exact arithmetic over `ℚ(q)` (both braid relations and the quadratic relation checked;
script in the project file `braid-pullback-2026-12-15/sibling-c/hecke.py`).
At `Q = 1` they are the character tables of `S₄` and `S₅`.

Results, over any commutative ring:

* `det_charTableH4` (by a triangular factorisation `B · C = L`, `C` integer unitriangular): `det = (1 + Q)³ (1 + Q + Q²) (1 + Q + Q² + Q³)`;
* `det_charTableH5`: `det = −(1 + Q)⁴ (1 + Q + Q²)² (1 + Q + Q² + Q³) (1 + Q + ⋯ + Q⁴)`;
* `jones_markov_unique_h4`, `jones_markov_unique_h5`: when that determinant is a unit
  (over a field: `[k]_Q ≠ 0` for `2 ≤ k ≤ n`, i.e. `H_n(q)` semisimple), the Jones–Markov
  system has exactly one solution for every right-hand side.

In both cases (and at `n = 3`, `QOU.BraidKnot.det_heckeCharMatrixH3`) the determinant is
`±∏_{μ ⊢ n} ∏_i (1 + Q + ⋯ + Q^{μ_i − 1})`, the `Q`-analogue of the product of all parts of
all partitions of `n`, which is `|det|` of the character table of `S_n`. Ring-first: no
fraction, no inverse of `q`.

No measured value enters.
-/

namespace QOU.BraidsAndKnots.HeckeCharacterTableDet

open Matrix

variable {R : Type*} [CommRing R]

/-- Rows `μ = (1⁴), (2,1,1), (2,2), (3,1), (4)`; columns `λ = (4), (3,1), (2,2), (2,1,1), (1⁴)`;
entry `q^{ℓ(w_μ)} χ_λ(w_μ)` written in `Q = q²`. -/
def charTableH4 (Q : R) : Matrix (Fin 5) (Fin 5) R :=
  !![1, 3, 2, 3, 1;
     Q, 2 * Q - 1, Q - 1, Q - 2, -1;
     Q ^ 2, Q ^ 2 - 2 * Q, Q ^ 2 + 1, 1 - 2 * Q, 1;
     Q ^ 2, Q ^ 2 - Q, -Q, 1 - Q, 1;
     Q ^ 3, -Q ^ 2, 0, Q, -1]

/-- Rows `μ = (1⁵), (2,1³), (2,2,1), (3,1,1), (3,2), (4,1), (5)`; columns
`λ = (5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1³), (1⁵)`. -/
def charTableH5 (Q : R) : Matrix (Fin 7) (Fin 7) R :=
  !![1, 4, 5, 6, 5, 4, 1;
     Q, 3 * Q - 1, 3 * Q - 2, 3 * Q - 3, 2 * Q - 3, Q - 3, -1;
     Q ^ 2, 2 * Q ^ 2 - 2 * Q, 2 * Q ^ 2 - 2 * Q + 1, Q ^ 2 - 4 * Q + 1, Q ^ 2 - 2 * Q + 2,
       2 - 2 * Q, 1;
     Q ^ 2, 2 * Q ^ 2 - Q, Q ^ 2 - 2 * Q, Q ^ 2 - 2 * Q + 1, 1 - 2 * Q, 2 - Q, 1;
     Q ^ 3, Q ^ 3 - 2 * Q ^ 2, Q ^ 3 - Q ^ 2 + Q, -2 * Q ^ 2 + 2 * Q, -Q ^ 2 + Q - 1,
       2 * Q - 1, -1;
     Q ^ 3, Q ^ 3 - Q ^ 2, -Q ^ 2, -Q ^ 2 + Q, Q, Q - 1, -1;
     Q ^ 4, -Q ^ 3, 0, Q ^ 2, 0, -Q, 1]

/-- Column operations for `n = 4`: upper unitriangular with integer entries. -/
def colOpsH4 : Matrix (Fin 5) (Fin 5) R :=
  !![1, -3, 1, 2, -1;
     0, 1, -1, -1, 1;
     0, 0, 1, -1, 0;
     0, 0, 0, 1, -1;
     0, 0, 0, 0, 1]

/-- `charTableH4 Q * colOpsH4` is lower triangular, with diagonal
`1, −(1 + Q), (1 + Q)², 1 + Q + Q², −(1 + Q)(1 + Q²)`. -/
def lowerH4 (Q : R) : Matrix (Fin 5) (Fin 5) R :=
  !![1, 0, 0, 0, 0;
     Q, -Q - 1, 0, 0, 0;
     Q^2, -2*Q^2 - 2*Q, Q^2 + 2*Q + 1, 0, 0;
     Q^2, -2*Q^2 - Q, 0, Q^2 + Q + 1, 0;
     Q^3, -3*Q^3 - Q^2, Q^3 + Q^2, 2*Q^3 + Q^2 + Q, -Q^3 - Q^2 - Q - 1]

/-- Column operations for `n = 5`. -/
def colOpsH5 : Matrix (Fin 7) (Fin 7) R :=
  !![1, -4, 3, 3, -2, -2, 1;
     0, 1, -2, -1, 2, 1, -1;
     0, 0, 1, -1, -1, 1, 0;
     0, 0, 0, 1, -1, -1, 1;
     0, 0, 0, 0, 1, -1, 0;
     0, 0, 0, 0, 0, 1, -1;
     0, 0, 0, 0, 0, 0, 1]

/-- `charTableH5 Q * colOpsH5`, lower triangular. -/
def lowerH5 (Q : R) : Matrix (Fin 7) (Fin 7) R :=
  !![1, 0, 0, 0, 0, 0, 0;
     Q, -Q - 1, 0, 0, 0, 0, 0;
     Q^2, -2*Q^2 - 2*Q, Q^2 + 2*Q + 1, 0, 0, 0, 0;
     Q^2, -2*Q^2 - Q, 0, Q^2 + Q + 1, 0, 0, 0;
     Q^3, -3*Q^3 - 2*Q^2, 2*Q^3 + 3*Q^2 + Q, Q^3 + Q^2 + Q, -Q^3 - 2*Q^2 - 2*Q - 1, 0, 0;
     Q^3, -3*Q^3 - Q^2, Q^3 + Q^2, 2*Q^3 + Q^2 + Q, 0, -Q^3 - Q^2 - Q - 1, 0;
     Q^4, -4*Q^4 - Q^3, 3*Q^4 + 2*Q^3, 3*Q^4 + Q^3 + Q^2, -2*Q^4 - 2*Q^3 - Q^2,
       -2*Q^4 - Q^3 - Q^2 - Q, Q^4 + Q^3 + Q^2 + Q + 1]

theorem charTableH4_mul (Q : R) : charTableH4 Q * colOpsH4 = lowerH4 Q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [charTableH4, colOpsH4, lowerH4, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

set_option maxHeartbeats 2000000 in
theorem charTableH5_mul (Q : R) : charTableH5 Q * colOpsH5 = lowerH5 Q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [charTableH5, colOpsH5, lowerH5, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

theorem det_colOpsH4 : (colOpsH4 : Matrix (Fin 5) (Fin 5) R).det = 1 := by
  rw [Matrix.det_of_upperTriangular]
  · simp [colOpsH4, Fin.prod_univ_succ]
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [colOpsH4]

theorem det_colOpsH5 : (colOpsH5 : Matrix (Fin 7) (Fin 7) R).det = 1 := by
  rw [Matrix.det_of_upperTriangular]
  · simp [colOpsH5, Fin.prod_univ_succ]
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [colOpsH5]

theorem det_lowerH4 (Q : R) :
    (lowerH4 Q).det = (1 + Q) ^ 3 * (1 + Q + Q ^ 2) * (1 + Q + Q ^ 2 + Q ^ 3) := by
  rw [Matrix.det_of_lowerTriangular]
  · simp [lowerH4, Fin.prod_univ_succ]; ring
  · intro i j hij
    rw [OrderDual.toDual_lt_toDual] at hij
    fin_cases i <;> fin_cases j <;> simp_all [lowerH4] <;> exact absurd hij (by decide)

theorem det_lowerH5 (Q : R) :
    (lowerH5 Q).det = -((1 + Q) ^ 4 * (1 + Q + Q ^ 2) ^ 2 * (1 + Q + Q ^ 2 + Q ^ 3) *
      (1 + Q + Q ^ 2 + Q ^ 3 + Q ^ 4)) := by
  rw [Matrix.det_of_lowerTriangular]
  · simp [lowerH5, Fin.prod_univ_succ]; ring
  · intro i j hij
    rw [OrderDual.toDual_lt_toDual] at hij
    fin_cases i <;> fin_cases j <;> simp_all [lowerH5] <;> exact absurd hij (by decide)

set_option maxRecDepth 20000 in
theorem det_charTableH4 (Q : R) :
    (charTableH4 Q).det = (1 + Q) ^ 3 * (1 + Q + Q ^ 2) * (1 + Q + Q ^ 2 + Q ^ 3) := by
  rw [← det_lowerH4, ← charTableH4_mul, Matrix.det_mul, det_colOpsH4, mul_one]

set_option maxRecDepth 20000 in
theorem det_charTableH5 (Q : R) :
    (charTableH5 Q).det = -((1 + Q) ^ 4 * (1 + Q + Q ^ 2) ^ 2 * (1 + Q + Q ^ 2 + Q ^ 3) *
      (1 + Q + Q ^ 2 + Q ^ 3 + Q ^ 4)) := by
  rw [← det_lowerH5, ← charTableH5_mul, Matrix.det_mul, det_colOpsH5, mul_one]

private theorem unique_of_isUnit_det {p : ℕ} (A : Matrix (Fin p) (Fin p) R) (h : IsUnit A.det)
    (b : Fin p → R) : ∃! y : Fin p → R, A *ᵥ y = b := by
  haveI := A.invertibleOfIsUnitDet h
  refine ⟨A⁻¹ *ᵥ b, ?_, ?_⟩
  · show A *ᵥ (A⁻¹ *ᵥ b) = b
    rw [Matrix.mulVec_mulVec, Matrix.mul_inv_of_invertible, Matrix.one_mulVec]
  · intro y hy
    have h1 : A⁻¹ *ᵥ (A *ᵥ y) = A⁻¹ *ᵥ b := by rw [hy]
    rwa [Matrix.mulVec_mulVec, Matrix.inv_mul_of_invertible, Matrix.one_mulVec] at h1

/-- **`n = 4`.** If `[2]_Q [3]_Q [4]_Q` (unnormalised) is a unit, the scaled Jones–Markov
system has exactly one solution. -/
theorem jones_markov_unique_h4 (Q : R)
    (h : IsUnit ((1 + Q) ^ 3 * (1 + Q + Q ^ 2) * (1 + Q + Q ^ 2 + Q ^ 3))) (b : Fin 5 → R) :
    ∃! y : Fin 5 → R, charTableH4 Q *ᵥ y = b :=
  unique_of_isUnit_det _ (by rw [det_charTableH4]; exact h) b

/-- **`n = 5`.** -/
theorem jones_markov_unique_h5 (Q : R)
    (h : IsUnit ((1 + Q) ^ 4 * (1 + Q + Q ^ 2) ^ 2 * (1 + Q + Q ^ 2 + Q ^ 3) *
      (1 + Q + Q ^ 2 + Q ^ 3 + Q ^ 4))) (b : Fin 7 → R) :
    ∃! y : Fin 7 → R, charTableH5 Q *ᵥ y = b :=
  unique_of_isUnit_det _ (by rw [det_charTableH5]; exact h.neg) b

/-- At `Q = 1` the determinants are `96` and `−2880`, the products of all parts of all
partitions of `4` and of `5`. -/
theorem det_at_one : (charTableH4 (1 : ℤ)).det = 96 ∧ (charTableH5 (1 : ℤ)).det = -2880 := by
  rw [det_charTableH4, det_charTableH5]; norm_num

end QOU.BraidsAndKnots.HeckeCharacterTableDet
