import QOU.Transcendental.Nuclear.BondScaleUniversality
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith

/-!
# `BondScaleUniversality`, step 2 of 3: `trace_only_of_scales_equal`

Split from `QOU.Transcendental.Nuclear.BondScaleUniversality` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 trace_only_of_scales_equal
-/


namespace QOU.Nuclear.BondScaleUniversality

open Real


/-- **The converse direction holds:** one common scale is trace-only. With
`a = b = c`, the energy `c·log x + c·log y` is `c·log(x·y)`. So the condition
is exactly "one scale", not stronger. -/
theorem trace_only_of_scales_equal (c x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    c * Real.log x + c * Real.log y = c * Real.log (x * y) := by
  rw [Real.log_mul (ne_of_gt hx) (ne_of_gt hy)]
  ring


end QOU.Nuclear.BondScaleUniversality
