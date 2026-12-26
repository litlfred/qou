/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.SeriesOneOk

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_e`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `an_e`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_e {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {f : E → ℂ} {x : E} (h : AnalyticAt ℂ f x) : AnalyticAt ℂ (fun y => e (f y)) x :=
  (analyticAt_e _).comp_of_eq h rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
