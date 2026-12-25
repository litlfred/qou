/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.PoleResidueAn

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_seriesTau`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `an_seriesTau`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_seriesTau (p : StateParam ι) (j : ι) : AnalyticAt ℂ (fun p => seriesTau p j) p := by
  obtain ⟨a1, a2, a3, a4⟩ := an_param p
  exact (an_e a1).prod ((analyticAt_pi_iff.2 fun i => an_e ((an_polePoint p j).add (a3 i))).prod
    ((analyticAt_pi_iff.2 fun i => an_e ((an_polePoint p j).add (a4 i))).prod (an_e a2)))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
