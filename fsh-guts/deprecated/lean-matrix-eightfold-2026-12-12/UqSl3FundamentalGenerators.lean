import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# U_q(sl₃) on the fundamental 3-dimensional module (candidate, scope (a), nothing wired)

Over a commutative ring `R` with `q * qi = 1`, explicit 3×3 generators `E₁ E₂ F₁ F₂ K₁ K₂`
(and `K₁⁻¹ K₂⁻¹`) and the defining relations in cleared form:
`K_i E_j = q^{a_ij} E_j K_i`, `(q - qi)(E_i F_j - F_j E_i) = δ_ij (K_i - K_i⁻¹)`,
and the quantum Serre relations. These live on the colour module W (axiom datum, N34);
they say nothing about a flavour object, which is gap E2. No measured value enters.
-/

namespace QOU.EightfoldWay.UqSl3

open Matrix

variable {R : Type*} [CommRing R]

def E1 : Matrix (Fin 3) (Fin 3) R := !![0,1,0; 0,0,0; 0,0,0]
def E2 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 0,0,1; 0,0,0]
def F1 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 1,0,0; 0,0,0]
def F2 : Matrix (Fin 3) (Fin 3) R := !![0,0,0; 0,0,0; 0,1,0]
def K1 (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![q,0,0; 0,qi,0; 0,0,1]
def K2 (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![1,0,0; 0,q,0; 0,0,qi]

section rel
variable (q qi : R) (h : q * qi = 1)
include h

theorem K1_mul_K1inv : K1 q qi * K1 qi q = (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K1, Matrix.mul_apply, Fin.sum_univ_three, h, mul_comm qi q]

theorem K2_mul_K2inv : K2 q qi * K2 qi q = (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K2, Matrix.mul_apply, Fin.sum_univ_three, h, mul_comm qi q]

/-- `K₁ E₁ K₁⁻¹ = q² E₁` (cleared: `K₁ E₁ = q² E₁ K₁`). -/
theorem K1_E1 : K1 q qi * E1 = (q ^ 2) • (E1 * K1 q qi) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K1, E1, Matrix.mul_apply, Fin.sum_univ_three] <;> linear_combination (-q) * h

/-- `K₁ E₂ = q⁻¹ E₂ K₁` written with `qi`. -/
theorem K1_E2 : K1 q qi * E2 = qi • (E2 * K1 q qi) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K1, E2, Matrix.mul_apply, Fin.sum_univ_three]

/-- `K₂ E₁ = q⁻¹ E₁ K₂`. -/
theorem K2_E1 : K2 q qi * E1 = qi • (E1 * K2 q qi) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K2, E1, Matrix.mul_apply, Fin.sum_univ_three] <;> linear_combination (-1) * h

/-- `K₂ E₂ = q² E₂ K₂`. -/
theorem K2_E2 : K2 q qi * E2 = (q ^ 2) • (E2 * K2 q qi) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K2, E2, Matrix.mul_apply, Fin.sum_univ_three] <;> linear_combination (-q) * h

/-- `(q - qi)(E₁F₁ - F₁E₁) = K₁ - K₁⁻¹`. -/
theorem E1F1_comm : (q - qi) • (E1 * F1 - F1 * E1) = K1 q qi - K1 qi q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K1, E1, F1, Matrix.mul_apply, Fin.sum_univ_three]

/-- `(q - qi)(E₂F₂ - F₂E₂) = K₂ - K₂⁻¹`. -/
theorem E2F2_comm : (q - qi) • (E2 * F2 - F2 * E2) = K2 q qi - K2 qi q := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [K2, E2, F2, Matrix.mul_apply, Fin.sum_univ_three]

end rel

/-- Mixed commutators vanish: `E₁F₂ = F₂E₁` and `E₂F₁ = F₁E₂`. -/
theorem E1F2_comm : (E1 : Matrix (Fin 3) (Fin 3) R) * F2 = F2 * E1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [E1, F2, Matrix.mul_apply, Fin.sum_univ_three]

theorem E2F1_comm : (E2 : Matrix (Fin 3) (Fin 3) R) * F1 = F1 * E2 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [E2, F1, Matrix.mul_apply, Fin.sum_univ_three]

/-- Quantum Serre relation for `E`: `E₁²E₂ - (q+qi)E₁E₂E₁ + E₂E₁² = 0`. -/
theorem serre_E (q qi : R) :
    (E1 : Matrix (Fin 3) (Fin 3) R) * E1 * E2 - (q + qi) • (E1 * E2 * E1) + E2 * E1 * E1 = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [E1, E2, Matrix.mul_apply, Fin.sum_univ_three]

/-- Quantum Serre relation for `F`. -/
theorem serre_F (q qi : R) :
    (F1 : Matrix (Fin 3) (Fin 3) R) * F1 * F2 - (q + qi) • (F1 * F2 * F1) + F2 * F1 * F1 = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [F1, F2, Matrix.mul_apply, Fin.sum_univ_three]

/-- Lusztig root vector for `α₁ + α₂`: `E₁E₂ - qi E₂E₁ = e₁₃` (the highest root operator). -/
theorem root_vector_alpha12 (qi : R) :
    (E1 : Matrix (Fin 3) (Fin 3) R) * E2 - qi • (E2 * E1) = !![0,0,1; 0,0,0; 0,0,0] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [E1, E2, Matrix.mul_apply, Fin.sum_univ_three]

end QOU.EightfoldWay.UqSl3
