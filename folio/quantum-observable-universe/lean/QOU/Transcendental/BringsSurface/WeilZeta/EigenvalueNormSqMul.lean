import QOU.Transcendental.BringsSurface.WeilZeta.EigenvalueNormSqOfIsWeilZeta

/-!
# `WeilZeta`, step 5 of 6: `eigenvalue_norm_sq_mul`

Split from `QOU.Transcendental.BringsSurface.WeilZeta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WeilZeta.lean`.

Archimedean step: T1 eigenvalue_norm_sq_mul
-/

set_option autoImplicit false
namespace QOU.AlgebraicSubstrate

/-- Under `[IsWeilZeta Z]` (`qou-ahss`), the product of the squared norms of any two
    eigenvalues equals `Z.q ^ 2`. -/
theorem eigenvalue_norm_sq_mul
    (Z : LocalQZetaFunction) [IsWeilZeta Z] (i j : Fin 8) :
    ‖Z.eigenvalues i * Z.eigenvalues j‖ ^ 2 = Z.q ^ 2 := by
  rw [norm_mul, mul_pow, eigenvalue_norm_sq_of_isWeilZeta Z i,
    eigenvalue_norm_sq_of_isWeilZeta Z j, sq]

end QOU.AlgebraicSubstrate
