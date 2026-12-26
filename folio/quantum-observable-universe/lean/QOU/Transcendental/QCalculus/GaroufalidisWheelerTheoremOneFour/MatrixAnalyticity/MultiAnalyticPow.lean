/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.InversionCocycle.ContCocycleSInvEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.pow`

Analyticity of matrices of functions.

Archimedean step: T3 `MultiAnalytic.pow`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem MultiAnalytic.pow {f : E → ℂ} {x : E} (h : MultiAnalytic f x) (k : ℕ) : MultiAnalytic (fun y => f y ^ k) x := by
  simpa using MultiAnalytic.prod (Finset.range k) (F := fun _ => f) fun _ _ => h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
