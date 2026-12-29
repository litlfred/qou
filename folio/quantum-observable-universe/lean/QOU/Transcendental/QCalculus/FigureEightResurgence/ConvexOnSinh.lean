import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# `sinh` is convex on `[0, ∞)`

One step of the chain in `FigureEightResurgence.lean`.

Its second derivative is `sinh`.

Archimedean step: T2 convexOn_sinh
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `sinh` is convex on `[0, ∞)`. -/
theorem convexOn_sinh : ConvexOn ℝ (Ici 0) Real.sinh := by
  refine convexOn_of_deriv2_nonneg (convex_Ici 0) Real.continuous_sinh.continuousOn
    (by fun_prop) (by simp only [Real.deriv_sinh]; fun_prop) fun x hx => ?_
  rw [interior_Ici] at hx
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id, Real.deriv_sinh, Real.deriv_cosh]
  exact (Real.sinh_pos_iff.2 hx).le

end QOU.QCalculus.FigureEightResurgence
