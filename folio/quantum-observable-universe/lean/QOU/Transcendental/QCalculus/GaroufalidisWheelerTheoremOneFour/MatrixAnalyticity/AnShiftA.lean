/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnBe

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_shiftA`

Analyticity of matrices of functions.

Archimedean step: T3 `an_shiftA`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem an_shiftA (i : Fin (n + 1)) (x : PointSpace n) : AnalyticAt ℂ (fun x : PointSpace n => shiftA x.2.1 i) x := (an_al i x).sub analyticAt_const

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
