import Mathlib.LinearAlgebra.Determinant

/-!
# Affine maps in homogeneous coordinates

Let `E` be a free module of rank `d` over a commutative ring `R`, with basis `b`. In the coordinates `(1, x₁, …, x_d)`
the affine map `x ↦ A x + t` is the matrix `affMat b A t` (`lift_affine`), whose determinant is that of `A`
(`det_affMat`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AffineCoordinates

open Module

variable {R : Type*} [CommRing R] {d : ℕ} {E : Type*} [AddCommGroup E] [Module R E]
  (b : Basis (Fin d) R E)

/-- The coordinates `(1, x₁, …, x_d)`. -/
def lift (x : E) : Fin (d + 1) → R := Fin.cons 1 (b.repr x)

/-- The matrix of an affine map in the coordinates `(1, x)`. -/
def affMat (A : E →ₗ[R] E) (t : E) : Matrix (Fin (d + 1)) (Fin (d + 1)) R :=
  Matrix.of (Fin.cons (lift b t) fun i => Fin.cons 0 (b.repr (A (b i))))

/-- An affine map acts on the coordinates by its matrix. -/
theorem lift_affine (A : E →ₗ[R] E) (t x : E) :
    lift b (A x + t) = Matrix.vecMul (lift b x) (affMat b A t) := by
  funext j
  have hx : A x = ∑ i, b.repr x i • A (b i) := by
    conv_lhs => rw [← b.sum_repr x, map_sum]
    simp
  refine Fin.cases ?_ (fun j => ?_) j
  · simp [lift, Matrix.vecMul, dotProduct, Fin.sum_univ_succ, affMat]
  · simp [lift, Matrix.vecMul, dotProduct, Fin.sum_univ_succ, affMat, hx,
      add_comm]

/-- The determinant of the matrix is that of the linear part. -/
theorem det_affMat (A : E →ₗ[R] E) (t : E) : (affMat b A t).det = LinearMap.det A := by
  rw [Matrix.det_succ_column_zero, Fin.sum_univ_succ, Finset.sum_eq_zero fun i _ => by
    simp [affMat], add_zero, ← LinearMap.det_toMatrix b, ← Matrix.det_transpose]
  simp only [Fin.val_zero, pow_zero, one_mul]
  rw [show affMat b A t 0 0 = 1 from rfl, one_mul]
  congr 1
  ext i j
  simp [affMat, LinearMap.toMatrix_apply]

end MathlibExt.AffineCoordinates
