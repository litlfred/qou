import QOU.Transcendental.MathlibExt.FaddeevStateEquation
import MathlibExt.StripRecursion

/-!
# `FaddeevStateExtension`: definitions

The overview is in `FaddeevStateExtension.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

noncomputable section

/-- The abscissae of the lines that compute the state integral at `(ζ, b)`. -/
def Admissible (h : ℝ) (b ζ : ℂ) : Prop :=
  h < 0 ∧ -b.re < h ∧ -b⁻¹.re < h ∧ |ζ.re| < (b + b⁻¹).re / 2 - h

/-- The half width of the largest strip. -/
def stripWidth (b : ℂ) : ℝ := (b + b⁻¹).re / 2 + min b.re b⁻¹.re

/-- An admissible abscissa. -/
def pickLine (b ζ : ℂ) : ℝ := -((max 0 (|ζ.re| - (b + b⁻¹).re / 2) + min b.re b⁻¹.re) / 2)

/-- The state integral on the largest strip. -/
def stateWide (ζ b : ℂ) : ℂ := stateStrip (pickLine b ζ) b ζ

end

end Complex.Faddeev
