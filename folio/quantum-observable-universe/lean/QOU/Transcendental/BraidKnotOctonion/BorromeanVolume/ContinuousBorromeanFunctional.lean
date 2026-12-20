import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.AbsLogBorromeanTermDeviation

/-!
# `BorromeanVolume`, step 8 of 18: `continuous_borromeanFunctional`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 continuous_borromeanFunctional
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The Borromean continuum functional
    `G(a) = −4·clausen(2a) + clausen(4a − 2π)` — the limit of the scaled
    term-log `8F(a) − 2F(2a−π)` (the B3c target with the vanishing
    `F((N−1)π/N)` and the one-cell `F`-shift dropped). -/
noncomputable def borromeanFunctional (a : ℝ) : ℝ :=
  -4 * clausen (2 * a) + clausen (4 * a - 2 * π)

theorem continuous_borromeanFunctional : Continuous borromeanFunctional := by
  have h1 : Continuous fun a : ℝ => clausen (2 * a) :=
    continuous_clausen.comp (continuous_const.mul continuous_id)
  have h2 : Continuous fun a : ℝ => clausen (4 * a - 2 * π) :=
    continuous_clausen.comp ((continuous_const.mul continuous_id).sub
      continuous_const)
  exact (continuous_const.mul h1).add h2
end QOU.Knot.FigureEightVolume
