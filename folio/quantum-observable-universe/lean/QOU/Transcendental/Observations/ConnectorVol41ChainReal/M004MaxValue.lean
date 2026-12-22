import QOU.Transcendental.Observations.ConnectorVol41ChainReal.M004RegIsMax
import QOU.Observations.ConnectorVol41Chain
import QOU.Transcendental.Observations.LayeredRLSliceMax
import QOU.Transcendental.Observations.LayeredRLComplete
import QOU.Transcendental.Observations.MappingTorusHomeomorph
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.CassonRivinVolumeM004RegAngles
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# `ConnectorVol41ChainReal`, step 4 of 5: `m004_max_value`

Split from `QOU.Transcendental.Observations.ConnectorVol41ChainReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 m004_max_value
-/


namespace QOU.Observations.ConnectorVol41Chain

open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice QOU.MathlibExt
open QOU.Observations.LayeredTriangulation (LR RL_isConj_LR)


/-- Every maximiser on the `m004` slice is the regular structure, and the maximum is
`2·Cl₂(π/3) = VOL_4_1`. -/
theorem m004_max_value {θ : Fin 2 → Fin 3 → ℝ}
    (hθ : θ ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)))
    (hmax : ∀ θ' ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)),
        cassonRivinVolume θ' ≤ cassonRivinVolume θ) :
    θ = m004RegAngles ∧ cassonRivinVolume θ = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  have hreg : θ = m004RegAngles := by
    by_contra hne
    have hlt := m004_regular_strict_global_maximizer hθ hne
    have hle := hmax _ m004RegAngles_mem
    linarith
  refine ⟨hreg, ?_⟩
  rw [hreg, cassonRivinVolume_m004RegAngles, six_Lob_pi_div_three]


end QOU.Observations.ConnectorVol41Chain
