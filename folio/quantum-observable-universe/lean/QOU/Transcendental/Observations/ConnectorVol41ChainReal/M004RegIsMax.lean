import QOU.Transcendental.Observations.ConnectorVol41ChainReal.SixLobPiDivThree
import QOU.Observations.ConnectorVol41Chain
import QOU.Transcendental.Observations.LayeredRLSliceMax
import QOU.Transcendental.Observations.LayeredRLComplete
import QOU.Transcendental.Observations.MappingTorusHomeomorph
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.CassonRivinVolumeM004RegAngles
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# `ConnectorVol41ChainReal`, step 3 of 5: `m004_reg_is_max`

Split from `QOU.Transcendental.Observations.ConnectorVol41ChainReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 m004_reg_is_max
-/


namespace QOU.Observations.ConnectorVol41Chain

open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice QOU.MathlibExt
open QOU.Observations.LayeredTriangulation (LR RL_isConj_LR)


/-- The regular structure maximises the Casson–Rivin functional on the `m004` slice
(non-strict form, every feasible point). -/
theorem m004_reg_is_max {θ : Fin 2 → Fin 3 → ℝ}
    (hθ : θ ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ))) :
    cassonRivinVolume θ ≤ cassonRivinVolume m004RegAngles := by
  by_cases h : θ = m004RegAngles
  · rw [h]
  · exact (m004_regular_strict_global_maximizer hθ h).le


end QOU.Observations.ConnectorVol41Chain
