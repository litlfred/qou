import QOU.Transcendental.MathlibExt.EDCoherentLocalityReal.OverlapLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import MathlibExt.EDCoherentLocality

/-!
# `EDCoherentLocalityReal`, step 4 of 4: `overlap_le_inv`

Split from `QOU.Transcendental.MathlibExt.EDCoherentLocalityReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 overlap_le_inv
-/

set_option autoImplicit false


namespace EDCoherentLocality

open Real


/-- **Locality with an explicit radius**: `p_n(γ) ≤ 1 / (1 + n γ²/4)`. -/
theorem overlap_le_inv (n : ℕ) {γ : ℝ} (hγ : |γ| ≤ π) :
    overlap n γ ≤ 1 / (1 + n * (γ ^ 2 / 4)) := by
  have h := overlap_le n hγ
  have ha : 0 ≤ γ ^ 2 / 4 := by positivity
  have hb : 1 + n * (γ ^ 2 / 4) ≤ (1 + γ ^ 2 / 4) ^ n :=
    one_add_mul_le_pow (by linarith) n
  have hpos : 0 < 1 + n * (γ ^ 2 / 4) := by positivity
  calc overlap n γ ≤ (1 / (1 + γ ^ 2 / 4)) ^ n := h
    _ = 1 / (1 + γ ^ 2 / 4) ^ n := by rw [div_pow, one_pow]
    _ ≤ 1 / (1 + n * (γ ^ 2 / 4)) := one_div_le_one_div_of_le hpos hb


end EDCoherentLocality
