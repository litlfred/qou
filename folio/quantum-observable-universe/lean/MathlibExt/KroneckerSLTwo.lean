import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic

/-!
# The Kronecker product of two `2 × 2` matrices of determinant one

`(A, B) ↦ A ⊗ B` sends pairs of `2 × 2` matrices to `4 × 4` matrices, indexed by `Fin 2 × Fin 2`.

* `kron_mem_SU`: over a commutative star ring it maps `SU(2) × SU(2)` to `SU(4)`.
* `kron_eq_one_iff`: over a domain and for determinant one, `A ⊗ B = 1` only for `A = B = ±1`.
* `cycle`: the permutation matrix that fixes one basis vector and permutes the other three in a cycle.
  It lies in `SU(4)` (`cycle_mem_SU`) and is not of the form `A ⊗ B` (`cycle_ne_kron`).
-/

set_option autoImplicit false

namespace MathlibExt.KroneckerSLTwo

open Matrix Kronecker

section Star

variable {R : Type*} [CommRing R] [StarRing R]

/-- `A ⊗ B` lies in `SU(4)` for `A, B ∈ SU(2)`. -/
theorem kron_mem_SU {A B : Matrix (Fin 2) (Fin 2) R} (hA : A ∈ specialUnitaryGroup (Fin 2) R)
    (hB : B ∈ specialUnitaryGroup (Fin 2) R) :
    A ⊗ₖ B ∈ specialUnitaryGroup (Fin 2 × Fin 2) R := by
  rw [mem_specialUnitaryGroup_iff] at *
  exact ⟨kronecker_mem_unitary hA.1 hB.1, by rw [det_kronecker, hA.2, hB.2]; simp⟩

end Star

/-- The product rule `(A ⊗ B)(A' ⊗ B') = AA' ⊗ BB'`. -/
theorem kron_mul {R : Type*} [CommRing R] (A A' B B' : Matrix (Fin 2) (Fin 2) R) :
    (A * A') ⊗ₖ (B * B') = (A ⊗ₖ B) * (A' ⊗ₖ B') := mul_kronecker_mul A A' B B'

section Domain

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **`A ⊗ B = 1` with `det A = 1` only for `A = B = 1` or `A = B = -1`.** -/
theorem kron_eq_one_iff {A B : Matrix (Fin 2) (Fin 2) R} (hA : A.det = 1) :
    A ⊗ₖ B = 1 ↔ (A = 1 ∧ B = 1) ∨ (A = -1 ∧ B = -1) := by
  constructor
  · intro h
    have e : ∀ i j k l, A i k * B j l = (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) (i, j) (k, l) :=
      fun i j k l => by rw [← h]; rfl
    have h00 := e 0 0 0 0
    have h01 := e 0 1 0 1
    have h10 := e 1 0 1 0
    have b01 := e 0 0 0 1
    have b10 := e 0 1 0 0
    have a01 := e 0 0 1 0
    have a10 := e 1 0 0 0
    simp at h00 h01 h10 b01 b10 a01 a10
    have ha : A 0 0 ≠ 0 := left_ne_zero_of_mul_eq_one h00
    have hb : B 0 0 ≠ 0 := right_ne_zero_of_mul_eq_one h00
    have a01' := a01.resolve_right hb
    have a10' := a10.resolve_right hb
    have b01' := b01.resolve_left ha
    have b10' := b10.resolve_left ha
    have hA11 : A 1 1 = A 0 0 := mul_right_cancel₀ hb (h10.trans h00.symm)
    have hB11 : B 1 1 = B 0 0 := mul_left_cancel₀ ha (h01.trans h00.symm)
    rw [det_fin_two, a01', hA11, zero_mul, sub_zero] at hA
    rcases mul_self_eq_one_iff.mp hA with h1 | h1
    · have hB : B 0 0 = 1 := by rwa [h1, one_mul] at h00
      left
      constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [*]
    · have hB : B 0 0 = -1 := by rw [h1] at h00; linear_combination -h00
      right
      constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [*]
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact one_kronecker_one
    · ext ⟨i, j⟩ ⟨k, l⟩
      fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;> simp

end Domain

/-- The permutation of the four states that fixes `(0,0)` and sends
`(0,1) → (1,0) → (1,1) → (0,1)`. -/
def cyc : Equiv.Perm (Fin 2 × Fin 2) :=
  Equiv.swap (0, 1) (1, 0) * Equiv.swap (1, 0) (1, 1)

/-- Its permutation matrix. -/
def cycle (R : Type*) [CommRing R] : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  (1 : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R).submatrix cyc id

theorem det_cycle (R : Type*) [CommRing R] : (cycle R).det = 1 := by
  have h : Equiv.Perm.sign cyc = 1 := by decide
  rw [cycle, det_permute, h]; simp

theorem cycle_mem_SU (R : Type*) [CommRing R] [StarRing R] :
    cycle R ∈ specialUnitaryGroup (Fin 2 × Fin 2) R := by
  rw [mem_specialUnitaryGroup_iff, mem_unitaryGroup_iff]
  refine ⟨?_, det_cycle R⟩
  rw [star_eq_conjTranspose, cycle, conjTranspose_submatrix, conjTranspose_one,
    ← submatrix_mul _ _ cyc id cyc Function.bijective_id, one_mul, submatrix_one_equiv]

/-- **The matrix `cycle` is not a Kronecker product.** -/
theorem cycle_ne_kron {R : Type*} [CommRing R] [IsDomain R] (A B : Matrix (Fin 2) (Fin 2) R) :
    A ⊗ₖ B ≠ cycle R := by
  intro h
  have e : ∀ i j k l, A i k * B j l = cycle R (i, j) (k, l) := fun i j k l => by rw [← h]; rfl
  have c1 : cyc (0, 0) = (0, 0) := by decide
  have c2 : cyc (0, 1) = (1, 0) := by decide
  have h1 : A 0 0 * B 0 0 = 1 := (e 0 0 0 0).trans (by
    rw [cycle, submatrix_apply, c1]; exact one_apply_eq _)
  have h2 : A 0 1 * B 1 0 = 1 := (e 0 1 1 0).trans (by
    rw [cycle, submatrix_apply, c2]; exact one_apply_eq _)
  have h3 : A 0 0 * B 1 0 = 0 := (e 0 1 0 0).trans (by
    rw [cycle, submatrix_apply, c2]; exact one_apply_ne (by decide))
  rcases mul_eq_zero.mp h3 with h3 | h3
  · simp [h3] at h1
  · simp [h3] at h2

/-- **`SU(2) × SU(2)` in `SU(4)`.** `R` is a domain with an involution, for example `ℂ`.

1. `(A, B) ↦ A ⊗ B` maps `SU(2) × SU(2)` to `SU(4)` and respects products.
2. `A ⊗ B = 1` only for `(A, B) = (1, 1)` and `(-1, -1)`.
3. Not every element of `SU(4)` is of this form. -/
-- Ref: [leitner2026] prop:spin-isospin-group-in-su4
theorem su2_su2_in_su4 (R : Type*) [CommRing R] [IsDomain R] [StarRing R] :
    (∀ A ∈ specialUnitaryGroup (Fin 2) R, ∀ B ∈ specialUnitaryGroup (Fin 2) R,
      A ⊗ₖ B ∈ specialUnitaryGroup (Fin 2 × Fin 2) R) ∧
    (∀ A A' B B' : Matrix (Fin 2) (Fin 2) R, (A * A') ⊗ₖ (B * B') = (A ⊗ₖ B) * (A' ⊗ₖ B')) ∧
    (∀ A ∈ specialUnitaryGroup (Fin 2) R, ∀ B ∈ specialUnitaryGroup (Fin 2) R,
      A ⊗ₖ B = 1 ↔ (A = 1 ∧ B = 1) ∨ (A = -1 ∧ B = -1)) ∧
    ∃ U ∈ specialUnitaryGroup (Fin 2 × Fin 2) R,
      ∀ A B : Matrix (Fin 2) (Fin 2) R, A ⊗ₖ B ≠ U :=
  ⟨fun _ hA _ hB => kron_mem_SU hA hB, kron_mul,
    fun _ hA _ _ => kron_eq_one_iff (mem_specialUnitaryGroup_iff.mp hA).2,
    cycle R, cycle_mem_SU R, cycle_ne_kron⟩

end MathlibExt.KroneckerSLTwo
