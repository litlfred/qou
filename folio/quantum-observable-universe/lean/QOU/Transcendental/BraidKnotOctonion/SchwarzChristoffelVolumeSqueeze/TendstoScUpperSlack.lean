import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.ScPrefixSumBoundsAllK

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 8 of 12: `tendsto_scUpperSlack`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T2 tendsto_scUpperSlack
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

theorem tendsto_scUpperSlack : Filter.Tendsto scUpperSlack Filter.atTop (nhds 0) := by
  /- **Exact `7×` Singular Blow-Up Elimination Identity (`scUpperSlack_eliminates_seven_x_blowup`):**
  For every `N ≥ 6`, `masterErr N` exceeds `scUpperSlack N` by the strictly positive quantity
  `8 * (π / N) * |log(2 sin(π / N))| + (13 / 2) * (π / N) * log 2`. -/
  have scUpperSlack_eliminates_seven_x_blowup {N : ℕ} (hN : 6 ≤ N) :
      masterErr N - scUpperSlack N =
          8 * (π / N) * |scHalfLogChord (π / N)| + (13 / 2) * (π / N) * Real.log 2 ∧
        scUpperSlack N < masterErr N := by
    have hpi := Real.pi_pos
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h6N : (6 : ℝ) ≤ N := by exact_mod_cast hN
    have hstep : π / (N : ℝ) ≤ π / 6 := by gcongr
    have hG : scPrimitive (π / N) ≤ 0 := scPrimitive_nonpos_of_le_pi_div_six (by positivity) hstep
    have habsG : |scPrimitive (π / N)| = -scPrimitive (π / N) := abs_of_nonpos hG
    have heq : masterErr N - scUpperSlack N =
        8 * (π / N) * |scHalfLogChord (π / N)| + (13 / 2) * (π / N) * Real.log 2 := by
      unfold masterErr scUpperSlack scPrimitive scHalfLogChord at *
      rw [habsG]
      field_simp
      ring
    refine ⟨heq, ?_⟩
    have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hpos2 : 0 < (13 / 2 : ℝ) * (π / N) * Real.log 2 := by positivity
    have hnn1 : 0 ≤ 8 * (π / N) * |scHalfLogChord (π / N)| := by positivity
    linarith
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_masterErr ?_ ?_
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN
    exact scUpperSlack_nonneg hN
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN
    exact (scUpperSlack_eliminates_seven_x_blowup hN).2.le

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
