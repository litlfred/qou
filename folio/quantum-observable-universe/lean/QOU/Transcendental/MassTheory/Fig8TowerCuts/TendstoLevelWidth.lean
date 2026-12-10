import QOU.Transcendental.MassTheory.Fig8TowerCuts.LevelHiSubLevelLo

/-!
# `Fig8TowerCuts`, step 3 of 7: `tendsto_levelWidth`

Split from `QOU.Transcendental.MassTheory.Fig8TowerCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8TowerCuts.lean`.

Archimedean step: T2 tendsto_levelWidth
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

/-- The widths shrink to `0`. -/
theorem tendsto_levelWidth : Tendsto (fun N : ℕ => levelHi N - levelLo N) atTop (nhds 0) := by
  have hlogN : Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N) atTop (nhds 0) := by
    have h1 : Tendsto (fun x : ℝ => Real.log x / x) atTop (nhds 0) :=
      Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Tendsto.const_mul (2 * π) (h1.comp tendsto_natCast_atTop_atTop)
    rw [mul_zero] at h2
    refine h2.congr (fun N => ?_)
    simp only [Function.comp_apply]
    ring
  have hinv : Tendsto (fun N : ℕ => 10 * π / (3 * N) * Real.log 2) atTop (nhds 0) := by
    have h := (tendsto_const_div_atTop_nhds_zero_nat (10 * π / 3)).mul_const (Real.log 2)
    rw [zero_mul] at h
    refine h.congr (fun N => ?_)
    rw [div_div]
  have h := (hlogN.add (tendsto_masterErr.const_mul 8)).add hinv
  simp only [mul_zero, add_zero] at h
  exact h.congr (fun N => (levelHi_sub_levelLo N).symm)

end QOU.Archimedean.Fig8Motive
