import QOU.Transcendental.MathlibExt.CoshCosSeparation.OneLtCosDivCos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `CoshCosSeparation`, step 3 of 5: `cosh_div_lt_one_lt_cos_div`

Split from `QOU.Transcendental.MathlibExt.CoshCosSeparation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cosh_div_lt_one_lt_cos_div
-/


namespace MathlibExt

open Real


/-- **The separation.** For any two arguments strictly inside `(0, π/2)`, the
hyperbolic ratio is below `1` and the trigonometric ratio is above it.

This is the statement that refutes reading a sub-percent residual as "the cosh-vs-cos
discrepancy": the two forms are not near each other, they are on opposite sides of
`1`, uniformly in the parameter. -/
theorem cosh_div_lt_one_lt_cos_div {a b : ℝ} (ha : 0 < a) (hab : a < b) (hb : b < π / 2) :
    Real.cosh a / Real.cosh b < 1 ∧ 1 < Real.cos a / Real.cos b := by
  refine ⟨cosh_div_cosh_lt_one ?_, one_lt_cos_div_cos ha.le hab hb⟩
  rw [abs_of_pos ha, abs_of_pos (ha.trans hab)]
  exact hab


end MathlibExt
