import QOU.Transcendental.BraidKnotOctonion.M004VolumeMaximum
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.M004VolConcaveOn
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `M004VolumeMaximum`, step 2 of 4: `regularPoint_isMax`

Split from `QOU.Transcendental.BraidKnotOctonion.M004VolumeMaximum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regularPoint_isMax
-/


namespace QOU.Knot.M004VolumeMaximum

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Knot.MultiTetVolumeConcave
open _root_.IdealTetrahedronConcavity


/-- **Existence: the regular point maximises the m004 volume functional** on the
m004 angle polytope. -/
theorem regularPoint_isMax :
    ∀ z ∈ m004Polytope, totalVol z ≤ totalVol regularPoint := by
  intro z hz
  simp only [totalVol, Fin.sum_univ_two, regularPoint, Matrix.cons_val_zero,
    Matrix.cons_val_one]
  exact add_le_add (tetVol_le_regular (hz.1 0)) (tetVol_le_regular (hz.1 1))


end QOU.Knot.M004VolumeMaximum
