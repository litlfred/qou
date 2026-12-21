import QOU.Transcendental.BraidKnotOctonion.FigureEightKashaevHabiroReading.FactorEq
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# `FigureEightKashaevHabiroReading`, step 3 of 3: `kashaev_eq_evalRoot_figureEight`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightKashaevHabiroReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaev_eq_evalRoot_figureEight
-/


namespace QOU.Transcendental.FigureEightKashaevHabiroReading

open Polynomial QCalculus.HabiroSeries QOU.Knot.FigureEightVolume


/-- **The archimedean reading.** -/
theorem kashaev_eq_evalRoot_figureEight {N : ℕ} (hN : N ≠ 0) :
    ((kashaev N : ℝ) : ℂ) =
      evalRoot hN (zeta N) (aeval_zeta_cyclotomic hN) (figureEight (R := ℤ)) :=
  kashaev_eq_evalRoot hN


end QOU.Transcendental.FigureEightKashaevHabiroReading
