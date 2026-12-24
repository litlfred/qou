import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# QOU.Transcendental.BraidKnotOctonion.FigureEightKashaevHabiroReading

Bean `qou-28qh`, phase 3. Since phase 3 step 2, `QOU.Knot.FigureEightVolume.kashaev`
is *defined* as the archimedean reading of the Habiro element
`QCalculus.HabiroSeries.figureEight`, and the comparison lemmas live next to that
definition. This file keeps the names it published in step 1 (#9592) as thin
aliases, so citers do not break.

No empirical value enters this file.

Archimedean step: T2 kashaev_eq_evalRoot_figureEight (the archimedean reading of the Habiro element at ζ_N).

Archimedean step: T3 `aeval_zeta_cyclotomic`. The remaining 2 statement(s) of this file are one per module in the `FigureEightKashaevHabiroReading/` chain; import `QOU.Transcendental.BraidKnotOctonion.FigureEightKashaevHabiroReading.KashaevEqEvalRootFigureEight` for all of them.

-/

namespace QOU.Transcendental.FigureEightKashaevHabiroReading

open Polynomial QCalculus.HabiroSeries QOU.Knot.FigureEightVolume

/-- `ζ_N = exp(2πi/N)` (alias of `kashaevRoot`). -/
noncomputable abbrev zeta (N : ℕ) : ℂ := kashaevRoot N

theorem aeval_zeta_cyclotomic {N : ℕ} (hN : N ≠ 0) :
    aeval (zeta N) (cyclotomic N ℤ) = 0 :=
  aeval_kashaevRoot_cyclotomic hN


end QOU.Transcendental.FigureEightKashaevHabiroReading
