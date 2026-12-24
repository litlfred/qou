import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.ScPrimitiveZero

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 3 of 12: `integral_scHalfLogChord_window`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T3 integral_scHalfLogChord_window
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

theorem integral_scHalfLogChord_window (a b : ℝ) :
    (∫ u in a..b, scHalfLogChord u) = scPrimitive b - scPrimitive a :=
  integral_log_sin_window a b

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
