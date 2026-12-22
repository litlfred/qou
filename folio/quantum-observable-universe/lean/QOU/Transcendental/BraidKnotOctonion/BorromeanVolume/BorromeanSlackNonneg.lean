import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanFunctionalLe

/-!
# `BorromeanVolume`, step 13 of 17: `borromeanSlack_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem borromeanSlack_nonneg (N : ℕ) : 0 ≤ borromeanSlack N := by
  unfold borromeanSlack
  have h1 : (0:ℝ) ≤ π / N := by positivity
  have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h3 := abs_nonneg (Real.log (2 * Real.sin (π / N)))
  nlinarith [abs_nonneg (clausen (2 * π - 2 * (π / N))),
    abs_nonneg (clausen (2 * (π / N))), abs_nonneg (clausen (π - π / N)),
    mul_nonneg h1 (add_nonneg h3 h2)]

end QOU.Knot.FigureEightVolume
