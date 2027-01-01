import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# `FigureEightResurgence`: the two Stokes series

The overview is in `FigureEightResurgence.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

noncomputable section

/-- The solution `B(x) + (E₁/2 − 1) A(x)` at `x = q⁻¹`, the neighbour of `gW`. -/
def gWm (q : ℂ) : ℂ := gB q q⁻¹ + (E1 q / 2 - 1) * gA q q⁻¹

/-- The Stokes series `1 − 8q − 9q² + 18q³ + 46q⁴ + …` of the figure-eight knot with itself. -/
def stDiag (q : ℂ) : ℂ := 2 * (gA q 1 * gW q)

/-- The Stokes series `9q + 3q² − 39q³ − 69q⁴ + …` of the figure-eight knot with its mirror image. -/
def stOff (q : ℂ) : ℂ := -(gA q 1 * gWm q + gA q q⁻¹ * gW q) - stDiag q

end

end QOU.QCalculus.FigureEightResurgence
