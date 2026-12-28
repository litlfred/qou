import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs

/-!
# The third saddle point: definition

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex

/-- The function on the right half plane that belongs to the third saddle point, with exponent `w = is`: here the two quadrants
have the same function. -/
noncomputable def secT (G' : ℂ → ℂ → ℂ) (w τ : ℂ) : ℂ := -st G' 1 (FigureEightResurgence.csq τ) * exp (w / τ)

end QOU.QCalculus.FiveTwoResurgence
