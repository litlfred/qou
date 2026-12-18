import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# Adjoint K-weights of the β transition on the doubled space (pass 12, scope a)

Pure algebra over a commutative ring with `q * qi = 1`, represented directly on function kernels
`α → α → R` (free of `Matrix`). No measured value.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 12
-/

namespace QOU.Nuclear.NeutronTransitionLegs

variable {R : Type*} [CommRing R]

/-- Operator kernel composition on a finite index type `α`. -/
def opMul {α : Type*} [Fintype α] (A B : α → α → R) : α → α → R :=
  fun i k => ∑ j : α, A i j * B j k

/-- Identity operator kernel on `α`. -/
def opOne {α : Type*} [DecidableEq α] : α → α → R :=
  fun i j => if i = j then 1 else 0

/-- Transpose operator kernel on `α`. -/
def opTrans {α : Type*} (A : α → α → R) : α → α → R :=
  fun i j => A j i

/-- Tensor-product (Kronecker) operator kernel on `α × β`. -/
def opKron {α β : Type*} (A : α → α → R) (B : β → β → R) : (α × β) → (α × β) → R :=
  fun p q => A p.1 q.1 * B p.2 q.2

theorem opMul_one {α : Type*} [Fintype α] [DecidableEq α] (A : α → α → R) :
    opMul A opOne = A := by
  funext i k
  simp [opMul, opOne]

theorem opTrans_opMul {α : Type*} [Fintype α] (A B : α → α → R) :
    opMul (opTrans B) (opTrans A) = opTrans (opMul A B) := by
  funext i k
  simp only [opMul, opTrans]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem opMul_opKron {α β : Type*} [Fintype α] [Fintype β]
    (A1 A2 : α → α → R) (B1 B2 : β → β → R) :
    opMul (opKron A1 B1) (opKron A2 B2) = opKron (opMul A1 A2) (opMul B1 B2) := by
  funext ⟨i1, i2⟩ ⟨k1, k2⟩
  simp only [opMul, opKron, Fintype.sum_prod_type]
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j1 _
  apply Finset.sum_congr rfl
  intro j2 _
  ring

theorem smul_opKron {α β : Type*} (a : R) (A : α → α → R) (B : β → β → R) :
    opKron (a • A) B = a • opKron A B := by
  funext p q
  simp [opKron, mul_assoc]

theorem opKron_smul {α β : Type*} (b : R) (A : α → α → R) (B : β → β → R) :
    opKron A (b • B) = b • opKron A B := by
  funext p q
  dsimp [opKron]
  ring

/-- `K = diag(q, qi)`. -/
def K (q qi : R) : Fin 2 → Fin 2 → R
  | 0, 0 => q
  | 1, 1 => qi
  | _, _ => 0

/-- Lowering `F` (β⁻). -/
def F : Fin 2 → Fin 2 → R
  | 1, 0 => 1
  | _, _ => 0

/-- Raising `E` (β⁺). -/
def E : Fin 2 → Fin 2 → R
  | 0, 1 => 1
  | _, _ => 0

theorem K_mul_K_inv (q qi : R) (h : q * qi = 1) : opMul (K q qi) (K qi q) = opOne := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [opMul, opOne, K, Fin.sum_univ_two, h, mul_comm]

theorem ad_F (q qi : R) :
    opMul (opMul (K q qi) (F : Fin 2 → Fin 2 → R)) (K qi q) =
      (qi ^ 2) • (F : Fin 2 → Fin 2 → R) := by
  funext i j
  (fin_cases i <;> fin_cases j <;> simp [opMul, K, F, Fin.sum_univ_two]); ring

theorem ad_E (q qi : R) :
    opMul (opMul (K q qi) (E : Fin 2 → Fin 2 → R)) (K qi q) =
      (q ^ 2) • (E : Fin 2 → Fin 2 → R) := by
  funext i j
  (fin_cases i <;> fin_cases j <;> simp [opMul, K, E, Fin.sum_univ_two]); ring

theorem ad_dual_F (q qi : R) :
    opMul (opMul (opTrans (K qi q)) (opTrans (F : Fin 2 → Fin 2 → R))) (opTrans (K q qi)) =
      (qi ^ 2) • opTrans (F : Fin 2 → Fin 2 → R) := by
  funext i j
  (fin_cases i <;> fin_cases j <;> simp [opMul, opTrans, K, F, Fin.sum_univ_two]); ring

theorem ad_one (q qi : R) (h : q * qi = 1) :
    opMul (opMul (K q qi) (opOne : Fin 2 → Fin 2 → R)) (K qi q) = opOne := by
  rw [opMul_one, K_mul_K_inv q qi h]

/-- Weights multiply on the tensor product (Kronecker form of `W ⊗ W*`). -/
theorem ad_kron (P Pi Q Qi A B : Fin 2 → Fin 2 → R) (a b : R)
    (hA : opMul (opMul P A) Pi = a • A) (hB : opMul (opMul Q B) Qi = b • B) :
    opMul (opMul (opKron P Q) (opKron A B)) (opKron Pi Qi) = (a * b) • opKron A B := by
  rw [opMul_opKron, opMul_opKron, hA, hB, smul_opKron, opKron_smul, smul_smul]

theorem one_leg (q qi : R) (h : q * qi = 1) :
    opMul (opMul (opKron (K q qi) (opTrans (K qi q)))
        (opKron (F : Fin 2 → Fin 2 → R) (opOne : Fin 2 → Fin 2 → R)))
        (opKron (K qi q) (opTrans (K q qi)))
      = (qi ^ 2 * 1) • opKron (F : Fin 2 → Fin 2 → R) (opOne : Fin 2 → Fin 2 → R) := by
  apply ad_kron
  · exact ad_F q qi
  · rw [opMul_one, opTrans_opMul, K_mul_K_inv q qi h, one_smul]
    funext i j
    fin_cases i <;> fin_cases j <;> rfl

theorem dual_both_legs (q qi : R) :
    opMul (opMul (opKron (K q qi) (opTrans (K qi q)))
        (opKron (F : Fin 2 → Fin 2 → R) (opTrans (F : Fin 2 → Fin 2 → R))))
        (opKron (K qi q) (opTrans (K q qi)))
      = (qi ^ 2 * qi ^ 2) • opKron (F : Fin 2 → Fin 2 → R) (opTrans (F : Fin 2 → Fin 2 → R)) :=
  ad_kron _ _ _ _ _ _ _ _ (ad_F q qi) (ad_dual_F q qi)

theorem hermitian_both_legs (q qi : R) (h : q * qi = 1) :
    opMul (opMul (opKron (K q qi) (K q qi))
        (opKron (F : Fin 2 → Fin 2 → R) (E : Fin 2 → Fin 2 → R)))
        (opKron (K qi q) (K qi q))
      = (1 : R) • opKron (F : Fin 2 → Fin 2 → R) (E : Fin 2 → Fin 2 → R) := by
  have hw : qi ^ 2 * q ^ 2 = 1 := by
    calc qi ^ 2 * q ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [h]; ring
  rw [← hw]
  exact ad_kron _ _ _ _ _ _ _ _ (ad_F q qi) (ad_E q qi)

end QOU.Nuclear.NeutronTransitionLegs
