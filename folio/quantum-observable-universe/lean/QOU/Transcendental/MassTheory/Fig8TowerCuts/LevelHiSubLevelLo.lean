import QOU.Transcendental.MassTheory.Fig8TowerCuts.VolMemLevel

/-!
# `Fig8TowerCuts`, step 2 of 7: `levelHi_sub_levelLo`

Split from `QOU.Transcendental.MassTheory.Fig8TowerCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8TowerCuts.lean`.

Archimedean step: T1 levelHi_sub_levelLo
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

/-- The width of the level-`N` cut, in closed form. -/
theorem levelHi_sub_levelLo (N : ℕ) :
    levelHi N - levelLo N
      = (2 * π / N) * Real.log N + 8 * masterErr N + 10 * π / (3 * N) * Real.log 2 := by
  unfold levelHi levelLo; ring

end QOU.Archimedean.Fig8Motive
