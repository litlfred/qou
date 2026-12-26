import QOU.Transcendental.Observations.DipoleWeakResolvent.Chart

/-!
# DipoleWeakResolvent: `resS_eq`

One archimedean statement of `QOU.Transcendental.Observations.DipoleWeakResolvent`.

Archimedean step: T2 resS_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

variable {p κ : ℝ}

theorem resS_eq (r : ℝ) : resS p κ r
    = (1 - tS p κ) ^ 4 / (2 * κ) * (r ^ 2 * moment 2 (p / κ) κ (tS p κ) 0 r) := by
  rw [resS, chi, Real.rpow_two]

end QOU.Transcendental.Observations.DipoleWeakResolvent
