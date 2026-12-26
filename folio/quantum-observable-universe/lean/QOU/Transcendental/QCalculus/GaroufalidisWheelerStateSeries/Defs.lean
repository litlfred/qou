import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole

/-!
# `GaroufalidisWheelerStateSeries`: definitions

The overview is in `GaroufalidisWheelerStateSeries.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

noncomputable section

/-- The residue series, with the constant term written as the residue at `w = 0`. -/
def residueSeries (ζ b : ℂ) : ℂ :=
  kap b * (gA (e (-1 / b ^ 2)) (e (-(ζ / b))) * gB (e (b ^ 2)) (e (-(ζ * b))) -
    (b ^ 2)⁻¹ * (gB (e (-1 / b ^ 2)) (e (-(ζ / b))) * gA (e (b ^ 2)) (e (-(ζ * b))))) +
  2 * Real.pi * deriv (stateNumer b ζ) 0 *
    (gA (e (-1 / b ^ 2)) (e (-(ζ / b))) * gA (e (b ^ 2)) (e (-(ζ * b))))

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
