import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import MathlibExt.EDCoherentLocality

/-!
# `EDCoherentLocalityReal`, step 2 of 4: `cos_sq_le`

Split from `QOU.Transcendental.MathlibExt.EDCoherentLocalityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_sq_le
-/

set_option autoImplicit false


namespace EDCoherentLocality

open Real


/-- `cos² x ≤ 1/(x² + 1)` for `|x| ≤ π/2`. -/
theorem cos_sq_le {x : ℝ} (hx : |x| ≤ π / 2) : Real.cos x ^ 2 ≤ 1 / (x ^ 2 + 1) := by
  have h1 : -(3 * π / 2) ≤ x := by
    have := neg_abs_le x; linarith [Real.pi_pos]
  have h2 : x ≤ 3 * π / 2 := by
    have := le_abs_self x; linarith [Real.pi_pos]
  have hc := Real.cos_le_one_div_sqrt_sq_add_one h1 h2
  have hc0 : 0 ≤ Real.cos x := by
    apply Real.cos_nonneg_of_neg_pi_div_two_le_of_le
    · have := neg_abs_le x; linarith
    · have := le_abs_self x; linarith
  have hpos : 0 < x ^ 2 + 1 := by positivity
  have hs : (1 / Real.sqrt (x ^ 2 + 1)) ^ 2 = 1 / (x ^ 2 + 1) := by
    rw [div_pow, one_pow, Real.sq_sqrt hpos.le]
  calc Real.cos x ^ 2 ≤ (1 / Real.sqrt (x ^ 2 + 1)) ^ 2 := pow_le_pow_left₀ hc0 hc 2
    _ = 1 / (x ^ 2 + 1) := hs


end EDCoherentLocality
