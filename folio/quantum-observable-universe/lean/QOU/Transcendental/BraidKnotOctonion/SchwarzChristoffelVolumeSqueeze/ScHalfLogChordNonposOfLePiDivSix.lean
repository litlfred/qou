import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.IntegralScHalfLogChordWindow

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 4 of 12: `scHalfLogChord_nonpos_of_le_pi_div_six`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T3 scHalfLogChord_nonpos_of_le_pi_div_six
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-! ## §3. Eliminating the `7×` Singular Blow-Up (`scUpperSlack` & `scLowerSlack`) -/

/-- Tight Hermite–Hadamard upper slack `-G(π/N) + (π log 2)/(2N)` (`0` `log(sin(π/N))` blow-up). -/
noncomputable def scUpperSlack (N : ℕ) : ℝ :=
  -scPrimitive (π / N) + π * Real.log 2 / (2 * N)

/-- Tight Hermite–Hadamard lower slack `-(π/(2N)) * log(2 sin(π/(2N)))`. -/
noncomputable def scLowerSlack (N : ℕ) : ℝ :=
  -(π / (2 * N)) * scHalfLogChord (π / (2 * N))

theorem scHalfLogChord_nonpos_of_le_pi_div_six {u : ℝ} (h0 : 0 ≤ u) (hu : u ≤ π / 6) :
    scHalfLogChord u ≤ 0 := by
  unfold scHalfLogChord
  rcases eq_or_lt_of_le h0 with rfl | hpos
  · simp
  · have hpi := Real.pi_pos
    have hsin_le : Real.sin u ≤ 1 / 2 := by
      have h := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hu
      rwa [Real.sin_pi_div_six] at h
    have hs_pos : 0 < Real.sin u := Real.sin_pos_of_pos_of_lt_pi hpos (by linarith)
    exact Real.log_nonpos (by linarith) (by linarith)

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
