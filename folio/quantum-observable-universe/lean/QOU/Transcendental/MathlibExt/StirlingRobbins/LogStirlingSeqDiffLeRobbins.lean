import Mathlib.Analysis.SpecialFunctions.Stirling

/-!
# `StirlingRobbins`, step 1 of 9: `log_stirlingSeq_diff_le_robbins`

Split from `QOU.Transcendental.MathlibExt.StirlingRobbins` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_stirlingSeq_diff_le_robbins
-/

namespace MathlibExt

open Real Filter Stirling
open scoped Topology Nat

/-- **The telescoping bound.**  `log σ(n+1) − log σ(n+2) ≤ 1/(12(n+1)) − 1/(12(n+2))`.

Sharpening `Stirling.log_stirlingSeq_diff_le_geo_sum`, which bounds the series
coefficients `1/(2k+3)` by `1`.  Bounding them by `1/3` — their actual first
value — turns the geometric sum into the telescoping difference exactly. -/
theorem log_stirlingSeq_diff_le_robbins (n : ℕ) :
    Real.log (stirlingSeq (n + 1)) - Real.log (stirlingSeq (n + 2))
      ≤ 1 / (12 * ((n : ℝ) + 1)) - 1 / (12 * ((n : ℝ) + 2)) := by
  have h_nonneg : (0 : ℝ) ≤ ((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2 := sq_nonneg _
  have hlt : ((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2 < 1 := by
    rw [one_div, inv_pow]
    exact inv_lt_one_of_one_lt₀
      (one_lt_pow₀ (lt_add_of_pos_left _ <| by positivity) two_ne_zero)
  -- the geometric series, scaled by the true leading coefficient `1/3`
  have g : HasSum
      (fun k : ℕ => (1 / 3 : ℝ) * (((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2) ^ ↑(k + 1))
      ((1 / 3 : ℝ) * (((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2
        / (1 - ((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2))) := by
    have h0 : HasSum (fun k : ℕ => (((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2) ^ ↑(k + 1))
        (((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2
          / (1 - ((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2)) := by
      have := (hasSum_geometric_of_lt_one h_nonneg hlt).mul_left
        (((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2)
      simp_rw [← _root_.pow_succ'] at this
      exact this
    exact h0.mul_left (1 / 3)
  -- every coefficient `1/(2k+3)` is at most `1/3`
  have hab (k : ℕ) :
      (1 : ℝ) / (2 * ↑(k + 1) + 1) * ((1 / (2 * ↑(n + 1) + 1)) ^ 2) ^ ↑(k + 1)
        ≤ (1 / 3 : ℝ) * ((((1 : ℝ) / (2 * ↑(n + 1) + 1)) ^ 2) ^ ↑(k + 1)) := by
    refine mul_le_mul_of_nonneg_right ?_ (pow_nonneg h_nonneg _)
    have hden : (0 : ℝ) < 2 * (↑(k + 1) : ℝ) + 1 := by positivity
    rw [div_le_iff₀ hden]
    push_cast
    linarith [Nat.cast_nonneg (α := ℝ) k]
  refine (hasSum_le hab (log_stirlingSeq_diff_hasSum n) g).trans (le_of_eq ?_)
  have hs : (2 : ℝ) * ↑(n + 1) + 1 = 2 * (n : ℝ) + 3 := by push_cast; ring
  rw [hs]
  have h23 : (0 : ℝ) < 2 * (n : ℝ) + 3 := by positivity
  have hd : (1 : ℝ) - (1 / (2 * (n : ℝ) + 3)) ^ 2
      = (4 * ((n : ℝ) + 1) * ((n : ℝ) + 2)) / (2 * (n : ℝ) + 3) ^ 2 := by
    field_simp
    ring
  rw [hd]
  have ha1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have ha2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
  field_simp
  ring
end MathlibExt
