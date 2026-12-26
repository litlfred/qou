/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.AnParam

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_polePoint`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `an_polePoint`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_polePoint (p : StateParam ι) (j : ι) : AnalyticAt ℂ (fun p : StateParam ι => polePoint p.1.2.2 p.2 j) p :=
  (analyticAt_const.add (an_param p).2.1).sub ((an_param p).2.2.2 j)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
