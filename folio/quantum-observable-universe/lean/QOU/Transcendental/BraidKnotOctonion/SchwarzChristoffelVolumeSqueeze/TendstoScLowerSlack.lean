import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.TendstoScUpperSlack

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 9 of 12: `tendsto_scLowerSlack`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T2 tendsto_scLowerSlack
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

theorem tendsto_scLowerSlack : Filter.Tendsto scLowerSlack Filter.atTop (nhds 0) := by
  have hmul2 : Filter.Tendsto (fun N : ℕ => 2 * N) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_mono (fun N => by omega : ∀ N, N ≤ 2 * N) Filter.tendsto_id
  have h2 := (tendsto_first_term.comp hmul2).neg
  rw [neg_zero] at h2
  refine h2.congr fun N => ?_
  simp only [Function.comp_apply]
  unfold scLowerSlack scHalfLogChord
  push_cast
  ring

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
