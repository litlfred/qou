/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroRatMatrix

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_poleResidue_z`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `an_poleResidue_z`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem an_poleResidue_z (A B : Fin (n + 1) → ℂ) {τ : ℂ} (hτ : τ ≠ 0) (x : ℂ) (j : Fin (n + 1)) : AnalyticAt ℂ (fun y => poleResidue y A B τ j) x := by
  unfold poleResidue
  exact (analyticAt_const.mul (an_e ((analyticAt_const.mul analyticAt_id).div analyticAt_const hτ))).mul analyticAt_const

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
