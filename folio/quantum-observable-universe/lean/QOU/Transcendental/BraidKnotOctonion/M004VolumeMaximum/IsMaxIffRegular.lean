import QOU.Transcendental.BraidKnotOctonion.M004VolumeMaximum.RegularPointIsMax
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave
import QOU.Transcendental.BraidKnotOctonion.MultiTetVolumeConcave.M004VolConcaveOn
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `M004VolumeMaximum`, step 3 of 4: `isMax_iff_regular`

Split from `QOU.Transcendental.BraidKnotOctonion.M004VolumeMaximum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isMax_iff_regular
-/


namespace QOU.Knot.M004VolumeMaximum

open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Knot.MultiTetVolumeConcave
open _root_.IdealTetrahedronConcavity


/-- **Existence and uniqueness together.** A point of the m004 polytope maximises
`totalVol` there if and only if it is the regular point. The `←` direction is
`regularPoint_isMax`; the `→` direction is `m004Vol_maximizer_unique`, which the
existence result makes non-vacuous. -/
theorem isMax_iff_regular {p : Fin 2 → ℝ × ℝ} (hpK : p ∈ m004Polytope) :
    (∀ z ∈ m004Polytope, totalVol z ≤ totalVol p) ↔ p = regularPoint := by
  constructor
  · intro hp
    exact m004Vol_maximizer_unique hpK hp m004_regular_mem regularPoint_isMax
  · rintro rfl
    exact regularPoint_isMax


end QOU.Knot.M004VolumeMaximum
