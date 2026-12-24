import QOU.Transcendental.MassTheory.Fig8PeriodConjecture.Fig8PeriodConjectureIff
import QOU.Transcendental.MathlibExt.HermiteLindemann.Pi

/-!
# `Fig8PeriodConjecture`, step 5 of 6: `fig8PeriodConjecture_iff_open_half`

Split from `QOU.Transcendental.MassTheory.Fig8PeriodConjecture` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8PeriodConjecture.lean`.

Archimedean step: T1 fig8PeriodConjecture_iff_open_half
-/

namespace QOU.Archimedean.Fig8Motive

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive Algebra

/-- **The 4₁ instance is exactly the open half**, because `π` is transcendental
(`Real.transcendental_pi`). -/
theorem fig8PeriodConjecture_iff_open_half :
    Fig8PeriodConjecture ↔ Fig8OpenHalf := by
  rw [fig8PeriodConjecture_iff]
  exact ⟨fun h' => h'.2, fun h' => ⟨Real.transcendental_pi, h'⟩⟩

end QOU.Archimedean.Fig8Motive
