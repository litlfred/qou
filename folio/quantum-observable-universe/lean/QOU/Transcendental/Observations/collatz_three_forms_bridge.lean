import QOU.Transcendental.InformationTheory.QCollatz.ContactThresholdLtTwo
import QOU.Transcendental.Observations.collatz_three_forms
import QOU.Transcendental.Observations.collatz_three_forms.ClassicalLimitIsCritical

/-!
Bridge: the §7c-generic `contactThreshold` of `collatz_three_forms` is the
library's `qInt`-based quantity, so the missing lower half proved there closes
`QOU.Substrate.contact_threshold_lt_two`'s two-sided claim **in the library's own
terms**. Verified against the real QOU import cone.

Archimedean step: T3 `contactThreshold_eq_qInt`. The remaining 2 statement(s) of this file are one per module in the `collatz_three_forms_bridge/` chain; import `QOU.Transcendental.Observations.collatz_three_forms_bridge.AgreesWithLanded` for all of them.

-/
namespace QOU.AppendixSurreals.CollatzThreeFormsBridge

open QOU.Substrate QOU.AppendixSurreals.CollatzThreeForms

/-- The two spellings of the contact threshold agree. -/
theorem contactThreshold_eq_qInt (q : ℝ) (hq1 : q ≠ 1) :
    contactThreshold q = Real.log (qIntGeo q 3) / Real.log (qIntGeo q 2) := by
  rw [contactThreshold, qInt_eq_canonical q 2 hq1, qInt_eq_canonical q 3 hq1, qInt_two,
    qInt_three]


end QOU.AppendixSurreals.CollatzThreeFormsBridge
