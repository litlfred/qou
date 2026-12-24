import QOU.Transcendental.MathlibExt.FaddeevStateExtension
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction
import QOU.Transcendental.MathlibExt.QGamma.DifferentiablePochInf

/-!
# `GaroufalidisWheelerStatePole`: definitions

The overview is in `GaroufalidisWheelerStatePole.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

noncomputable section

/-- The affine function `Λ(z, τ)`. -/
def lam (z τ : ℂ) : ℂ := (E1 (e τ) - τ⁻¹ * E1 (e (-1 / τ))) / 2 - z / τ

/-- The residue factor `κ(b)`. -/
def kap (b : ℂ) : ℂ := I * extension b b ^ 2 / b

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
