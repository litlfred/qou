import QOU.Transcendental.MassTheory.NZVolumeInteriorMax.RaExistsPosGlue
import QOU.Transcendental.MassTheory.NZVolumeCritical
import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfInteriorMax
import QOU.MassTheory.RaLAngleStructure
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

/-!
# `NZVolumeInteriorMax`, step 6 of 7: `ra_exists_isVolMax`

Split from `QOU.Transcendental.MassTheory.NZVolumeInteriorMax` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ra_exists_isVolMax
-/

set_option autoImplicit false

namespace QOU.Archimedean.NZVolumeInteriorMax

open Real Filter Topology Set
open QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.NZVolumeCritical
open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.RaLSymplectic
open QOU.Archimedean.RaLDeterminant QOU.Archimedean.RaLAngleStructure
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator
open QOU.Archimedean.TetraplecticNahmQuadraticClassification
noncomputable section

/-- **Unconditional Interior Volume Maximum on `RᵃL` (`a ≥ 3`).**
For every `a ≥ 3`, the Lobachevsky volume functional attains an interior maximum
`IsVolMax (raAE a) (raBE a) α β` on the `RᵃL` angle-structure polytope. -/
theorem ra_exists_isVolMax {a : ℕ} (h3 : 3 ≤ a) :
    ∃ α β : Fin (a + 1) → ℝ, IsVolMax (raAE a) (raBE a) α β := by
  obtain ⟨α_in, β_in, hpos_in, hglue_in⟩ := ra_exists_pos_glue h3
  have hne : (closedPolytope (raAE a) (raBE a)).Nonempty :=
    ⟨(α_in, β_in),
      ⟨fun j => ⟨(hpos_in j).1.le, (hpos_in j).2.1.le, (hpos_in j).2.2.le⟩, hglue_in⟩⟩
  obtain ⟨p, hp, hmax⟩ := exists_isMaxOn_closedPolytope hne
  have hvpos : 0 < totV p.1 p.2 := totV_pos_of_isMaxOn hpos_in hglue_in hmax
  have hnot0 : ¬ ∀ j, p.1 j = 0 ∧ p.2 j = 0 := by
    intro hall
    have hz : totV p.1 p.2 = 0 := by
      unfold totV
      refine Finset.sum_eq_zero fun j _ => ?_
      rw [(hall j).1, (hall j).2, tetV_zero_zero]
    linarith
  have hint : Pos p.1 p.2 :=
    ra_pos_of_dichotomy h3 hp (fun j => no_semiflat_at_max hpos_in hglue_in hp hmax j) hnot0
  refine ⟨p.1, p.2, hint, hp.2, fun α' β' h1 h2 => ?_⟩
  exact isMaxOn_iff.1 hmax (α', β') ⟨fun j => ⟨(h1 j).1.le, (h1 j).2.1.le, (h1 j).2.2.le⟩, h2⟩

end

end QOU.Archimedean.NZVolumeInteriorMax
