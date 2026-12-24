import QOU.Transcendental.MassTheory.Fig8PeriodConjecture.Fig8ExtensionPeriodConjectureIff

/-!
# `Fig8PeriodConjecture`, step 4 of 6: `fig8PeriodConjecture_iff`

Split from `QOU.Transcendental.MassTheory.Fig8PeriodConjecture` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8PeriodConjecture.lean`.

Archimedean step: T1 fig8PeriodConjecture_iff
-/

namespace QOU.Archimedean.Fig8Motive

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive Algebra

/-- The open half: `Vol(4₁)` is transcendental over `ℚ[π]`. -/
def Fig8OpenHalf : Prop :=
  Transcendental (adjoin ℚ (Set.range fun _ : Unit => Real.pi))
    QOU.Knot.FigureEightVolume.VOL_4_1

/-- **The split.** `Fig8PeriodConjecture ↔ (π transcendental) ∧ Fig8OpenHalf`. -/
theorem fig8PeriodConjecture_iff :
    Fig8PeriodConjecture ↔ Transcendental ℚ Real.pi ∧ Fig8OpenHalf := by
  unfold Fig8PeriodConjecture Fig8OpenHalf piWith
  rw [AlgebraicIndependent.option_iff, algebraicIndependent_unique_type_iff]

end QOU.Archimedean.Fig8Motive
