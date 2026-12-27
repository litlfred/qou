import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.PeriodPolynomial

/-!
# McSpirit–Rolen, Theorem 1.5: operations on Borel–Laplace sums: `coeff_borel_one'`

A step of `BorelSlash`.

Archimedean step: T2 coeff_borel_one'
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The coefficients of the Borel transform with shift `1`. -/
theorem coeff_borel_one' (φ : PowerSeries ℂ) (n : ℕ) :
    PowerSeries.coeff n (borel 1 φ) = PowerSeries.coeff n φ / n.factorial := by
  rw [borel, PowerSeries.coeff_mk, Gamma_nat_eq_factorial]

end QOU.MassTheory.McSpiritRolenModularResurgence
