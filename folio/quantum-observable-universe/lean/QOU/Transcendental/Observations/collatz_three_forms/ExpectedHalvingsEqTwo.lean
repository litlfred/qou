import QOU.Transcendental.Observations.collatz_three_forms.ContactThresholdMemIoo
import Mathlib.Tactic
import QOU.Core.collatz_three_forms

/-!
# `collatz_three_forms`, step 4 of 5: `expected_halvings_eq_two`

Split from `QOU.Transcendental.Observations.collatz_three_forms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 expected_halvings_eq_two
-/


namespace QOU.AppendixSurreals.CollatzThreeForms


variable {R : Type*} [CommRing R]

/-- **`E[v₂(3n+1)] = ∑_{k} k·2^{-k} = 2`** — the remark's displayed identity,
    exactly. (The `n = 0` term contributes `0`, so summing over all of `ℕ` agrees
    with the remark's sum from `k = 1`.) -/
theorem expected_halvings_eq_two :
    ∑' n : ℕ, (n : ℝ) * (1 / 2 : ℝ) ^ n = 2 := by
  have hnorm : ‖(1 / 2 : ℝ)‖ < 1 := by
    rw [Real.norm_eq_abs]; rw [abs_of_nonneg] <;> norm_num
  rw [tsum_coe_mul_geometric_of_norm_lt_one hnorm]
  norm_num


end QOU.AppendixSurreals.CollatzThreeForms
