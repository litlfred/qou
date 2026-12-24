/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroRatValue

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_e`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_e`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_e (c d x : ℂ) (hd : d ≠ 0) : AnalyticAt ℂ (fun y => e ((y + c) / d)) x :=
  an_e ((analyticAt_id.add analyticAt_const).div analyticAt_const hd)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
