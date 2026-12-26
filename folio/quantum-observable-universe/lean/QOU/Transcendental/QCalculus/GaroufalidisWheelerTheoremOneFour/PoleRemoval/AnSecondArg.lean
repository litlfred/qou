/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFunction.StateIntegralAna
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesPoles.QhContPole

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_secondArg`

The product that removes the first poles in `z`.

Archimedean step: T3 `an_secondArg`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_secondArg (p : StateParam ι) : AnalyticAt ℂ (secondArg : StateParam ι → ℂ) p := by
  obtain ⟨a1, a2, a3, a4⟩ := an_param p
  exact a1.add (Finset.analyticAt_fun_sum _ fun i _ => (a3 i).sub (a4 i))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
