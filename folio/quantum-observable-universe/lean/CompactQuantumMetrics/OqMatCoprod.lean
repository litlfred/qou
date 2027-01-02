import CompactQuantumMetrics.OqMatDefs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# `O_q(M_n)`: coproduct matrix `Δ(x_ij) = Σ_k x_ik ⊗ x_kj` (bean `qou-7l5v`)

Reordering lemmas (sorting products of generators lexicographically by `(i,j)`), used to
check the FRT relations of the coproduct matrix in `O_q(M_n) ⊗ O_q(M_n)`.
-/

namespace QOU.AlgebraicSubstrate.OqMat

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

/-- Coproduct matrix entries in the tensor square. -/
noncomputable def cop (R : Type*) [CommRing R] (q : Rˣ) (n : ℕ) (i j : Fin n) :
    TensorProduct R (OqMat R q n) (OqMat R q n) :=
  ∑ k, x R q n i k ⊗ₜ[R] x R q n k j

/-- Same row, reversed order: `x_il x_ij = q⁻¹ x_ij x_il` for `j < l`. -/
theorem x_row_rev {i j l : Fin n} (h : j < l) :
    x R q n i l * x R q n i j = ((q⁻¹ : Rˣ) : R) • (x R q n i j * x R q n i l) := by
  rw [x_row h, smul_smul]; simp

theorem x_col_rev {i k j : Fin n} (h : i < k) :
    x R q n k j * x R q n i j = ((q⁻¹ : Rˣ) : R) • (x R q n i j * x R q n k j) := by
  rw [x_col h, smul_smul]; simp

theorem x_anti_rev {i k j l : Fin n} (hik : i < k) (h : l < j) :
    x R q n k l * x R q n i j = x R q n i j * x R q n k l := (x_anti hik h).symm

theorem x_diag_rev {i k j l : Fin n} (hik : i < k) (h : j < l) :
    x R q n k l * x R q n i j =
      x R q n i j * x R q n k l - ((q : R) - ((q⁻¹ : Rˣ) : R)) • (x R q n i l * x R q n k j) := by
  rw [x_diag hik h]; abel

section CopFRT3
variable {R : Type*} [CommRing R] {q : Rˣ}

open TensorProduct in
/-- Closing tactic for the coproduct FRT relations at `n = 3`. -/
macro "cop_tac" : tactic => `(tactic| (
  try simp only [Fin.isValue]
  simp only [cop, Fin.sum_univ_three, add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul]
  simp (disch := decide) only [x_row_rev, x_col_rev, x_anti_rev, x_diag_rev]
  simp only [← TensorProduct.smul_tmul', TensorProduct.tmul_smul, TensorProduct.tmul_sub,
    TensorProduct.sub_tmul, smul_sub, smul_smul, smul_add]
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  -- Lean v4.35 port: `match_scalars` no longer lifts ℕ to ℤ on this tensor product, so push
  -- negations into the `R`-scalars first.
  try simp only [sub_eq_add_neg, ← neg_smul]
  first
    | (match_scalars <;> first | ring1 | linear_combination (-1 : R) * hq |
        linear_combination ((q : R) - ((q⁻¹ : Rˣ) : R)) * hq | grind)
    | abel))

set_option maxHeartbeats 0

theorem cop_row_001 : cop R q 3 0 0 * cop R q 3 0 1 = (q : R) • (cop R q 3 0 1 * cop R q 3 0 0) := by
  cop_tac

theorem cop_row_002 : cop R q 3 0 0 * cop R q 3 0 2 = (q : R) • (cop R q 3 0 2 * cop R q 3 0 0) := by
  cop_tac

theorem cop_row_012 : cop R q 3 0 1 * cop R q 3 0 2 = (q : R) • (cop R q 3 0 2 * cop R q 3 0 1) := by
  cop_tac

theorem cop_row_101 : cop R q 3 1 0 * cop R q 3 1 1 = (q : R) • (cop R q 3 1 1 * cop R q 3 1 0) := by
  cop_tac

theorem cop_row_102 : cop R q 3 1 0 * cop R q 3 1 2 = (q : R) • (cop R q 3 1 2 * cop R q 3 1 0) := by
  cop_tac

theorem cop_row_112 : cop R q 3 1 1 * cop R q 3 1 2 = (q : R) • (cop R q 3 1 2 * cop R q 3 1 1) := by
  cop_tac

theorem cop_row_201 : cop R q 3 2 0 * cop R q 3 2 1 = (q : R) • (cop R q 3 2 1 * cop R q 3 2 0) := by
  cop_tac

theorem cop_row_202 : cop R q 3 2 0 * cop R q 3 2 2 = (q : R) • (cop R q 3 2 2 * cop R q 3 2 0) := by
  cop_tac

theorem cop_row_212 : cop R q 3 2 1 * cop R q 3 2 2 = (q : R) • (cop R q 3 2 2 * cop R q 3 2 1) := by
  cop_tac

theorem cop_col_010 : cop R q 3 0 0 * cop R q 3 1 0 = (q : R) • (cop R q 3 1 0 * cop R q 3 0 0) := by
  cop_tac

theorem cop_col_011 : cop R q 3 0 1 * cop R q 3 1 1 = (q : R) • (cop R q 3 1 1 * cop R q 3 0 1) := by
  cop_tac

theorem cop_col_012 : cop R q 3 0 2 * cop R q 3 1 2 = (q : R) • (cop R q 3 1 2 * cop R q 3 0 2) := by
  cop_tac

theorem cop_col_020 : cop R q 3 0 0 * cop R q 3 2 0 = (q : R) • (cop R q 3 2 0 * cop R q 3 0 0) := by
  cop_tac

theorem cop_col_021 : cop R q 3 0 1 * cop R q 3 2 1 = (q : R) • (cop R q 3 2 1 * cop R q 3 0 1) := by
  cop_tac

theorem cop_col_022 : cop R q 3 0 2 * cop R q 3 2 2 = (q : R) • (cop R q 3 2 2 * cop R q 3 0 2) := by
  cop_tac

theorem cop_col_120 : cop R q 3 1 0 * cop R q 3 2 0 = (q : R) • (cop R q 3 2 0 * cop R q 3 1 0) := by
  cop_tac

theorem cop_col_121 : cop R q 3 1 1 * cop R q 3 2 1 = (q : R) • (cop R q 3 2 1 * cop R q 3 1 1) := by
  cop_tac

theorem cop_col_122 : cop R q 3 1 2 * cop R q 3 2 2 = (q : R) • (cop R q 3 2 2 * cop R q 3 1 2) := by
  cop_tac

theorem cop_anti_0110 : cop R q 3 0 1 * cop R q 3 1 0 = cop R q 3 1 0 * cop R q 3 0 1 := by
  cop_tac

theorem cop_anti_0120 : cop R q 3 0 2 * cop R q 3 1 0 = cop R q 3 1 0 * cop R q 3 0 2 := by
  cop_tac

theorem cop_anti_0121 : cop R q 3 0 2 * cop R q 3 1 1 = cop R q 3 1 1 * cop R q 3 0 2 := by
  cop_tac

theorem cop_anti_0210 : cop R q 3 0 1 * cop R q 3 2 0 = cop R q 3 2 0 * cop R q 3 0 1 := by
  cop_tac

theorem cop_anti_0220 : cop R q 3 0 2 * cop R q 3 2 0 = cop R q 3 2 0 * cop R q 3 0 2 := by
  cop_tac

theorem cop_anti_0221 : cop R q 3 0 2 * cop R q 3 2 1 = cop R q 3 2 1 * cop R q 3 0 2 := by
  cop_tac

theorem cop_anti_1210 : cop R q 3 1 1 * cop R q 3 2 0 = cop R q 3 2 0 * cop R q 3 1 1 := by
  cop_tac

theorem cop_anti_1220 : cop R q 3 1 2 * cop R q 3 2 0 = cop R q 3 2 0 * cop R q 3 1 2 := by
  cop_tac

theorem cop_anti_1221 : cop R q 3 1 2 * cop R q 3 2 1 = cop R q 3 2 1 * cop R q 3 1 2 := by
  cop_tac

theorem cop_diag_0101 : cop R q 3 0 0 * cop R q 3 1 1 = cop R q 3 1 1 * cop R q 3 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 0 1 * cop R q 3 1 0) := by
  cop_tac

theorem cop_diag_0102 : cop R q 3 0 0 * cop R q 3 1 2 = cop R q 3 1 2 * cop R q 3 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 0 2 * cop R q 3 1 0) := by
  cop_tac

theorem cop_diag_0112 : cop R q 3 0 1 * cop R q 3 1 2 = cop R q 3 1 2 * cop R q 3 0 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 0 2 * cop R q 3 1 1) := by
  cop_tac

theorem cop_diag_0201 : cop R q 3 0 0 * cop R q 3 2 1 = cop R q 3 2 1 * cop R q 3 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 0 1 * cop R q 3 2 0) := by
  cop_tac

theorem cop_diag_0202 : cop R q 3 0 0 * cop R q 3 2 2 = cop R q 3 2 2 * cop R q 3 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 0 2 * cop R q 3 2 0) := by
  cop_tac

theorem cop_diag_0212 : cop R q 3 0 1 * cop R q 3 2 2 = cop R q 3 2 2 * cop R q 3 0 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 0 2 * cop R q 3 2 1) := by
  cop_tac

theorem cop_diag_1201 : cop R q 3 1 0 * cop R q 3 2 1 = cop R q 3 2 1 * cop R q 3 1 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 1 1 * cop R q 3 2 0) := by
  cop_tac

theorem cop_diag_1202 : cop R q 3 1 0 * cop R q 3 2 2 = cop R q 3 2 2 * cop R q 3 1 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 1 2 * cop R q 3 2 0) := by
  cop_tac

theorem cop_diag_1212 : cop R q 3 1 1 * cop R q 3 2 2 = cop R q 3 2 2 * cop R q 3 1 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cop R q 3 1 2 * cop R q 3 2 1) := by
  cop_tac

/-- The coproduct matrix satisfies the FRT relations (`n = 3`). -/
theorem cop_isFRT3 : IsFRT (R := R) (q := q) (cop R q 3) where
  row := by
    intro i j l h
    fin_cases i <;> fin_cases j <;> fin_cases l <;> first | (exfalso; revert h; decide) | exact cop_row_001 | exact cop_row_002 | exact cop_row_012 | exact cop_row_101 | exact cop_row_102 | exact cop_row_112 | exact cop_row_201 | exact cop_row_202 | exact cop_row_212
  col := by
    intro i k j h
    fin_cases i <;> fin_cases k <;> fin_cases j <;> first | (exfalso; revert h; decide) | exact cop_col_010 | exact cop_col_011 | exact cop_col_012 | exact cop_col_020 | exact cop_col_021 | exact cop_col_022 | exact cop_col_120 | exact cop_col_121 | exact cop_col_122
  anti := by
    intro i k j l h1 h2
    fin_cases i <;> fin_cases k <;> fin_cases j <;> fin_cases l <;>
      first | (exfalso; revert h1 h2; decide) | exact cop_anti_0110 | exact cop_anti_0120 | exact cop_anti_0121 | exact cop_anti_0210 | exact cop_anti_0220 | exact cop_anti_0221 | exact cop_anti_1210 | exact cop_anti_1220 | exact cop_anti_1221
  diag := by
    intro i k j l h1 h2
    fin_cases i <;> fin_cases k <;> fin_cases j <;> fin_cases l <;>
      first | (exfalso; revert h1 h2; decide) | exact cop_diag_0101 | exact cop_diag_0102 | exact cop_diag_0112 | exact cop_diag_0201 | exact cop_diag_0202 | exact cop_diag_0212 | exact cop_diag_1201 | exact cop_diag_1202 | exact cop_diag_1212

end CopFRT3

end QOU.AlgebraicSubstrate.OqMat
#print axioms QOU.AlgebraicSubstrate.OqMat.cop_isFRT3
