import QOU.Transcendental.BraidKnotOctonion.Kashaev.KvcFourOneOfAnchors
import MathlibExt.PhiQPiece
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeLiterature
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `Kashaev`, step 5 of 5: `kvc_borromean_of_anchors`

Split from `QOU.Transcendental.BraidKnotOctonion.Kashaev` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kvc_borromean_of_anchors
-/


namespace QOU.Kashaev

open PhiQPiece


/-- The volume conjecture on `𝓑₃` follows from the anchors, not from `kvc_holds`. -/
theorem kvc_borromean_of_anchors (q : ℝ) [inst : VolumeConjecture q] :
    inst.hypVolume borromeanBraid = inst.kashaevLimit borromeanBraid := by
  rw [inst.hypVolume_borromean, kashaevLimit_borromean]


end QOU.Kashaev
