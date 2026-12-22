import QOU.Transcendental.Observations.collatz_three_forms.ContactThresholdLtTwo
import Mathlib.Tactic
import QOU.Core.collatz_three_forms

/-!
# `collatz_three_forms`, step 3 of 5: `contactThreshold_mem_Ioo`

Split from `QOU.Transcendental.Observations.collatz_three_forms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 contactThreshold_mem_Ioo
-/


namespace QOU.AppendixSurreals.CollatzThreeForms


/-- **The contact threshold lies strictly between one and two halvings.** This is
    the two-sided statement `QOU.Substrate.contact_threshold_lt_two` announces;
    its lower half is new here. Being strictly above `1` and strictly below `2`,
    the least sufficient *integer* number of halvings is exactly `2`. -/
theorem contactThreshold_mem_Ioo (q : ℝ) (hq : 0 < q) :
    1 < contactThreshold q ∧ contactThreshold q < 2 :=
  ⟨one_lt_contactThreshold q hq, contactThreshold_lt_two q hq⟩


end QOU.AppendixSurreals.CollatzThreeForms
