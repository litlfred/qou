/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnaProdMatrix

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `an_z`

Analyticity of matrices of functions.

Archimedean step: T3 `an_z`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- the space of points `(z, p, τ)` -/
abbrev PointSpace (n : ℕ) := ℂ × Param n × ℂ

theorem an_z (x : PointSpace n) : AnalyticAt ℂ (fun x : PointSpace n => x.1) x := analyticAt_fst

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
