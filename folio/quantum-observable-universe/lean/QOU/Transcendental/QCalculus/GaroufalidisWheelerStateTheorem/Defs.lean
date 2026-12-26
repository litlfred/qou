import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries
import QOU.Transcendental.MathlibExt.LatticeRecursion
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.MonodromyTheorem
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `GaroufalidisWheelerStateTheorem`: definitions

The overview is in `GaroufalidisWheelerStateTheorem.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

noncomputable section

/-- The points `b` of the unit circle at which the decay is fast enough. -/
def NearI (b : ℂ) : Prop := 0 < b.re ∧ 0 < b.im ∧ b.re ^ 2 + b.im ^ 2 = 1 ∧ 2 / 5 < b.re * b.im

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
