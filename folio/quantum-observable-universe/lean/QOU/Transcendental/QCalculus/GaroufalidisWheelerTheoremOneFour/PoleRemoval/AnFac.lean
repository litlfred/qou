/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleRemoval.AnSecondArg

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_fac`

The product that removes the first poles in `z`.

Archimedean step: T3 `an_fac`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem an_fac (p : StateParam ι) (hτ : p.2 ≠ 0) (k : ℕ) : AnalyticAt ℂ (fun p : StateParam ι => 1 - e (p.1.1 + k * p.2)) p ∧ AnalyticAt ℂ (fun p : StateParam ι => 1 - e ((secondArg p - k) / p.2)) p ∧
    AnalyticAt ℂ (fun p : StateParam ι => 1 - e ((p.1.1 + k) / p.2)) p ∧ AnalyticAt ℂ (fun p : StateParam ι => 1 - e (secondArg p - k * p.2)) p := by
  obtain ⟨a1, a2, a3, a4⟩ := an_param p
  exact ⟨analyticAt_const.sub (an_e (a1.add (analyticAt_const.mul a2))), analyticAt_const.sub (an_e (((an_secondArg p).sub analyticAt_const).div a2 hτ)),
    analyticAt_const.sub (an_e ((a1.add analyticAt_const).div a2 hτ)), analyticAt_const.sub (an_e ((an_secondArg p).sub (analyticAt_const.mul a2)))⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
