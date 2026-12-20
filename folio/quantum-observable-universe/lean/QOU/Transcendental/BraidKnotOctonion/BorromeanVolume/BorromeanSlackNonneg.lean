import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanFunctionalThreeQuarters

/-!
# `BorromeanVolume`, step 13 of 18: `borromeanSlack_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanSlack_nonneg
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The Borromean grid-to-continuum slack: the vanishing corrections between
    the B3c deviation target and the B4 continuum functional (endpoint
    `clausen` values near `π`, `2π`, `0`, plus one log-sine cell). -/
noncomputable def borromeanSlack (N : ℕ) : ℝ :=
  |clausen (2 * π - 2 * (π / N))| + |clausen (2 * (π / N))|
    + 4 * |clausen (π - π / N)|
    + 2 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2))

theorem borromeanSlack_nonneg (N : ℕ) : 0 ≤ borromeanSlack N := by
  unfold borromeanSlack
  have h1 : (0:ℝ) ≤ π / N := by positivity
  have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h3 := abs_nonneg (Real.log (2 * Real.sin (π / N)))
  nlinarith [abs_nonneg (clausen (2 * π - 2 * (π / N))),
    abs_nonneg (clausen (2 * (π / N))), abs_nonneg (clausen (π - π / N)),
    mul_nonneg h1 (add_nonneg h3 h2)]
end QOU.Knot.FigureEightVolume
