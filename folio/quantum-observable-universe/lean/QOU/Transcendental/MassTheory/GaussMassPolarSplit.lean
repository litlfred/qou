import QOU.Transcendental.MassTheory.GaussMassPolarSplit.RadialMassEq

/-!
# The Gaussian mass splits as angle × radius: `4πt = 2π · 2t`

Bean `qou-l4t2`. Exploration of the conjecture (Carl, 2026-12-04; **not adopted**) that the
`4π` of the leading heat coefficient `a₀ = 1/(4π)` is the photon's `U(1)` orbit volume `2π`
times a heat factor `2t`.

This file proves only the mathematical half: in polar coordinates the Gaussian mass
`M(t) = ∫_{ℝ²} exp(−|z|²/(4t))` factors as

  `M(t) = (∫_{−π}^{π} dθ) · (∫_0^∞ r exp(−r²/(4t)) dr) = 2π · 2t`.

* `gaussMass_polar`: `M(t) = ∫_{(0,∞)×(−π,π)} r exp(−r²/(4t))` (Mathlib's
  `integral_comp_polarCoord_symm`).
* `gaussMass_angle_radius`: the integral factors as (angle length) × (radial integral).
* `angleLength_eq`: the angle factor is `2π`, the Haar length of the circle `ℝ/2πℤ`.
* `radialMass_eq`: the radial factor is `2t`, **derived** from `M(t) = 4πt`
  (`HeatKernelLeadingCoeffGaussian.gaussMass_eq`) by dividing out `2π`.

That the angle circle *is* the photon's `U(1)` gauge orbit is the conjecture; nothing here
asserts it, and nothing links it to `μ₁` (that would need Φ, the owner-gated 08a2 step).

The earlier steps of this file are a chain of modules under `GaussMassPolarSplit/`, one
archimedean step each (issue #12834).

Archimedean step: T3 gaussMass_split
-/
set_option autoImplicit false

namespace QOU.Archimedean
namespace GaussMassPolarSplit

open Real MeasureTheory Set
open HeatKernelLeadingCoeffGaussian

/-- **`4πt = 2π · 2t`** as a factorisation of the Gaussian mass, angle first. -/
theorem gaussMass_split (t : ℝ) (ht : 0 < t) :
    gaussMass t = angleLength * radialMass t ∧ angleLength = 2 * π ∧ radialMass t = 2 * t :=
  ⟨by rw [gaussMass_angle_radius]; ring, angleLength_eq, radialMass_eq t ht⟩

end GaussMassPolarSplit
end QOU.Archimedean
