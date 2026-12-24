/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSumAnalytic.AnE

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_param`

The residue series is analytic off the hyperplanes.

Archimedean step: T3 `an_param`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_param (p : StateParam ι) : AnalyticAt ℂ (fun p : StateParam ι => p.1.1) p ∧ AnalyticAt ℂ (fun p : StateParam ι => p.2) p ∧
    (∀ i, AnalyticAt ℂ (fun p : StateParam ι => p.1.2.1 i) p) ∧ (∀ i, AnalyticAt ℂ (fun p : StateParam ι => p.1.2.2 i) p) :=
  ⟨analyticAt_fst.comp analyticAt_fst, analyticAt_snd, fun i => ((coordA i).analyticAt _).comp analyticAt_fst,
    fun i => ((coordB i).analyticAt _).comp analyticAt_fst⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
