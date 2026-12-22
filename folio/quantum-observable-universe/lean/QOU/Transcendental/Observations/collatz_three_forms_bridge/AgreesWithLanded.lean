import QOU.Transcendental.Observations.collatz_three_forms_bridge.QIntContactThresholdMemIoo
import QOU.Transcendental.InformationTheory.QCollatz.ContactThresholdLtTwo
import QOU.Transcendental.Observations.collatz_three_forms
import QOU.Transcendental.Observations.collatz_three_forms.ClassicalLimitIsCritical

/-!
# `collatz_three_forms_bridge`, step 3 of 3: `agrees_with_landed`

Split from `QOU.Transcendental.Observations.collatz_three_forms_bridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 agrees_with_landed
-/


namespace QOU.AppendixSurreals.CollatzThreeFormsBridge

open QOU.Substrate QOU.AppendixSurreals.CollatzThreeForms


/-- Cross-check: the landed one-sided theorem is recovered from the bridge, so
    the two developments are consistent rather than merely parallel. -/
theorem agrees_with_landed (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    contactThreshold q < 2 := by
  rw [contactThreshold_eq_qInt q hq1]
  exact contact_threshold_lt_two q hq hq1


end QOU.AppendixSurreals.CollatzThreeFormsBridge
