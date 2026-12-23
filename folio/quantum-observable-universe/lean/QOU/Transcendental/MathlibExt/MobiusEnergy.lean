import QOU.Transcendental.MathlibExt.MobiusEnergy.EnergyCompMobius
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveFourLeEnergy
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveEnergyEqFourIff
import QOU.Transcendental.MathlibExt.MobiusEnergy.OpenEnergyCompInversion

/-!
# The Möbius energy of closed curves

* `MobiusEnergy.energy_comp_mobius`: invariance under Möbius maps defined on the curve.
* `MobiusEnergy.openEnergy_comp_inversion`: the energy drops by `4` when a point of the curve goes to infinity.
* `MobiusEnergy.IsClosedCurve.energy_eq`: the cosine formula.
* `MobiusEnergy.IsClosedCurve.four_le_energy`, `.energy_eq_four_iff`: the energy is at least `4`, with equality exactly
  for round circles.

The definitions and the plan of the proof are in `MobiusEnergy.Defs`.

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/
