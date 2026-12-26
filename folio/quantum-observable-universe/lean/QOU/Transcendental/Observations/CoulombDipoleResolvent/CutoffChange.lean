import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffSeries
import QOU.Transcendental.Observations.CoulombDipoleResolvent.EnergyChange

/-!
# The Coulomb dipole resolvent: `cutoff_cov`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 cutoff_cov
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The change of variable `k = p²(1/y² − 1)` from the photon energy to `y`. -/
theorem cutoff_cov {p ε : ℝ} (hp : 0 < p) (hε : 0 < ε) (hε1 : ε < 1) :
    p * ∫ k in (0:ℝ)..p ^ 2 * (1 / ε ^ 2 - 1),
        (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k)))
      = ∫ y in ε..1, HH p y :=
  energy_cov (1 / (4 * p ^ 3)) (matS p) hp hε hε1

end QOU.Observations.CoulombDipoleResolvent
