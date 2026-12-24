import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The pivot and the weak vertex do not commute

Accuracy-gap map, problem 3 (owner, 2026-12-07). Pure algebra over a commutative ring, represented
directly on finite operator kernels `α → α → R` (free of `Matrix`); no physical reading.
-/

namespace QOU.Nuclear.PivotVertex

variable {R : Type*} [CommRing R]

/-- Operator kernel composition on a finite index type `α`. -/
def opMul {α : Type*} [Fintype α] (A B : α → α → R) : α → α → R :=
  fun i k => ∑ j : α, A i j * B j k

/-- Identity operator kernel on `α`. -/
def opOne {α : Type*} [DecidableEq α] : α → α → R :=
  fun i j => if i = j then 1 else 0

/-- Operator trace on `α`. -/
def opTrace {α : Type*} [Fintype α] (A : α → α → R) : R :=
  ∑ i : α, A i i

/-- Tensor-product (Kronecker) operator kernel on `α × β`. -/
def opKron {α β : Type*} (A : α → α → R) (B : β → β → R) : (α × β) → (α × β) → R :=
  fun p q => A p.1 q.1 * B p.2 q.2

theorem opMul_assoc {α : Type*} [Fintype α] (A B C : α → α → R) :
    opMul (opMul A B) C = opMul A (opMul B C) := by
  funext i l
  simp only [opMul, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem smul_opMul {α : Type*} [Fintype α] (c : R) (A B : α → α → R) :
    opMul (c • A) B = c • opMul A B := by
  funext i k
  simp [opMul, Finset.mul_sum, mul_assoc]

theorem opTrace_smul {α : Type*} [Fintype α] (c : R) (A : α → α → R) :
    opTrace (c • A) = c * opTrace A := by
  simp [opTrace, Finset.mul_sum]

theorem opTrace_mul_comm {α : Type*} [Fintype α] (A B : α → α → R) :
    opTrace (opMul A B) = opTrace (opMul B A) := by
  simp only [opTrace, opMul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem opTrace_opKron {α β : Type*} [Fintype α] [Fintype β]
    (A : α → α → R) (B : β → β → R) :
    opTrace (opKron A B) = opTrace A * opTrace B := by
  simp only [opTrace, opKron, Fintype.sum_prod_type]
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]

/-- The pivot `K = diag(q, q⁻¹)`, with `qi` standing for `q⁻¹`. -/
def K (q qi : R) : Fin 2 → Fin 2 → R
  | 0, 0 => q
  | 1, 1 => qi
  | _, _ => 0

/-- The lowering vertex `F = E₂₁`. -/
def F : Fin 2 → Fin 2 → R
  | 1, 0 => 1
  | _, _ => 0

/-- The raising vertex `E = E₁₂`. -/
def E : Fin 2 → Fin 2 → R
  | 0, 1 => 1
  | _, _ => 0

theorem K_mul_K_inv (q qi : R) (h : q * qi = 1) : opMul (K q qi) (K qi q) = opOne := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [opMul, opOne, K, Fin.sum_univ_two, h, mul_comm]

/-- **`K F K⁻¹ = q⁻² F`.** -/
theorem pivot_conj_lower (q qi : R) :
    opMul (opMul (K q qi) (F : Fin 2 → Fin 2 → R)) (K qi q) =
      (qi * qi) • (F : Fin 2 → Fin 2 → R) := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [opMul, K, F, Fin.sum_univ_two]

/-- The raising vertex picks up `q²`: `K E K⁻¹ = q² E`. -/
theorem pivot_conj_raise (q qi : R) :
    opMul (opMul (K q qi) (E : Fin 2 → Fin 2 → R)) (K qi q) =
      (q * q) • (E : Fin 2 → Fin 2 → R) := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [opMul, K, E, Fin.sum_univ_two]

/-- **β⁺ is the bar image of β⁻.** -/
theorem bar_lower_eq_raise_coeff (q qi : R) :
    opMul (opMul (K qi q) (F : Fin 2 → Fin 2 → R)) (K q qi) =
      (q * q) • (F : Fin 2 → Fin 2 → R) :=
  pivot_conj_lower qi q

theorem pivot_trace (q qi : R) : opTrace (K q qi) = q + qi := by
  simp [opTrace, K, Fin.sum_univ_two]

/-- **The pivot on three strands has trace `[2]³`.** -/
theorem pivot_trace_three (q qi : R) :
    opTrace (opKron (opKron (K q qi) (K q qi)) (K q qi)) = (q + qi) ^ 3 := by
  rw [opTrace_opKron, opTrace_opKron, pivot_trace]
  ring

/-- The classical count: the identity on three strands has trace `2³`. -/
theorem identity_trace_three :
    opTrace (opKron (opKron (opOne : Fin 2 → Fin 2 → R) (opOne : Fin 2 → Fin 2 → R))
      (opOne : Fin 2 → Fin 2 → R)) = (2 : R) ^ 3 := by
  rw [opTrace_opKron, opTrace_opKron]
  simp [opTrace, opOne]
  norm_num

/-- **Twisted-trace (KMS) form.** -/
theorem pivotal_twist {n : Type*} [Fintype n]
    (Kp A X : n → n → R) (c : R) (hc : opMul Kp A = c • opMul A Kp) :
    opTrace (opMul Kp (opMul A X)) = c * opTrace (opMul Kp (opMul X A)) := by
  rw [← opMul_assoc, hc, smul_opMul, opTrace_smul, opMul_assoc, opTrace_mul_comm A, opMul_assoc]

/-- `K F = q⁻² F K` (given `q q⁻¹ = 1`). -/
theorem pivot_mul_lower (q qi : R) (h : q * qi = 1) :
    opMul (K q qi) (F : Fin 2 → Fin 2 → R) =
      (qi * qi) • opMul (F : Fin 2 → Fin 2 → R) (K q qi) := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [opMul, K, F, Fin.sum_univ_two]
  linear_combination (-qi) * h

/-- **The β⁻ vertex in the pivotal trace: `tr(K F X) = q⁻² tr(K X F)`.** -/
theorem lower_kms (q qi : R) (h : q * qi = 1) (X : Fin 2 → Fin 2 → R) :
    opTrace (opMul (K q qi) (opMul (F : Fin 2 → Fin 2 → R) X)) =
      (qi * qi) * opTrace (opMul (K q qi) (opMul X (F : Fin 2 → Fin 2 → R))) :=
  pivotal_twist _ _ _ _ (pivot_mul_lower q qi h)

end QOU.Nuclear.PivotVertex
