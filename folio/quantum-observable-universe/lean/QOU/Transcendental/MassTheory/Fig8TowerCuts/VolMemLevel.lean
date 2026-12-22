import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut.AbsTwoPiLogKashaevSubVolLe
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MassTheory.Fig8SmallStatements

/-!
# `Fig8TowerCuts`, step 1 of 7: `vol_mem_level`

Split from `QOU.Transcendental.MassTheory.Fig8TowerCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8TowerCuts.lean`.

Archimedean step: T3 vol_mem_level
-/

namespace QOU.Archimedean.Fig8Motive

open Real Filter QOU.Knot.FigureEightVolume

/-- Lower end of the level-`N` cut. -/
noncomputable def levelLo (N : ℕ) : ℝ :=
  (2 * π / (N : ℝ)) * Real.log (kashaev N) - (2 * π / N) * Real.log N - 4 * masterErr N

/-- Upper end of the level-`N` cut. -/
noncomputable def levelHi (N : ℕ) : ℝ :=
  (2 * π / (N : ℝ)) * Real.log (kashaev N) + 4 * masterErr N + 10 * π / (3 * N) * Real.log 2

/-- `Vol(4₁)` lies in every level cut. -/
theorem vol_mem_level {N : ℕ} (hN : 6 ≤ N) : levelLo N ≤ VOL_4_1 ∧ VOL_4_1 ≤ levelHi N :=
  vol41_mem_level_cut hN

end QOU.Archimedean.Fig8Motive
