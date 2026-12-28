import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs

/-!
# The three series on each side, definitions

One step of `PowerStateIntegral.lean`.

The coefficients of the bilinear expression for the state integral. For `a = 2` and `a = 1` they are the values of the series of `QCalculus.FiveTwoStokesQSeries`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

noncomputable section

/-- `a/2 + c − 3 ∑ qʲ/(1 − qʲ)`. -/
def serShift (a : ℕ) (c q : ℂ) : ℂ := a / 2 + c - 3 * lamOneInf q

/-- The first series: `resSer` differentiated once, with its constant. -/
def serOne (a : ℕ) (c q X : ℂ) : ℂ := jetOne a q X + serShift a c q * jetZero a q X

/-- The second series: `resSer` differentiated twice, with its constants. -/
def serTwo (a : ℕ) (c q X : ℂ) : ℂ :=
  2 * jetTwo a q X + 2 * serShift a c q * jetOne a q X +
    (serShift a c q ^ 2 - 3 * lamTwoInf q - a / 12 * (1 - 24 * lamTwoInf q)) * jetZero a q X

end

end Complex.Faddeev
