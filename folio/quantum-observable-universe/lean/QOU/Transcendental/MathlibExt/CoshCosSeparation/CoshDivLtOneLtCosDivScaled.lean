import QOU.Transcendental.MathlibExt.CoshCosSeparation.CoshDivLtOneLtCosDiv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `CoshCosSeparation`, step 4 of 5: `cosh_div_lt_one_lt_cos_div_scaled`

Split from `QOU.Transcendental.MathlibExt.CoshCosSeparation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cosh_div_lt_one_lt_cos_div_scaled
-/


namespace MathlibExt

open Real


/-- The scaled form, as the cheat sheet uses it: with integer channel indices `p < r`
and a positive substrate parameter `η` small enough that `r·η` stays inside `(0, π/2)`,
the two candidate readings of the same ratio bracket `1`. -/
theorem cosh_div_lt_one_lt_cos_div_scaled {p r η : ℝ}
    (hη : 0 < η) (hp : 0 < p) (hpr : p < r) (hr : r * η < π / 2) :
    Real.cosh (p * η) / Real.cosh (r * η) < 1
      ∧ 1 < Real.cos (p * η) / Real.cos (r * η) :=
  cosh_div_lt_one_lt_cos_div (mul_pos hp hη)
    (by exact (mul_lt_mul_of_pos_right hpr hη)) hr


end MathlibExt
