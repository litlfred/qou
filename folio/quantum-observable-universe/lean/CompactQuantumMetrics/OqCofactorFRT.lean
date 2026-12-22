/-
Copyright (c) 2026. Released under Apache 2.0 license as described in the file LICENSE.
-/
import CompactQuantumMetrics.OqSL3

/-!
# The signed minors of the generic `3 × 3` quantum matrix satisfy the reversed FRT relations

For the signed minors `cof i j` of `O_q(M₃)`, each FRT relation of the generators holds with the
order of multiplication reversed. This is what makes `x_ij ↦ cof_ij` an anti-homomorphism, and so
the antipode of `O_q(SL₃)`. Each relation is an identity of degree four in the generators, proved
by reordering both sides to the PBW normal form.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- Normal ordering of a product of two signed minors. -/
macro "cof_tac" : tactic => `(tactic| (
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp only [cof, compl3, minor2, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val,
    Matrix.head_cons, Matrix.tail_cons, Fin.val_zero, Fin.val_one, Fin.val_two, sub_mul, mul_sub,
    smul_mul_assoc, mul_smul_comm, mul_assoc]
  simp (disch := decide) only [x_row_rev, x_col_rev, x_anti_rev, x_diag_rev, x_row_revT,
    x_col_revT, x_anti_revT, x_diag_revT, mul_sub, mul_smul_comm, mul_assoc, smul_sub,
    smul_smul]
  match_scalars <;> first | ring1 | grind))

theorem cof_row {i j l : Fin 3} (h : j < l) :
    cof R q i l * cof R q i j = (q : R) • (cof R q i j * cof R q i l) := by
  fin_cases i <;> fin_cases j <;> fin_cases l <;>
    first | exact absurd h (by decide) | cof_tac

theorem cof_col {i k j : Fin 3} (h : i < k) :
    cof R q k j * cof R q i j = (q : R) • (cof R q i j * cof R q k j) := by
  fin_cases i <;> fin_cases k <;> first | exact absurd h (by decide) | (fin_cases j <;> cof_tac)

theorem cof_anti {i k j l : Fin 3} (h : i < k) (h' : l < j) :
    cof R q k l * cof R q i j = cof R q i j * cof R q k l := by
  fin_cases i <;> fin_cases k <;> first
    | exact absurd h (by decide)
    | (fin_cases j <;> fin_cases l <;> first | exact absurd h' (by decide) | cof_tac)

set_option maxHeartbeats 800000 in
-- nine normal orderings in degree four, in one proof
theorem cof_diag {i k j l : Fin 3} (h : i < k) (h' : j < l) :
    cof R q k l * cof R q i j = cof R q i j * cof R q k l +
      ((q : R) - ((q⁻¹ : Rˣ) : R)) • (cof R q k j * cof R q i l) := by
  fin_cases i <;> fin_cases k <;> first
    | exact absurd h (by decide)
    | (fin_cases j <;> fin_cases l <;> first | exact absurd h' (by decide) | cof_tac)

end QOU.AlgebraicSubstrate.OqMat
