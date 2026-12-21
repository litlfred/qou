import QOU.Transcendental.Nuclear.BondScaleUniversality.TraceOnlyOfScalesEqual
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith

/-!
# `BondScaleUniversality`, step 3 of 3: `no_trace_function_of_distinct_scales`

Split from `QOU.Transcendental.Nuclear.BondScaleUniversality` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_trace_function_of_distinct_scales
-/


namespace QOU.Nuclear.BondScaleUniversality

open Real


/-- **A distinct bond scale breaks trace-only dependence.** If `a ≠ b`, no
function of the product reproduces `a·log x + b·log y`. -/
theorem no_trace_function_of_distinct_scales (a b : ℝ) (hab : a ≠ b) :
    ¬ ∃ G : ℝ → ℝ, ∀ x y : ℝ, 0 < x → 0 < y →
        a * Real.log x + b * Real.log y = G (x * y) := by
  rintro ⟨G, hG⟩
  exact hab (scales_equal_of_trace_only a b G hG)


end QOU.Nuclear.BondScaleUniversality
