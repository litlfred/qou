import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The spectrum of the weighted `K₄` Laplacian, and the weighted triangle

On the vertices `Fin 4` of `K₄`, give the three pairs of opposite edges the weights
`(01 | 23) = a`, `(02 | 13) = b`, `(03 | 12) = c` (both edges of a pair carry the same weight). The
weighted Laplacian `k4Lap a b c` has diagonal `a + b + c` and off-diagonal entry minus the weight of
the pair containing that edge.

1. **The constant vector is a null vector** (`k4Lap_mulVec_const`).
2. **The three sign vectors are eigenvectors**, with eigenvalues `2(b+c)`, `2(a+c)`, `2(a+b)`
   (`k4Lap_mulVec_e1`, `_e2`, `_e3`).
3. **The weighted spanning-tree count** is the determinant of the reduced Laplacian (row and column
   `0` deleted): `2 (a+b)(a+c)(b+c)` (`k4Lap_reduced_det`); unit weights give `16`.
4. **Duality** (over a field, `a b c ≠ 0`). The Laplacian with inverted weights has the same three
   eigenvectors, with eigenvalues `2(b⁻¹+c⁻¹)` etc., and each dual eigenvalue times the product of
   the other two weights equals the primal eigenvalue (`k4Lap_dual_e1`, `k4Lap_dual_eigen_mul`).
5. **The weighted triangle** `triLap x y z` on `Fin 3` has trace `2(x+y+z)` and sum of principal
   `2 × 2` minors `3(xy+yz+zx)` (`triLap_trace`, `triLap_minors`); equivalently
   `det (t·1 − triLap) = t³ − 2(x+y+z) t² + 3(xy+yz+zx) t` (`triLap_charDet`), so the nonzero
   eigenvalues solve `t² − 2(x+y+z) t + 3(xy+yz+zx) = 0`.

Pure linear algebra over a commutative ring; no physical input.
-/

namespace MathlibExt.Electrical.WeightedK4

open Matrix

variable {R : Type*} [CommRing R]

/-- The weighted Laplacian of `K₄` with opposite-edge pair weights `a = (01|23)`, `b = (02|13)`,
`c = (03|12)`. -/
def k4Lap (a b c : R) : Matrix (Fin 4) (Fin 4) R :=
  !![a + b + c, -a, -b, -c;
     -a, a + b + c, -c, -b;
     -b, -c, a + b + c, -a;
     -c, -b, -a, a + b + c]

/-- **The constant vector is annihilated by the Laplacian.** -/
theorem k4Lap_mulVec_const (a b c : R) : k4Lap a b c *ᵥ ![1, 1, 1, 1] = 0 := by
  ext i
  fin_cases i <;> simp [k4Lap, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring

/-- Eigenvector `(1,1,-1,-1)` with eigenvalue `2(b+c)`. -/
theorem k4Lap_mulVec_e1 (a b c : R) :
    k4Lap a b c *ᵥ ![1, 1, -1, -1] = (2 * (b + c)) • ![1, 1, -1, -1] := by
  ext i
  fin_cases i <;> simp [k4Lap, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring

/-- Eigenvector `(1,-1,1,-1)` with eigenvalue `2(a+c)`. -/
theorem k4Lap_mulVec_e2 (a b c : R) :
    k4Lap a b c *ᵥ ![1, -1, 1, -1] = (2 * (a + c)) • ![1, -1, 1, -1] := by
  ext i
  fin_cases i <;> simp [k4Lap, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring

/-- Eigenvector `(1,-1,-1,1)` with eigenvalue `2(a+b)`. -/
theorem k4Lap_mulVec_e3 (a b c : R) :
    k4Lap a b c *ᵥ ![1, -1, -1, 1] = (2 * (a + b)) • ![1, -1, -1, 1] := by
  ext i
  fin_cases i <;> simp [k4Lap, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring

/-- **Weighted spanning-tree count.** The reduced Laplacian (row and column `0` deleted) has
determinant `2 (a+b)(a+c)(b+c)`; with unit weights this is `16`. -/
theorem k4Lap_reduced_det (a b c : R) :
    ((k4Lap a b c).submatrix Fin.succ Fin.succ).det = 2 * (a + b) * (a + c) * (b + c) := by
  rw [Matrix.det_fin_three]
  simp [k4Lap, Matrix.submatrix_apply]
  ring

/-- Unit weights: sixteen spanning trees of `K₄` (Cayley). -/
theorem k4Lap_reduced_det_one :
    ((k4Lap (1 : R) 1 1).submatrix Fin.succ Fin.succ).det = 16 := by
  rw [k4Lap_reduced_det]; ring

section Dual

/-- The inverted-weight Laplacian has the same eigenvector `(1,1,-1,-1)`, eigenvalue `2(b⁻¹+c⁻¹)`.
Inverses are `Ring.inverse`, so a commutative ring suffices. -/
theorem k4Lap_dual_e1 (a b c : R) :
    k4Lap (Ring.inverse a) (Ring.inverse b) (Ring.inverse c) *ᵥ ![1, 1, -1, -1]
      = (2 * (Ring.inverse b + Ring.inverse c)) • ![1, 1, -1, -1] :=
  k4Lap_mulVec_e1 _ _ _

/-- The inverted-weight Laplacian has eigenvector `(1,-1,1,-1)`, eigenvalue `2(a⁻¹+c⁻¹)`. -/
theorem k4Lap_dual_e2 (a b c : R) :
    k4Lap (Ring.inverse a) (Ring.inverse b) (Ring.inverse c) *ᵥ ![1, -1, 1, -1]
      = (2 * (Ring.inverse a + Ring.inverse c)) • ![1, -1, 1, -1] :=
  k4Lap_mulVec_e2 _ _ _

/-- The inverted-weight Laplacian has eigenvector `(1,-1,-1,1)`, eigenvalue `2(a⁻¹+b⁻¹)`. -/
theorem k4Lap_dual_e3 (a b c : R) :
    k4Lap (Ring.inverse a) (Ring.inverse b) (Ring.inverse c) *ᵥ ![1, -1, -1, 1]
      = (2 * (Ring.inverse a + Ring.inverse b)) • ![1, -1, -1, 1] :=
  k4Lap_mulVec_e3 _ _ _

/-- **Eigenvalue duality** `λ* = λ / (product of the other two weights)`: each dual eigenvalue times
the product of the two weights it does not involve equals the primal eigenvalue. -/
theorem k4Lap_dual_eigen_mul (a b c : R) (ha : IsUnit a) (hb : IsUnit b) (hc : IsUnit c) :
    (2 * (Ring.inverse b + Ring.inverse c)) * (b * c) = 2 * (b + c) ∧
    (2 * (Ring.inverse a + Ring.inverse c)) * (a * c) = 2 * (a + c) ∧
    (2 * (Ring.inverse a + Ring.inverse b)) * (a * b) = 2 * (a + b) := by
  have ha' : Ring.inverse a * a = 1 := Ring.inverse_mul_cancel _ ha
  have hb' : Ring.inverse b * b = 1 := Ring.inverse_mul_cancel _ hb
  have hc' : Ring.inverse c * c = 1 := Ring.inverse_mul_cancel _ hc
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (2 * c) * hb' + (2 * b) * hc'
  · linear_combination (2 * c) * ha' + (2 * a) * hc'
  · linear_combination (2 * b) * ha' + (2 * a) * hb'

end Dual

/-- The weighted triangle Laplacian on `Fin 3`, edge weights `01 = x`, `12 = y`, `02 = z`. -/
def triLap (x y z : R) : Matrix (Fin 3) (Fin 3) R :=
  !![x + z, -x, -z;
     -x, x + y, -y;
     -z, -y, y + z]

/-- **Trace** `2(x+y+z)`. -/
theorem triLap_trace (x y z : R) : (triLap x y z).trace = 2 * (x + y + z) := by
  simp [Matrix.trace, Fin.sum_univ_three, triLap, Matrix.diag]
  ring

/-- **Sum of the principal `2 × 2` minors** is `3(xy+yz+zx)`. -/
theorem triLap_minors (x y z : R) :
    ((triLap x y z 0 0 * triLap x y z 1 1 - triLap x y z 0 1 * triLap x y z 1 0) +
     (triLap x y z 0 0 * triLap x y z 2 2 - triLap x y z 0 2 * triLap x y z 2 0) +
     (triLap x y z 1 1 * triLap x y z 2 2 - triLap x y z 1 2 * triLap x y z 2 1))
      = 3 * (x * y + y * z + z * x) := by
  simp [triLap]
  ring

/-- The triangle Laplacian is singular. -/
theorem triLap_det (x y z : R) : (triLap x y z).det = 0 := by
  rw [Matrix.det_fin_three]
  simp [triLap]
  ring

/-- **Characteristic determinant**: `det (t·1 − L) = t³ − 2(x+y+z) t² + 3(xy+yz+zx) t`, so the
nonzero eigenvalues solve `t² − 2(x+y+z) t + 3(xy+yz+zx) = 0`. -/
theorem triLap_charDet (x y z t : R) :
    (t • (1 : Matrix (Fin 3) (Fin 3) R) - triLap x y z).det =
      t ^ 3 - 2 * (x + y + z) * t ^ 2 + 3 * (x * y + y * z + z * x) * t := by
  rw [Matrix.det_fin_three]
  simp [triLap]
  ring

end MathlibExt.Electrical.WeightedK4
