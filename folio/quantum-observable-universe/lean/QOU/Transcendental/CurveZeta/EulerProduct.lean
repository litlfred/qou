import QOU.MathlibExt.CurveZeta.Main
import Mathlib.RingTheory.PowerSeries.PiTopology

/-!
# The Euler product of the zeta function of a function field

`Z = ∏_P (1 - X ^ deg P)⁻¹`, convergent coefficientwise (the product topology on power series).
Split from `QOU.MathlibExt.CurveZeta` because a convergent product is topology: it lives behind
the transcendental boundary.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Finset PowerSeries IsDedekindDomain Polynomial

namespace RiemannRoch

section finite

variable {P : Type*} {deg : P → ℕ}
variable (hpos : ∀ p, 0 < deg p) (hfin : ∀ n, {p | deg p = n}.Finite)

open scoped PowerSeries.WithPiTopology in
include hpos hfin in
/-- **The Euler product**: `Z = ∏ p, (1 - X ^ deg p)⁻¹`, coefficientwise convergent. -/
theorem hasProd_zetaSeries [DecidableEq P] : HasProd (fun p => eulerFactor (deg p)) (zetaSeries deg) := by
  unfold HasProd
  rw [PowerSeries.WithPiTopology.tendsto_iff_coeff_tendsto]
  intro n
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [Filter.eventually_ge_atTop (finite_deg_le hfin n).toFinset] with s hs
  rw [prod_congr rfl fun p _ => eulerFactor_eq (hpos p), zetaSeries, coeff_mk,
    coeff_prod_geomSeries hpos fun p hp => hs (by simpa using hp)]

end finite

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
