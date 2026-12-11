import QOU.Transcendental.MassTheory.Fig8MotivicPeriodMap.PerLF₂

/-!
# `Fig8MotivicPeriodMap`, step 2 of 3: `per_li2m`

Split from `QOU.Transcendental.MassTheory.Fig8MotivicPeriodMap` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8MotivicPeriodMap.lean`.

Archimedean step: T1 per_li2m
-/

namespace QOU.Archimedean.Fig8Motive

open MvPolynomial QOU.Core.WeightTwoMotivicLayer

theorem per_li2m (c r : ℚ) :
    per (li2m c r) = (c : ℝ) * QOU.Knot.FigureEightVolume.VOL_4_1 + (r : ℝ) * Real.pi ^ 2 := by
  simpa using QOU.Core.WeightTwoPeriodEval.ev_li2m per per_L_f₂.1 per_L_f₂.2 c r

end QOU.Archimedean.Fig8Motive
