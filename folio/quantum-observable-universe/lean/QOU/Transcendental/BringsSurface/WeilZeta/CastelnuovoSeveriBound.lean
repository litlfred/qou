import QOU.Transcendental.BringsSurface.WeilZeta.EigenvalueFunctionalEquation

/-!
# `WeilZeta`, step 2 of 6: `castelnuovo_severi_bound`

Split from `QOU.Transcendental.BringsSurface.WeilZeta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WeilZeta.lean`.

Archimedean step: T3 castelnuovo_severi_bound
-/

set_option autoImplicit false
namespace QOU.AlgebraicSubstrate

/-- The Castelnuovo–Severi inequality on B × B bounds the
    self-intersection of the correspondence, yielding
    |αᵢ|² ≤ q for all i. -/
theorem castelnuovo_severi_bound
    (Z : LocalQZetaFunction) [IsWeilZeta Z] (i : Fin 8) :
    ‖Z.eigenvalues i‖ ^ 2 ≤ Z.q :=
  IsWeilZeta.castelnuovo_severi i

end QOU.AlgebraicSubstrate
