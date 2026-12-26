import QOU.Transcendental.MathlibExt.MobiusEnergy.EnergyCompMobius
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveFourLeEnergy
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveEnergyEqFourIff
import QOU.Transcendental.MathlibExt.MobiusEnergy.OpenEnergyCompInversion
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopFourLeLoopEnergy
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsLoopIsRoundCircleOfLoopEnergyEqFour
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopEnergyRoundCircle

/-!
# The Möbius energy of closed curves

* `MobiusEnergy.energy_comp_mobius`: invariance under Möbius maps defined on the curve.
* `MobiusEnergy.openEnergy_comp_inversion`: the energy drops by `4` when a point of the curve goes to infinity.
* `MobiusEnergy.IsClosedCurve.energy_eq`: the cosine formula.
* `MobiusEnergy.IsClosedCurve.four_le_energy`, `.energy_eq_four_iff`: the energy is at least `4`, with equality exactly
  for round circles.
* `MobiusEnergy.IsLoop.four_le_loopEnergy`, `.isRoundCircle_of_loopEnergy_eq_four`, `MobiusEnergy.loopEnergy_roundCircle`:
  the same for every rectifiable loop, with no smoothness.

The definitions and the plans of the proofs are in `MobiusEnergy.Defs` and `MobiusEnergy.LoopDefs`.

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2; [bryson-freedman-he-wang1993] Theorem A
-/
