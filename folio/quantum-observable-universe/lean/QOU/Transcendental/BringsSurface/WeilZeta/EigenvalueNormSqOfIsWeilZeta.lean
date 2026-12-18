import QOU.Transcendental.BringsSurface.WeilZeta.EigenvalueNormSq

/-!
# `WeilZeta`, step 4 of 6: `eigenvalue_norm_sq_of_isWeilZeta`

Split from `QOU.Transcendental.BringsSurface.WeilZeta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WeilZeta.lean`.

Archimedean step: T1 eigenvalue_norm_sq_of_isWeilZeta
-/

set_option autoImplicit false
namespace QOU.AlgebraicSubstrate

/-- Direct `[IsWeilZeta Z]` corollary (`qou-ahss`): every eigenvalue satisfies
    `‖Z.eigenvalues i‖ ^ 2 = Z.q` without passing separate `h_cs` / `h_fe` witnesses. -/
theorem eigenvalue_norm_sq_of_isWeilZeta
    (Z : LocalQZetaFunction) [IsWeilZeta Z] (i : Fin 8) :
    ‖Z.eigenvalues i‖ ^ 2 = Z.q :=
  eigenvalue_norm_sq Z i (castelnuovo_severi_bound Z i) (eigenvalue_functional_equation Z i)

end QOU.AlgebraicSubstrate
