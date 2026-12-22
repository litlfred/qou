import QOU.Transcendental.Observations.collatz_three_forms
import Mathlib.Tactic
import QOU.Core.collatz_three_forms

/-!
# `collatz_three_forms`, step 2 of 5: `contactThreshold_lt_two`

Split from `QOU.Transcendental.Observations.collatz_three_forms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contactThreshold_lt_two
-/


namespace QOU.AppendixSurreals.CollatzThreeForms


/-- `v* < 2`, restated self-containedly (the archimedean
    `QOU.Substrate.contact_threshold_lt_two` proves the same over `qInt`). -/
theorem contactThreshold_lt_two (q : ℝ) (hq : 0 < q) : contactThreshold q < 2 := by
  have h2pos : (0 : ℝ) < q + 1 := by linarith
  have h2gt1 : (1 : ℝ) < q + 1 := by linarith
  have h3pos : (0 : ℝ) < q ^ 2 + q + 1 := by nlinarith
  have hlog2 : 0 < Real.log (q + 1) := Real.log_pos h2gt1
  rw [contactThreshold, div_lt_iff₀ hlog2]
  have hcast : (2 : ℝ) * Real.log (q + 1) = Real.log ((q + 1) ^ 2) := by
    rw [Real.log_pow]; push_cast; ring
  rw [hcast]
  exact Real.log_lt_log h3pos (qi3_lt_qi2_sq q hq)


end QOU.AppendixSurreals.CollatzThreeForms
