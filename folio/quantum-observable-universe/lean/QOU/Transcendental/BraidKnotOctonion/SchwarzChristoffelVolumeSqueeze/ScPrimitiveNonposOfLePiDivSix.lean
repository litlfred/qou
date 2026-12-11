import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.ScHalfLogChordNonposOfLePiDivSix

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 5 of 12: `scPrimitive_nonpos_of_le_pi_div_six`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T3 scPrimitive_nonpos_of_le_pi_div_six
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

theorem scPrimitive_nonpos_of_le_pi_div_six {x : ℝ} (hx0 : 0 ≤ x) (hx6 : x ≤ π / 6) :
    scPrimitive x ≤ 0 := by
  have heq := integral_scHalfLogChord_window 0 x
  rw [scPrimitive_zero, sub_zero] at heq
  rw [← heq]
  have hmono : (∫ u in (0 : ℝ)..x, scHalfLogChord u) ≤ ∫ _u in (0 : ℝ)..x, (0 : ℝ) :=
    intervalIntegral.integral_mono_on hx0 (intervalIntegrable_log_two_sin 0 x)
      intervalIntegrable_const fun u hu =>
        scHalfLogChord_nonpos_of_le_pi_div_six hu.1 (le_trans hu.2 hx6)
  simpa using hmono

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
