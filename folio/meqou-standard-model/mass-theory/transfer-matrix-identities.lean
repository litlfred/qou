import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic

/-!
# prop:transfer-matrix-identities, ring-first

The two identities of the proposition over any commutative ring `R` with `q` a unit and
`h = q − q⁻¹` (`q⁻¹` the inverse of the unit, no division):

* (i) `T_pp T_nn = T_nn T_pp = I` for `T_pp = !![h, 1; 1, 0]`, `T_nn = !![0, 1; 1, −h]`;
* (ii) cleared form, `(2T_pn)² = [2]_q² I` for `2T_pn = !![h, 2; 2, −h]`; and, where `2` has
  an inverse `ι` in `R` (`2ι = 1`), `T_pn = !![hι, 1; 1, −hι]` satisfies `T_pn² = (ι²[2]_q²) I`.

The field version with `/ 4` is `QOU.Confinement.transfer_matrix_identities`
(`lean/QOU/Confinement/transfer_matrix_identities.lean`).

LaTeX: `\label{prop:transfer-matrix-identities}`
-/

namespace QOU.Confinement.RingFirst

open Matrix

variable {R : Type*} [CommRing R]

/-- `h = q − q⁻¹`. -/
def hq (q : Rˣ) : R := (q : R) - ↑q⁻¹

/-- `[2]_q = q + q⁻¹`. -/
def qtwo (q : Rˣ) : R := (q : R) + ↑q⁻¹

/-- `T_pp = T(1, 0) = !![h, 1; 1, 0]`. -/
def Tpp (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![hq q, 1; 1, 0]

/-- `T_nn = T(1, −h) = !![0, 1; 1, −h]`. -/
def Tnn (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![0, 1; 1, -hq q]

/-- The cleared mixed crossing `2T_pn = !![h, 2; 2, −h]`, entries in `R`. -/
def Tpn2 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![hq q, 2; 2, -hq q]

/-- The mixed crossing `T_pn = T(1, −hι) = !![hι, 1; 1, −hι]`, where `ι` is an inverse of `2`. -/
def Tpn (q : Rˣ) (ι : R) : Matrix (Fin 2) (Fin 2) R := !![hq q * ι, 1; 1, -(hq q * ι)]

theorem Tpp_mul_Tnn (q : Rˣ) : Tpp q * Tnn q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Tpp, Tnn, Matrix.mul_apply, Fin.sum_univ_two]

theorem Tnn_mul_Tpp (q : Rˣ) : Tnn q * Tpp q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Tpp, Tnn, Matrix.mul_apply, Fin.sum_univ_two]

/-- `h² + 4 = [2]_q²`, the one identity behind (ii): it uses only `q q⁻¹ = 1`. -/
theorem hq_sq_add_four (q : Rˣ) : hq q ^ 2 + 4 = qtwo q ^ 2 := by
  have hu : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  unfold hq qtwo
  linear_combination (-4) * hu

/-- (ii), cleared: `(2T_pn)² = [2]_q² I` over any commutative ring. -/
theorem Tpn2_sq (q : Rˣ) : Tpn2 q * Tpn2 q = qtwo q ^ 2 • (1 : Matrix (Fin 2) (Fin 2) R) := by
  have e := hq_sq_add_four q
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Tpn2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination e

/-- (ii), with `2` invertible: `T_pn² = (ι² [2]_q²) I`, i.e. `[2]_q²/4 · I`. -/
theorem Tpn_sq (q : Rˣ) (ι : R) (hι : 2 * ι = 1) :
    Tpn q ι * Tpn q ι = (ι ^ 2 * qtwo q ^ 2) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  have e := hq_sq_add_four q
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Tpn, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
      | ring1
      | linear_combination ι ^ 2 * e - (2 * ι + 1) * hι

/-- **prop:transfer-matrix-identities**, ring-first bundle. -/
theorem transfer_matrix_identities (q : Rˣ) :
    Tpp q * Tnn q = 1 ∧ Tnn q * Tpp q = 1 ∧
      Tpn2 q * Tpn2 q = qtwo q ^ 2 • (1 : Matrix (Fin 2) (Fin 2) R) ∧
      ∀ ι : R, 2 * ι = 1 →
        Tpn q ι * Tpn q ι = (ι ^ 2 * qtwo q ^ 2) • (1 : Matrix (Fin 2) (Fin 2) R) :=
  ⟨Tpp_mul_Tnn q, Tnn_mul_Tpp q, Tpn2_sq q, fun ι hι => Tpn_sq q ι hι⟩

end QOU.Confinement.RingFirst
