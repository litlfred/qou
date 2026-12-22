import QOU.Transcendental.BraidKnotOctonion.Kashaev.KashaevLimitBorromean
import MathlibExt.PhiQPiece
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeLiterature
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `Kashaev`, step 4 of 5: `kvc_fourOne_of_anchors`

Split from `QOU.Transcendental.BraidKnotOctonion.Kashaev` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kvc_fourOne_of_anchors
-/


namespace QOU.Kashaev

open PhiQPiece


/-- The volume conjecture on `4₁` follows from the anchors, not from `kvc_holds`. -/
theorem kvc_fourOne_of_anchors (q : ℝ) [inst : VolumeConjecture q] :
    inst.hypVolume fourOneBraid = inst.kashaevLimit fourOneBraid := by
  rw [inst.hypVolume_fourOne, kashaevLimit_fourOne]


end QOU.Kashaev
