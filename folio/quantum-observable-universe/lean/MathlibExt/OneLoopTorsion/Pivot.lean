import Mathlib.LinearAlgebra.Matrix.SchurComplement

/-!
# Eliminating one variable from a Jacobian determinant

If the last row of a square matrix has a unit `u` in its last column, the determinant is `u` times
the determinant of the matrix obtained by clearing the last column with that row and deleting the
last row and column (`det_eq_mul_det_elim`). Garoufalidis–Yoon (arXiv 2411.03801, Lemma 4.6) use
it to remove a shape parameter `x_k` solved from an equation `exp f_k = g(x_1, …, x_{k-1}) x_k`:
the last row of the Jacobian is then `(∂ log g, 1/x_k)`, and the cleared rows are the Jacobian of
the substituted functions, by the chain rule.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Matrix

variable {m R : Type*} [Fintype m] [DecidableEq m] [CommRing R]

/-- The matrix with the last column cleared by the last row and the last row and column removed:
`A_{ij} - A_{i∗} u⁻¹ A_{∗j}`. -/
def elim (A : Matrix (m ⊕ Unit) (m ⊕ Unit) R) (u : Rˣ) : Matrix m m R :=
  fun i j => A (Sum.inl i) (Sum.inl j) -
    A (Sum.inl i) (Sum.inr ()) * ↑u⁻¹ * A (Sum.inr ()) (Sum.inl j)

/-- **Pivot on a unit entry.** `det A = u · det (elim A u)` when `A_{∗∗} = u`. -/
theorem det_eq_mul_det_elim (A : Matrix (m ⊕ Unit) (m ⊕ Unit) R) (u : Rˣ)
    (hu : A (Sum.inr ()) (Sum.inr ()) = u) : A.det = u * (elim A u).det := by
  have hA : A = fromBlocks (A.toBlocks₁₁) (A.toBlocks₁₂) (A.toBlocks₂₁) (A.toBlocks₂₂) :=
    (fromBlocks_toBlocks A).symm
  have hD : A.toBlocks₂₂ = Matrix.of fun _ _ => (u : R) := by
    ext i j; cases i; cases j; exact hu
  letI : Invertible A.toBlocks₂₂ := by
    rw [hD]
    exact
      { invOf := Matrix.of fun _ _ => (↑u⁻¹ : R)
        invOf_mul_self := by ext i j; cases i; cases j; simp [Matrix.mul_apply]
        mul_invOf_self := by ext i j; cases i; cases j; simp [Matrix.mul_apply] }
  conv_lhs => rw [hA]
  rw [det_fromBlocks₂₂]
  congr 1
  · rw [hD, det_unique]; rfl
  · congr 1
    ext i j
    simp only [elim, sub_apply, mul_apply, toBlocks₁₁, toBlocks₁₂, toBlocks₂₁, of_apply,
      Finset.univ_unique, Finset.sum_singleton]
    congr 1
    have : (⅟A.toBlocks₂₂ : Matrix Unit Unit R) () () = ↑u⁻¹ := by
      have h := congrFun (congrFun (mul_invOf_self A.toBlocks₂₂) ()) ()
      rw [mul_apply, Finset.univ_unique, Finset.sum_singleton, one_apply_eq] at h
      have h' : (A.toBlocks₂₂ : Matrix Unit Unit R) () () = u := hu
      rw [h'] at h
      calc (⅟A.toBlocks₂₂ : Matrix Unit Unit R) () () =
          ↑u⁻¹ * (↑u * (⅟A.toBlocks₂₂ : Matrix Unit Unit R) () ()) := by
            rw [← mul_assoc, Units.inv_mul, one_mul]
        _ = ↑u⁻¹ := by rw [h, mul_one]
    rw [this]

end OneLoopTorsion
