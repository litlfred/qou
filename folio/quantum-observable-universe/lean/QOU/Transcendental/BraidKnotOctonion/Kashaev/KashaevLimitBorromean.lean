import QOU.Transcendental.BraidKnotOctonion.Kashaev.KashaevLimitFourOne
import MathlibExt.PhiQPiece
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeLiterature
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `Kashaev`, step 3 of 5: `kashaevLimit_borromean`

Split from `QOU.Transcendental.BraidKnotOctonion.Kashaev` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevLimit_borromean
-/


namespace QOU.Kashaev

open PhiQPiece


theorem kashaevLimit_borromean (q : ℝ) [inst : VolumeConjecture q] :
    inst.kashaevLimit borromeanBraid = ClausenFunctionMathlibFiller.Vol_Borromean := by
  have h := inst.kashaevLimit_spec borromeanBraid
  rw [inst.kashaevInvariant_borromean] at h
  exact tendsto_nhds_unique h QOU.Knot.FigureEightVolume.tendsto_log_borromeanKashaev_vol


end QOU.Kashaev
