import QOU.Transcendental.Observations.CoulombDipoleResolvent.PairingPower

/-!
# The Coulomb dipole resolvent: `pairing`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 pairing
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The matrix element between `r^{ν−1} e^{−p′r}` and `χ`, as one integral over `s`. -/
theorem pairing {ν β κ t p' : ℝ} (hν : 0 < ν) (hκ : 0 < κ) (ht : |t| < 1) (hβ : β < ν) (hp : 0 < p') :
    ∫ r in Ioi (0:ℝ), r ^ (ν - 1) * exp (-(p' * r)) * chi ν β κ t r
      = Gamma (2 * ν) * ∫ s in (0:ℝ)..1, wt ν β t s / (p' + lam κ t s) ^ (2 * ν) := by
  simpa only [two_mul] using pairing_power (ν := ν) (μ := ν) (by linarith) hκ ht hβ hp

end QOU.Observations.CoulombDipoleResolvent
