import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# A map of determinant one fixes the product of the two vectors it mixes

`pair_fixed`: in the exterior algebra of a module, the product `u v` is fixed by every linear map that
mixes `u` with `v` by coefficients of determinant one. The other vectors of the module play no part.

Use: `def:closes-only-on-zero-weight`. Spin rotations alone mix `p↑` with `p↓`, so they fix the state
of that pair, while all maps of determinant one on the four spin-isospin states fix only the empty
and the complete cell (`QOU/Nuclear/QuartetCellInvariant.lean`).
-/

set_option autoImplicit false

namespace BraidKnotOctonion.ExteriorPair

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- **Two states mixed by a map of determinant one.** If `f` sends `u` to `a u + b v` and `v` to
`c u + d v` with `a d - b c = 1`, the product `u v` in the exterior algebra is fixed. -/
theorem pair_fixed (f : M →ₗ[R] M) {u v : M} {a b c d : R} (hu : f u = a • u + b • v)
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

end BraidKnotOctonion.ExteriorPair
