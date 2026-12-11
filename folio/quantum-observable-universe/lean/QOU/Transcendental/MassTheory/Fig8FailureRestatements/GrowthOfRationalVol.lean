import QOU.Transcendental.MassTheory.Fig8FailureRestatements.GrowthOfLinearRelation

/-!
# `Fig8FailureRestatements`, step 2 of 3: `growth_of_rational_vol`

Split from `QOU.Transcendental.MassTheory.Fig8FailureRestatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8FailureRestatements.lean`.

Archimedean step: T3 growth_of_rational_vol
-/

namespace QOU.Archimedean.Fig8Motive

open Real QOU.Knot.FigureEightVolume

/-- **A rational volume becomes a rational multiple of `1/π` as growth rate.** -/
theorem growth_of_rational_vol {r : ℚ} (hr : VOL_4_1 = (r : ℝ)) {N : ℕ} (hN : 36 ≤ N) :
    bandCentre N - bandPeakErr N + Real.log (bandLowerIndex N) - 1
        ≤ Real.log (kashaev N) - (N : ℝ) * (r : ℝ) / (2 * π)
      ∧ Real.log (kashaev N) - (N : ℝ) * (r : ℝ) / (2 * π)
        ≤ bandCentre N + bandPeakErr N
            + Real.log (kashaevUpperConst N (bandUpperSplit N)) := by
  rw [← hr]
  exact log_kashaev_sub_vol_band hN

end QOU.Archimedean.Fig8Motive
