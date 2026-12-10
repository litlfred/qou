import QOU.Transcendental.MassTheory.Fig8PeriodConjecture.NonSplitOfPeriodNeZero

/-!
# `Fig8PeriodConjecture`, step 2 of 6: `fig8Extension_nonSplit`

Split from `QOU.Transcendental.MassTheory.Fig8PeriodConjecture` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8PeriodConjecture.lean`.

Archimedean step: T1 fig8Extension_nonSplit
-/

namespace QOU.Archimedean.Fig8Motive

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive Algebra

/-- **The 4₁ extension:** `ξ = 2[ζ₆]`, period `Vol(4₁) = 2·Cl₂(π/3)`. -/
noncomputable def fig8Extension : WeightTwoExtension where
  cls := fig8Class zeta6
  period := QOU.Knot.FigureEightVolume.VOL_4_1
  regulator_eq := by
    rw [zeta6, regulator_fig8Class]; rfl

/-- The 4₁ extension is non-split (proved). -/
theorem fig8Extension_nonSplit : fig8Extension.NonSplit :=
  fig8Class_not_isOfFinAddOrder

end QOU.Archimedean.Fig8Motive
