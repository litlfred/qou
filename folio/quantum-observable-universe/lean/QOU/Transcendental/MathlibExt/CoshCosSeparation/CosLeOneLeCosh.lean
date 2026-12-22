import QOU.Transcendental.MathlibExt.CoshCosSeparation.CoshDivLtOneLtCosDivScaled
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `CoshCosSeparation`, step 5 of 5: `cos_le_one_le_cosh`

Split from `QOU.Transcendental.MathlibExt.CoshCosSeparation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_le_one_le_cosh
-/


namespace MathlibExt

open Real


/-- `cos x ≤ 1 ≤ cosh x`, the sign asymmetry the separation rests on: the quadratic
term enters `cosh` with `+` and `cos` with `−`, so `1` always sits between them. -/
theorem cos_le_one_le_cosh (x : ℝ) : Real.cos x ≤ 1 ∧ 1 ≤ Real.cosh x :=
  ⟨Real.cos_le_one x, Real.one_le_cosh x⟩


end MathlibExt
