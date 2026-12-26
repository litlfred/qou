import QOU.MathlibExt.CurveRH.LocalZeta
import QOU.Transcendental.BringsSurface.WeilZeta

/-!
# The Weil datum of a genus-4 function field

`IsZetaOf.isWeilZeta`: if the Riemann hypothesis `|α_i|² = q` holds for `F`, then its local zeta
function `Z` is a Weil datum (`IsWeilZeta Z`, whose Castelnuovo–Severi field is stated with the
norm `‖α_i‖² ≤ q`). The only step here is `‖z‖² = |z|²`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial QOU.AlgebraicSubstrate

namespace RiemannRoch

variable {k : Type*} [Field k] [Finite k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F] {Z : LocalQZetaFunction}

/-- **The Weil datum** of a function field satisfying the Riemann hypothesis. -/
theorem IsZetaOf.isWeilZeta (hZ : IsZetaOf k F Z) (h : CurveRH k F) : IsWeilZeta Z where
  functional_equation := hZ.functional_equation
  castelnuovo_severi i := by
    rw [← Complex.normSq_eq_norm_sq, hZ.normSq_eigenvalues h i]

end RiemannRoch
