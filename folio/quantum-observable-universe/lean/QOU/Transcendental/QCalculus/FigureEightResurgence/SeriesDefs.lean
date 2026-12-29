import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Analysis.Complex.Basic
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# Integer power series as complex power series

One step of the chain in `FigureEightResurgence.lean`.



Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The map from integer power series to complex power series. -/
noncomputable def toC : PowerSeries ℤ →+* PowerSeries ℂ := PowerSeries.map (Int.castRingHom ℂ)


end QOU.QCalculus.FigureEightResurgence
