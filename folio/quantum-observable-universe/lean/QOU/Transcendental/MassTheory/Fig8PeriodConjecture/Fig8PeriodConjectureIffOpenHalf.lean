import QOU.Transcendental.MassTheory.Fig8PeriodConjecture.Fig8PeriodConjectureIff

/-!
# `Fig8PeriodConjecture`, step 5 of 6: `fig8PeriodConjecture_iff_open_half`

Split from `QOU.Transcendental.MassTheory.Fig8PeriodConjecture` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8PeriodConjecture.lean`.

Archimedean step: T1 fig8PeriodConjecture_iff_open_half
-/

namespace QOU.Archimedean.Fig8Motive

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive Algebra

/-- **Lindemann (1882)**, cited: `π` is transcendental. A named class because this Mathlib
does not contain the theorem; it is a classical result, not a conjecture. -/
class PiTranscendental : Prop where
  transcendental : Transcendental ℚ Real.pi

/-- **Under Lindemann, the 4₁ instance is exactly the open half.** -/
theorem fig8PeriodConjecture_iff_open_half [h : PiTranscendental] :
    Fig8PeriodConjecture ↔ Fig8OpenHalf := by
  rw [fig8PeriodConjecture_iff]
  exact ⟨fun h' => h'.2, fun h' => ⟨h.transcendental, h'⟩⟩

end QOU.Archimedean.Fig8Motive
