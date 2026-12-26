/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnZ

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_t`

Analyticity of matrices of functions.

Archimedean step: T3 `an_t`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem an_t (x : PointSpace n) : AnalyticAt ℂ (fun x : PointSpace n => x.2.2) x := analyticAt_snd.comp analyticAt_snd

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
