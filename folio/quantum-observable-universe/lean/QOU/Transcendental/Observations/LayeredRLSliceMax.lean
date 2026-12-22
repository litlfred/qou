import QOU.Observations.LayeredTriangulation
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.CassonRivinVolumeM004RegAngles

/-!
# The regular angle structure maximises volume on the layered `RL` slice (C3 → angle slices)

`QOU.Observations.LayeredTriangulation` computes the edge-gluing data of the Floyd–Hatcher
layered triangulation of the monodromy word `RL` and proves it is SnapPy's `m004` gluing up to
relabelling the angle slots of each tetrahedron. This module carries that identification to the
Casson–Rivin angle slices: relabelling sends the layered `RL` slice into the `m004` slice without
changing the volume, so the regular structure `π/3` is the volume maximum on the layered slice
too.

Archimedean step: T3 `layeredRL_slice_max` (the Casson–Rivin volume on the angle slice).

-- Ref: [gueritaud2006] F. Guéritaud, Geom. Topol. 10 (2006) 1239-1284, §3.2, §6
-/

namespace QOU.Observations.ConnectorVol41Chain

open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice QOU.MathlibExt

open QOU.Observations.LayeredTriangulation
  (wRL layeredExp slotRelabel edge_sum_relabel sum3_relabel)

/-- The gluing data of the Floyd–Hatcher layered triangulation of the word `RL`. -/
def layeredRLGluingData : GluingData 2 2 where
  exp := fun k i j => layeredExp wRL k i j

/-- **(C3), combinatorial part, on the angle slices.** The regular angles `π/3` lie on the
layered `RL` slice and maximise the Casson–Rivin volume there: relabelling the angle slots
(`slotRelabel`) sends the layered slice into the `m004` slice without changing the volume, and
the regular structure is the `m004` maximum. -/
theorem layeredRL_slice_max :
    m004RegAngles ∈ posTriangulationAngles 2 ∩
        (gluingAngleAffineSlice layeredRLGluingData : Set (Fin 2 → Fin 3 → ℝ)) ∧
      ∀ θ ∈ posTriangulationAngles 2 ∩
        (gluingAngleAffineSlice layeredRLGluingData : Set (Fin 2 → Fin 3 → ℝ)),
        cassonRivinVolume θ ≤ cassonRivinVolume m004RegAngles := by
  refine ⟨⟨m004RegAngles_mem.1, ?_⟩, fun θ hθ => ?_⟩
  · have hreg := (mem_gluingAngleAffineSlice_iff _ _).mp m004RegAngles_mem.2
    rw [SetLike.mem_coe, mem_gluingAngleAffineSlice_iff]
    exact ⟨hreg.1, fun k => (edge_sum_relabel m004RegAngles k).symm.trans (hreg.2 k)⟩
  · obtain ⟨hpos, hsl⟩ := hθ
    rw [SetLike.mem_coe, mem_gluingAngleAffineSlice_iff] at hsl
    have hmem : slotRelabel θ ∈ posTriangulationAngles 2 ∩
        (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)) := by
      refine ⟨fun i j => hpos i _, ?_⟩
      rw [SetLike.mem_coe, mem_gluingAngleAffineSlice_iff]
      exact ⟨fun i => (sum3_relabel id θ i).trans (hsl.1 i),
        fun k => (edge_sum_relabel θ k).trans (hsl.2 k)⟩
    have hvol : cassonRivinVolume (slotRelabel θ) = cassonRivinVolume θ :=
      Finset.sum_congr rfl fun i _ => sum3_relabel BlochWignerLobachevsky.Lob θ i
    rw [← hvol]
    by_cases h : slotRelabel θ = m004RegAngles
    · rw [h]
    · exact (m004_regular_strict_global_maximizer hmem h).le

end QOU.Observations.ConnectorVol41Chain
