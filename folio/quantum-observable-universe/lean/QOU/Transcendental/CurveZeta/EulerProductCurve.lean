import QOU.MathlibExt.CurveZeta.Main
import QOU.Transcendental.CurveZeta.EulerProduct

/-!
# The Euler product of the zeta function of a function field

`Z = ∏_P (1 - X ^ deg P)⁻¹` over the places of `F`, convergent coefficientwise: the weighted
Euler product of `QOU.Transcendental.CurveZeta.EulerProduct` with `deg` the degree of a place.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

section curve

variable (k : Type*) [Field k] [Finite k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

open scoped PowerSeries.WithPiTopology in
/-- **The Euler product** `Z = ∏_P (1 - X ^ deg P)⁻¹`. -/
theorem hasProd_curveZeta [DecidableEq (HeightOneSpectrum (chart₁ k F))]
    [DecidableEq (HeightOneSpectrum (chart₂ k F))] :
    HasProd (fun P => eulerFactor (placeDeg k (chart₁ k F) (chart₂ k F) P)) (curveZeta k F) :=
  hasProd_zetaSeries (placeDeg_pos k) (finite_places k F)

end curve

end RiemannRoch
