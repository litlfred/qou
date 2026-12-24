import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal.CosSqLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import MathlibExt.EDCoherentLocality

/-!
# `EDCoherentLocalityReal`, step 3 of 4: `overlap_le`

Split from `QOU.Transcendental.MathlibExt.EDCoherentLocalityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 overlap_le
-/

set_option autoImplicit false


namespace EDCoherentLocality

open Real


/-- **Gaussian-type decay**: `p_n(γ) ≤ (1 + γ²/4)^{-n}` for `|γ| ≤ π`. -/
theorem overlap_le (n : ℕ) {γ : ℝ} (hγ : |γ| ≤ π) :
    overlap n γ ≤ (1 / (1 + γ ^ 2 / 4)) ^ n := by
  have hx : |γ / 2| ≤ π / 2 := by
    rw [abs_div, abs_two]; linarith
  have h := cos_sq_le hx
  have e : (γ / 2) ^ 2 + 1 = 1 + γ ^ 2 / 4 := by ring
  rw [e] at h
  unfold overlap
  rw [pow_mul]
  exact pow_le_pow_left₀ (sq_nonneg _) h n


end EDCoherentLocality
