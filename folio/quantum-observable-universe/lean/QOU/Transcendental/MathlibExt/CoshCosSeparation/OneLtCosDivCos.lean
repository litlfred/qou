import QOU.Transcendental.MathlibExt.CoshCosSeparation
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `CoshCosSeparation`, step 2 of 5: `one_lt_cos_div_cos`

Split from `QOU.Transcendental.MathlibExt.CoshCosSeparation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_lt_cos_div_cos
-/


namespace MathlibExt

open Real


/-- A ratio of `cos` at increasing arguments in `[0, π/2)` is above `1`.

The hypothesis `b < π/2` is what keeps the denominator positive; past `π/2` the ratio
changes sign and the statement is not the interesting one. -/
theorem one_lt_cos_div_cos {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b < π / 2) :
    1 < Real.cos a / Real.cos b := by
  have hpi : 0 < π := Real.pi_pos
  have hcosb : 0 < Real.cos b :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, hb⟩
  rw [lt_div_iff₀ hcosb, one_mul]
  exact Real.cos_lt_cos_of_nonneg_of_le_pi ha (by linarith) hab


end MathlibExt
