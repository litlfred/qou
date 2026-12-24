import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.ScPrimitiveNonposOfLePiDivSix

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 6 of 12: `scUpperSlack_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T3 scUpperSlack_nonneg
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

theorem scUpperSlack_nonneg {N : ℕ} (hN : 6 ≤ N) : 0 ≤ scUpperSlack N := by
  unfold scUpperSlack
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h6N : (6 : ℝ) ≤ N := by exact_mod_cast hN
  have hstep : π / (N : ℝ) ≤ π / 6 := by gcongr
  have hG := scPrimitive_nonpos_of_le_pi_div_six (by positivity) hstep
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hterm2 : 0 ≤ π * Real.log 2 / (2 * (N : ℝ)) := by positivity
  linarith

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
