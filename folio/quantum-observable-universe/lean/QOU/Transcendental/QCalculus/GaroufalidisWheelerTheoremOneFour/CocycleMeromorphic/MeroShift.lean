/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.InvScalarMero

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_shift`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_shift`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_shift {f : ℂ → ℂ} {x c d : ℂ} (hd : d ≠ 0) (h : MeromorphicAt f ((x + c) / d)) : MeromorphicAt (fun y => f ((y + c) / d)) x :=
  MeromorphicAt.comp_analyticAt (f := f) (g := fun y => (y + c) / d) h ((analyticAt_id.add analyticAt_const).div analyticAt_const hd)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
