/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesDuality.GenericParamFw

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `GenericParam.gw`

Duality of the `q`-hypergeometric series and the dual series.

Archimedean step: T3 `GenericParam.gw`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

variable {a b : ι → ℂ} {q : ℂ}

theorem GenericParam.gw (h : GenericParam a b q) (j : ι) (t : ℂ) : SeriesOK (dualNodeParam a b q j t) := by
  refine ⟨h.q0, h.q1, fun i l hl => ?_⟩
  simp only [QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.dualNodeParam] at hl
  have := h.b0 i
  have := h.d j i (l + 1) 0 (by field_simp at hl; rw [pow_zero, mul_one, ← hl, pow_succ]; ring)
  omega

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
