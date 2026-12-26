/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnShiftB

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_invertPoint`

Analyticity of matrices of functions.

Archimedean step: T3 `an_invertPoint`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- the inversion of the space of points -/
noncomputable def invertPoint (x : PointSpace n) : PointSpace n := (x.1 / x.2.2, x.2.2⁻¹ • x.2.1, -1 / x.2.2)

theorem an_invertPoint {x : PointSpace n} (h : x.2.2 ≠ 0) : AnalyticAt ℂ invertPoint x :=
  ((an_z x).div (an_t x) h).prod ((((an_t x).inv h).smul (analyticAt_fst.comp analyticAt_snd)).prod (analyticAt_const.div (an_t x) h))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
