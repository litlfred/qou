/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.AnSeriesTau

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_seriesOne`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `an_seriesOne`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_seriesOne {p : StateParam ι} (hτ0 : p.2 ≠ 0) (j : ι) : AnalyticAt ℂ (fun p => seriesOne p j) p := by
  obtain ⟨a1, a2, a3, a4⟩ := an_param p
  exact (an_e ((a1.add (Finset.analyticAt_fun_sum _ fun i _ => (a3 i).sub (a4 i))).div a2 hτ0)).prod
    ((analyticAt_pi_iff.2 fun i => an_e (((an_polePoint p j).add (a3 i)).div a2 hτ0).neg).prod
    ((analyticAt_pi_iff.2 fun i => an_e (((an_polePoint p j).add (a4 i)).div a2 hτ0).neg).prod (an_e (analyticAt_const.div a2 hτ0))))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
