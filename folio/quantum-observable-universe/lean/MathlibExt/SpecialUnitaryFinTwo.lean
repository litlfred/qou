import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.UnitaryGroup

/-!
# The `2 × 2` special unitary matrices over a commutative ring with an involution

A `2 × 2` matrix of determinant `1` is special unitary exactly when its rows are `(a, b)` and
`(−b̄, ā)`.
-/

set_option autoImplicit false

namespace Matrix

/-- **The elements of `SU(2)`**, over any commutative ring with an involution, are the matrices of
determinant `1` with rows `(a, b)` and `(−b̄, ā)`: the inverse of such a matrix is its adjugate, so
it is unitary exactly when its conjugate transpose is the adjugate. -/
lemma mem_specialUnitaryGroup_fin_two {R : Type*} [CommRing R] [StarRing R]
    {A : Matrix (Fin 2) (Fin 2) R} (hd : A.det = 1) :
    A ∈ specialUnitaryGroup (Fin 2) R ↔ A 1 1 = star (A 0 0) ∧ A 1 0 = -star (A 0 1) := by
  have h : A * A.adjugate = 1 := by rw [A.mul_adjugate, hd, one_smul]
  have hs : A ∈ specialUnitaryGroup (Fin 2) R ↔ star A = A.adjugate := by
    rw [mem_specialUnitaryGroup_iff, and_iff_left hd]
    exact ⟨fun hu => left_inv_eq_right_inv (mem_unitaryGroup_iff'.1 hu) h,
      fun hs => mem_unitaryGroup_iff.2 (hs ▸ h)⟩
  rw [hs, A.adjugate_fin_two, ← Matrix.ext_iff]
  simp only [Fin.forall_fin_two, star_apply, of_apply, cons_val',
    cons_val_zero, cons_val_one, cons_val_fin_one]
  constructor
  · rintro ⟨⟨h1, -⟩, h3, -⟩
    exact ⟨h1.symm, by rw [h3, neg_neg]⟩
  · rintro ⟨h1, h2⟩
    simp [h1, h2]

end Matrix
