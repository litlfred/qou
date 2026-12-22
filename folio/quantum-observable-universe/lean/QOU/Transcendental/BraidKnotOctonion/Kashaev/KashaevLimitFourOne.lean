import QOU.Transcendental.BraidKnotOctonion.Kashaev
import MathlibExt.PhiQPiece
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeLiterature
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `Kashaev`, step 2 of 5: `kashaevLimit_fourOne`

Split from `QOU.Transcendental.BraidKnotOctonion.Kashaev` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevLimit_fourOne
-/


namespace QOU.Kashaev

open PhiQPiece


/-! ### The anchors have teeth (bean `qou-dx7g`)

On the two braids where the corpus defines both sides, the limit field and the
anchors alone — **without** `kvc_holds` — force the Kashaev limit to be the volume,
because the corpus proves the volume conjecture for `4₁`
(`tendsto_log_kashaev_vol`) and for `𝓑₃` (`tendsto_log_borromeanKashaev_vol`).
So `kvc_holds` is not an extra input there; it is consistent with, and implied
by, the proved theorems.  Everywhere else `kashaevInvariant` and `hypVolume`
remain data supplied by the instance (residual: no general coloured-Jones map
from `Braid`, no general hyperbolic-volume map). -/

theorem kashaevLimit_fourOne (q : ℝ) [inst : VolumeConjecture q] :
    inst.kashaevLimit fourOneBraid = QOU.Knot.FigureEightVolume.VOL_4_1 := by
  have h := inst.kashaevLimit_spec fourOneBraid
  rw [inst.kashaevInvariant_fourOne] at h
  exact tendsto_nhds_unique h QOU.Knot.FigureEightVolume.tendsto_log_kashaev_vol


end QOU.Kashaev
