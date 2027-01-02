import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Which cells close depends on the symmetry group

`QuartetCellInvariant.lean` proves that the antisymmetric state of a cell is fixed by all maps of
determinant one on the four spin-isospin states exactly when the cell is empty or complete. Here the
spin rotations alone are used. They mix `p↑` with `p↓`, and they fix the state of that pair
(`spin_pair_fixed`). So with spin alone a cell of two nucleons closes, and the restriction to
complete quartets comes from the choice of the larger group. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CellClosingGroup

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **Two states mixed by a map of determinant one.** If `f` sends `u` to `a u + b v` and `v` to
`c u + d v` with `a d - b c = 1`, the product `u v` in the exterior algebra is fixed. -/
theorem spin_pair_fixed (f : M →ₗ[R] M) {u v : M} {a b c d : R} (hu : f u = a • u + b • v)
    (hv : f v = c • u + d • v) (h : a * d - b * c = 1) :
    ExteriorAlgebra.map f (ExteriorAlgebra.ι R u * ExteriorAlgebra.ι R v)
      = ExteriorAlgebra.ι R u * ExteriorAlgebra.ι R v := by
  have e1 : ExteriorAlgebra.ι R u * ExteriorAlgebra.ι R u = 0 := ExteriorAlgebra.ι_sq_zero u
  have e2 : ExteriorAlgebra.ι R v * ExteriorAlgebra.ι R v = 0 := ExteriorAlgebra.ι_sq_zero v
  have e3 : ExteriorAlgebra.ι R v * ExteriorAlgebra.ι R u
      = -(ExteriorAlgebra.ι R u * ExteriorAlgebra.ι R v) :=
    eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap v u)
  rw [map_mul, ExteriorAlgebra.map_apply_ι, ExteriorAlgebra.map_apply_ι, hu, hv]
  simp only [map_add, map_smul, add_mul, mul_add, smul_mul_smul_comm, e1, e2, e3, smul_zero,
    zero_add, add_zero, smul_neg]
  rw [add_comm, ← sub_eq_add_neg, ← sub_smul, h, one_smul]

end QOU.Nuclear.CellClosingGroup
