/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.MultiAnalyticPow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_det`

Analyticity of matrices of functions.

Archimedean step: T3 `ana_det`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ana_det {k : ℕ} {v : E → Fin k → Fin k → ℂ} {x : E} (h : ∀ i j, MultiAnalytic (fun y => v y i j) x) : MultiAnalytic (fun y => detForm ℂ k (v y)) x := by
  obtain ⟨c, hc⟩ := detForm_eq_sum ℂ k
  simp only [hc]
  exact MultiAnalytic.sum _ fun r _ => (MultiAnalytic.const _).mul (MultiAnalytic.prod _ fun j _ => h _ _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
