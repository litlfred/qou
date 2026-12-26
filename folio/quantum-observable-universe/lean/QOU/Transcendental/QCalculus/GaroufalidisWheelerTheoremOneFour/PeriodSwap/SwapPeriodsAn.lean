/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PeriodSwap.OffTruePolesEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `swapPeriods_an`

Exchange of the periods, and the continuation to the lower half plane.

Archimedean step: T3 `swapPeriods_an`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem swapPeriods_an {p : StateParam ι} (hτ : p.2 ≠ 0) : AnalyticAt ℂ (swapPeriods : StateParam ι → StateParam ι) p := by
  obtain ⟨a1, a2, a3, a4⟩ := an_param p
  exact ((a1.div a2 hτ).prod ((analyticAt_pi_iff.2 fun i => (a3 i).div a2 hτ).prod (analyticAt_pi_iff.2 fun i => (a4 i).div a2 hτ))).prod (a2.inv hτ)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
