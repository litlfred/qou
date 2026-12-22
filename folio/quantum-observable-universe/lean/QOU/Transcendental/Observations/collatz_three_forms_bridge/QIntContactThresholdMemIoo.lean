import QOU.Transcendental.Observations.collatz_three_forms_bridge
import QOU.Transcendental.InformationTheory.QCollatz.ContactThresholdLtTwo
import QOU.Transcendental.Observations.collatz_three_forms
import QOU.Transcendental.Observations.collatz_three_forms.ClassicalLimitIsCritical

/-!
# `collatz_three_forms_bridge`, step 2 of 3: `qInt_contactThreshold_mem_Ioo`

Split from `QOU.Transcendental.Observations.collatz_three_forms_bridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qInt_contactThreshold_mem_Ioo
-/


namespace QOU.AppendixSurreals.CollatzThreeFormsBridge

open QOU.Substrate QOU.AppendixSurreals.CollatzThreeForms


/-- **The two-sided threshold, in the library's own `qInt` terms.** The upper half
    is `QOU.Substrate.contact_threshold_lt_two`; the lower half is the one this
    PR supplies. Together they are the statement that theorem's docstring had
    been claiming. -/
theorem qInt_contactThreshold_mem_Ioo (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    1 < Real.log (qIntGeo q 3) / Real.log (qIntGeo q 2) ∧
      Real.log (qIntGeo q 3) / Real.log (qIntGeo q 2) < 2 := by
  rw [← contactThreshold_eq_qInt q hq1]
  exact contactThreshold_mem_Ioo q hq


end QOU.AppendixSurreals.CollatzThreeFormsBridge
