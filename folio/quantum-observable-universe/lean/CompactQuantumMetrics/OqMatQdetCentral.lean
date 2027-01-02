import CompactQuantumMetrics.OqMatCoprod
import CompactQuantumMetrics.OqMatQdet
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

namespace QOU.AlgebraicSubstrate.OqMat
section QdetCentral3
variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

theorem x_row_revT {i j l : Fin n} (h : j < l) (r : OqMat R q n) :
    x R q n i l * (x R q n i j * r) = ((q⁻¹ : Rˣ) : R) • (x R q n i j * (x R q n i l * r)) := by
  rw [← mul_assoc, x_row_rev h, smul_mul_assoc, mul_assoc]
theorem x_col_revT {i k j : Fin n} (h : i < k) (r : OqMat R q n) :
    x R q n k j * (x R q n i j * r) = ((q⁻¹ : Rˣ) : R) • (x R q n i j * (x R q n k j * r)) := by
  rw [← mul_assoc, x_col_rev h, smul_mul_assoc, mul_assoc]
theorem x_anti_revT {i k j l : Fin n} (hik : i < k) (h : l < j) (r : OqMat R q n) :
    x R q n k l * (x R q n i j * r) = x R q n i j * (x R q n k l * r) := by
  rw [← mul_assoc, x_anti_rev hik h, mul_assoc]
theorem x_diag_revT {i k j l : Fin n} (hik : i < k) (h : j < l) (r : OqMat R q n) :
    x R q n k l * (x R q n i j * r) = x R q n i j * (x R q n k l * r) -
      ((q : R) - ((q⁻¹ : Rˣ) : R)) • (x R q n i l * (x R q n k j * r)) := by
  rw [← mul_assoc, x_diag_rev hik h, sub_mul, smul_mul_assoc, mul_assoc, mul_assoc]

macro "qdet_tac" : tactic => `(tactic| (
  simp only [qdet3, sub_mul, add_mul, mul_sub, mul_add, mul_smul_comm, smul_mul_assoc, mul_assoc]
  simp (disch := decide) only [x_row_rev, x_col_rev, x_anti_rev, x_diag_rev,
    x_row_revT, x_col_revT, x_anti_revT, x_diag_revT, mul_sub, mul_add, mul_smul_comm, mul_assoc,
    smul_sub, smul_add, smul_smul]
  all_goals (
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    match_scalars <;> first | ring1 | linear_combination (-1 : R) * hq |
      linear_combination ((q : R) - ((q⁻¹ : Rˣ) : R)) * hq | grind)))

set_option maxHeartbeats 0

theorem qdet3_comm_x00 : qdet3 (R := R) q * x R q 3 0 0 = x R q 3 0 0 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x01 : qdet3 (R := R) q * x R q 3 0 1 = x R q 3 0 1 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x02 : qdet3 (R := R) q * x R q 3 0 2 = x R q 3 0 2 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x10 : qdet3 (R := R) q * x R q 3 1 0 = x R q 3 1 0 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x11 : qdet3 (R := R) q * x R q 3 1 1 = x R q 3 1 1 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x12 : qdet3 (R := R) q * x R q 3 1 2 = x R q 3 1 2 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x20 : qdet3 (R := R) q * x R q 3 2 0 = x R q 3 2 0 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x21 : qdet3 (R := R) q * x R q 3 2 1 = x R q 3 2 1 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x22 : qdet3 (R := R) q * x R q 3 2 2 = x R q 3 2 2 * qdet3 (R := R) q := by
  qdet_tac

theorem qdet3_comm_x (i j : Fin 3) :
    qdet3 (R := R) q * x R q 3 i j = x R q 3 i j * qdet3 (R := R) q := by
  fin_cases i <;> fin_cases j <;> (try dsimp only) <;> (try simp only [Fin.mk_one, Fin.zero_eta, Fin.reduceFinMk, Fin.isValue]) <;>
    (first
      | exact qdet3_comm_x00 (R := R) (q := q)
      | exact qdet3_comm_x01 (R := R) (q := q)
      | exact qdet3_comm_x02 (R := R) (q := q)
      | exact qdet3_comm_x10 (R := R) (q := q)
      | exact qdet3_comm_x11 (R := R) (q := q)
      | exact qdet3_comm_x12 (R := R) (q := q)
      | exact qdet3_comm_x20 (R := R) (q := q)
      | exact qdet3_comm_x21 (R := R) (q := q)
      | exact qdet3_comm_x22 (R := R) (q := q))

/-- The `q`-determinant of `O_q(M_3)` is central. -/
theorem qdet3_central (a : OqMat R q 3) :
    qdet3 (R := R) q * a = a * qdet3 (R := R) q := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel R q 3) a
  induction f using FreeAlgebra.induction with
  | grade0 r =>
      have h : RingQuot.mkAlgHom R (Rel R q 3) (algebraMap R _ r) =
          algebraMap R (OqMat R q 3) r := AlgHom.commutes _ r
      rw [h]
      exact (Algebra.commutes r _).symm
  | grade1 p =>
      exact qdet3_comm_x p.1 p.2
  | mul a b ha hb =>
      rw [map_mul, ← mul_assoc, ha, mul_assoc, hb, mul_assoc]
  | add a b ha hb =>
      rw [map_add, mul_add, add_mul, ha, hb]

end QdetCentral3
end QOU.AlgebraicSubstrate.OqMat
#print axioms QOU.AlgebraicSubstrate.OqMat.qdet3_central
