/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace

set_option autoImplicit false

/-!
# The pairing along a braid, in matrices

After transcription the strand `X` has a basis indexed by `I`, the strand `Y` a basis indexed by
`J`, the cup is `∑ e_j ⊗ e^j`, and the cap sends `e_j ⊗ e^k` to `K k j` for a matrix `K`, the weight
of the closing. The four steps cup, braid, processes, cap then multiply out to one sum, with `K`
inserted on the closed strand.
-/

namespace MathlibExt.PairingMatrix

open Matrix Kronecker

variable {R I J : Type*} [CommRing R] [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]

/-- The cup beside `X`: `e_i ↦ ∑ e_i ⊗ e_j ⊗ e^j`. -/
def cupM : Matrix ((I × J) × J) I R := fun p i => if p.1.1 = i ∧ p.1.2 = p.2 then 1 else 0

/-- The cap beside `X`: `e_i ⊗ e_j ⊗ e^k ↦ K k j • e_i`. -/
def capM (K : Matrix J J R) : Matrix I ((I × J) × J) R :=
  fun i p => if i = p.1.1 then K p.2 p.1.2 else 0

/-- Closing the second strand of `M`: the cup, then `M`, then the cap with weight `K`. -/
def closedM (K : Matrix J J R) (M : Matrix (I × J) (I × J) R) : Matrix I I R :=
  (capM K : Matrix I ((I × J) × J) R) * (M ⊗ₖ (1 : Matrix J J R)) * (cupM : Matrix ((I × J) × J) I R)

theorem closedM_apply (K : Matrix J J R) (M : Matrix (I × J) (I × J) R) (i i' : I) :
    closedM K M i i' = ∑ k, ∑ j, K k j * M (i, j) (i', k) := by
  simp only [closedM, Matrix.mul_apply, cupM, capM, kroneckerMap_apply, one_apply,
    Fintype.sum_prod_type]
  simp [ite_and]

/-- **Matrix form.** Cup, braid `B`, processes `P` and `φ`, cap: the entry is the trace over the
closed strand with the weight `K` inserted. -/
theorem matrix_form (B : Matrix (I × J) (I × J) R) (P : Matrix I I R) (φ K : Matrix J J R)
    (i i' : I) :
    closedM K ((P ⊗ₖ φ) * B) i i'
      = ∑ j, ((P ⊗ₖ (K * φ)) * B) (i, j) (i', j) := by
  have hK : P ⊗ₖ (K * φ) = ((1 : Matrix I I R) ⊗ₖ K) * (P ⊗ₖ φ) := by
    rw [← mul_kronecker_mul, one_mul]
  rw [hK, Matrix.mul_assoc _ (P ⊗ₖ φ) B]
  rw [closedM_apply]
  simp [Matrix.mul_apply (M := (1 : Matrix I I R) ⊗ₖ K), Fintype.sum_prod_type, one_apply]

/-- **The reading in matrices** is the trace of the braid and the two processes with the weights of
the two closed strands. -/
theorem matrix_reading (B : Matrix (I × J) (I × J) R) (P L : Matrix I I R) (φ K : Matrix J J R) :
    trace (L * closedM K ((P ⊗ₖ φ) * B))
      = trace (((L * P) ⊗ₖ (K * φ)) * B) := by
  have h : (L * P) ⊗ₖ (K * φ) = (L ⊗ₖ (1 : Matrix J J R)) * (P ⊗ₖ (K * φ)) := by
    rw [← mul_kronecker_mul, one_mul]
  rw [h, Matrix.mul_assoc]
  generalize hN : (P ⊗ₖ (K * φ)) * B = N
  simp only [trace, diag, Matrix.mul_apply (M := L), matrix_form, hN]
  simp [Matrix.mul_apply, Fintype.sum_prod_type, one_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm]

/-- **The pairing in matrices** (`prop:categorical-pairing-matrices`): the matrix left on the first
strand, and the reading when both strands are closed. -/
theorem matrix_statement (B : Matrix (I × J) (I × J) R) (P : Matrix I I R) (φ K : Matrix J J R) :
    (∀ i i' : I, closedM K ((P ⊗ₖ φ) * B) i i' = ∑ j, ((P ⊗ₖ (K * φ)) * B) (i, j) (i', j)) ∧
    ∀ L : Matrix I I R, trace (L * closedM K ((P ⊗ₖ φ) * B)) = trace (((L * P) ⊗ₖ (K * φ)) * B) :=
  ⟨matrix_form B P φ K, fun L => matrix_reading B P L φ K⟩

end MathlibExt.PairingMatrix
