import QOU.Transcendental.MassTheory.Fig8PeriodConjecture.Fig8ExtensionNonSplit

/-!
# `Fig8PeriodConjecture`, step 3 of 6: `fig8Extension_periodConjecture_iff`

Split from `QOU.Transcendental.MassTheory.Fig8PeriodConjecture` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8PeriodConjecture.lean`.

Archimedean step: T1 fig8Extension_periodConjecture_iff
-/

namespace QOU.Archimedean.Fig8Motive

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive Algebra

/-- **The exact 4₁ condition:** `π` and `Vol(4₁)` are algebraically independent over `ℚ`. -/
def Fig8PeriodConjecture : Prop :=
  AlgebraicIndependent ℚ (piWith QOU.Knot.FigureEightVolume.VOL_4_1)

/-- For 4₁ the general conjecture is exactly `Fig8PeriodConjecture`. -/
theorem fig8Extension_periodConjecture_iff :
    fig8Extension.PeriodConjecture ↔ Fig8PeriodConjecture :=
  ⟨fun h => h fig8Extension_nonSplit, fun h _ => h⟩

end QOU.Archimedean.Fig8Motive
