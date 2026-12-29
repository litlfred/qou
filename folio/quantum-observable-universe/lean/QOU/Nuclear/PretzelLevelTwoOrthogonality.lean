import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# QOU.Nuclear.PretzelLevelTwoOrthogonality — the `(−2,3,7)` block orthogonality matrix is unimodular

## Where this sits (Route C, M3, bean `qou-x3iv` Part 19)

`QOU.Nuclear.PretzelLevelTwoBlockFactorization` splits the `(−2,3,7)` pretzel's
level-2 3D index into six holomorphic blocks `B^α(x;q)`. Inserting the
pole value `s^a` on the `q` side and `s̃^b` on the `q⁻¹` side gives descendant
blocks `B^α_a(x;q)`, `B^α_b(x;q⁻¹)`. The probe
`aomega_m3_pretzel_block_orthogonality_probe.py` finds that the bilinear

`O_{ab}(x) = Σ_α θ_α(x) c_α B^α_a(x;q) B^α_b(x;q⁻¹)`,
`θ = (x², x⁻², 1, 1, 1, 1)`, `c = (1, 1, ½, ½, ½, ½)`,

taken at equal arguments, is independent of `q` and depends only on `a + b`:
`O_{ab} = h(a+b)` (a Hankel matrix). Every entry is a polynomial with integer
coefficients in the fundamental character `χ = x + x⁻¹`:

| `k`    | −6 | −5 | −4 | −3 | −2 | −1, 0, 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|---|---|---|---|
| `h(k)` | `χ⁴−2χ²+2` | `χ³−χ` | `χ²` | `χ` | `1` | `0` | `1` | `χ` | `χ²+1` |

This is the level-2 analogue of Garoufalidis–Gu–Mariño's orthogonality
`W(x;q) W(x;q⁻¹)ᵀ ∈ GL(r, ℤ[x^±])` (GGM 2012.00062, eq (Wortho)), and the
`q`-series lift to `x ≠ 1` of Garoufalidis–Zagier's quadratic relation
(GZ 2111.06645 §3.3 and eq (Orthogonality2)).

This file proves the **algebraic** half: the 6×6 window `a, b ∈ {−3,…,2}` has
determinant `−1` for every value of `χ` in any commutative ring, so the
orthogonality matrix lies in `GL(6, ℤ[χ])`. The `q`-independence and the
values `h(k)` are numerical (the probe certifies them at two values of `q` to
`10⁻³⁹`); they are not formalised here. The analytic statements, if
formalised, belong in `QOU/Transcendental/`.

-- Ref: [garoufalidis-gu-marino2023peacock] library/arxiv-2012.00062v3 eq (Wortho), Thm 1.3(c)
-- Ref: [garoufalidis-zagier-2024] library/arxiv-2111.06645v3 §3.3, §5.1 eq (Orthogonality2)
-/

namespace QOU.Nuclear.PretzelLevelTwoOrthogonality

variable {R : Type*} [CommRing R]

/-- The Hankel symbol `h(k)` of the orthogonality matrix, as a polynomial in the
fundamental character `χ`. Only `k ∈ {−6,…,4}` is used. -/
def hankelSymbol (χ : R) : ℤ → R
  | -6 => χ ^ 4 - 2 * χ ^ 2 + 2
  | -5 => χ ^ 3 - χ
  | -4 => χ ^ 2
  | -3 => χ
  | -2 => 1
  | 2 => 1
  | 3 => χ
  | 4 => χ ^ 2 + 1
  | _ => 0

/-- The 6×6 orthogonality window, rows `a = i − 3`, columns `b = j − 3`, entry `h(a+b)`. -/
def orthogonalityWindow (χ : R) : Matrix (Fin 6) (Fin 6) R :=
  !![χ ^ 4 - 2 * χ ^ 2 + 2, χ ^ 3 - χ, χ ^ 2, χ, 1, 0;
     χ ^ 3 - χ, χ ^ 2, χ, 1, 0, 0;
     χ ^ 2, χ, 1, 0, 0, 0;
     χ, 1, 0, 0, 0, 1;
     1, 0, 0, 0, 1, χ;
     0, 0, 0, 1, χ, χ ^ 2 + 1]

/-- **The window is the Hankel matrix of `h`.** Entry `(i, j)` is `h(i + j − 6)`. -/
theorem orthogonalityWindow_hankel (χ : R) (i j : Fin 6) :
    orthogonalityWindow χ i j = hankelSymbol χ ((i : ℤ) + (j : ℤ) - 6) := by
  fin_cases i <;> fin_cases j <;> rfl

set_option maxRecDepth 200000 in
set_option maxHeartbeats 4000000 in
/-- **The orthogonality matrix is unimodular.** Its determinant is `−1`
identically in `χ`, so it lies in `GL(6, ℤ[χ])`, matching GGM's
`W(x;q) W(x;q⁻¹)ᵀ ∈ GL(r, ℤ[x^±])` at rank `r = 6`. -/
theorem orthogonalityWindow_det (χ : R) : (orthogonalityWindow χ).det = -1 := by
  simp only [orthogonalityWindow, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix_apply, Matrix.submatrix_submatrix, Matrix.det_unique, Fin.default_eq_zero,
    Function.comp_apply, Fin.zero_succAbove, Fin.succ_succAbove_zero, Fin.succ_succAbove_succ,
    Finset.univ_unique, Finset.sum_singleton, Matrix.of_apply, Matrix.cons_val_zero,
    Matrix.cons_val_succ, Fin.val_zero, Fin.val_succ]
  norm_num
  ring

/-- **Antidiagonal zeros.** `h(−1) = h(0) = h(1) = 0`: the three middle antidiagonals
vanish, so the window is anti-triangular up to the unit antidiagonal `h(±2) = 1`
and its determinant is forced by the antidiagonal alone. -/
theorem hankelSymbol_middle (χ : R) :
    hankelSymbol χ (-1) = 0 ∧ hankelSymbol χ 0 = 0 ∧ hankelSymbol χ 1 = 0 := by
  simp [hankelSymbol]

/-- **Only the fundamental character appears.** `h(±3) = χ` is odd in `χ`, so the
matrix does not lie in `ℤ[s]` for the adjoint character `s = χ² − 1`: the same
verdict as the block-level `H_Ad` test of Part 18. -/
theorem hankelSymbol_three (χ : R) : hankelSymbol χ 3 = χ ∧ hankelSymbol χ (-3) = χ := by
  simp [hankelSymbol]

end QOU.Nuclear.PretzelLevelTwoOrthogonality
