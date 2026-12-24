import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.Vol41MemSharpLevelCut
import QOU.Transcendental.MassTheory.Fig8SmallStatements

/-!
# `Fig8FailureRestatements`, step 1 of 3: `growth_of_linear_relation`

Split from `QOU.Transcendental.MassTheory.Fig8FailureRestatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8FailureRestatements.lean`.

Archimedean step: T3 growth_of_linear_relation
-/

namespace QOU.Archimedean.Fig8Motive

open Real QOU.Knot.FigureEightVolume

/-- **A linear relation becomes a circle-only growth rate.** If `a + bπ + c·Vol(4₁) = 0` with
`c ≠ 0`, then for every `N ≥ 36` the folded tower `log J_N` sits within the sharp band of
`N·(−(a + bπ)/c)/(2π)`. -/
theorem growth_of_linear_relation {a b c : ℚ} (hc : c ≠ 0)
    (hrel : (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0) {N : ℕ} (hN : 36 ≤ N) :
    bandCentre N - bandPeakErr N + Real.log (bandLowerIndex N) - 1
        ≤ Real.log (kashaev N) - (N : ℝ) * (-((a : ℝ) + (b : ℝ) * π) / (c : ℝ)) / (2 * π)
      ∧ Real.log (kashaev N) - (N : ℝ) * (-((a : ℝ) + (b : ℝ) * π) / (c : ℝ)) / (2 * π)
        ≤ bandCentre N + bandPeakErr N
            + Real.log (kashaevUpperConst N (bandUpperSplit N)) := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  have hV : VOL_4_1 = -((a : ℝ) + (b : ℝ) * π) / (c : ℝ) := by
    field_simp
    linear_combination hrel
  rw [← hV]
  exact log_kashaev_sub_vol_band hN

end QOU.Archimedean.Fig8Motive
