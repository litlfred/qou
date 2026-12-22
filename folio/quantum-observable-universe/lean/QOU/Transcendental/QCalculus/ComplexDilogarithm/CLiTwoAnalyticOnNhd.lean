import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoHasFPowerSeriesOnBall
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Analytic.ChangeOrigin
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# `ComplexDilogarithm`, step 7 of 23: `cLiTwo_analyticOnNhd`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cLiTwo_analyticOnNhd
-/

set_option autoImplicit false


namespace QOU.MathlibExt

open Complex

/-- **`cLiTwo` is analytic on the open unit disc.**

The hypothesis the identity theorem needs. With
`QOU.Archimedean.cLiTwo_reflection_ofReal` (the reflection identity already
proved on the real segment `(0,1)` — a set with an accumulation point), this is
what would give the complex reflection identity on the disc. That continuation
step is **not** taken here; extending past `|z| = 1` needs the inversion
formula on top. Bean `qou-gkco`. -/
theorem cLiTwo_analyticOnNhd :
    AnalyticOnNhd ℂ cLiTwo (EMetric.ball (0 : ℂ) 1) :=
  cLiTwo_hasFPowerSeriesOnBall.analyticOnNhd

/-! ### The natural domain of the reflection identity: `ball(½, ½)`

The reflection identity `Li₂ z + Li₂(1−z) = π²/6 − log z·log(1−z)` is **not**
well-posed on the unit ball: `cLiTwo (1−z)` is not given by its series there
(`|1−z|` reaches 2), and `Complex.log z` has its branch cut through it.

`Metric.ball (1/2) (1/2)` is the natural domain — the disc on the segment
`[0,1]` as diameter. On it all four ingredients are simultaneously good, and it
contains the real segment `(0,1)` where the identity is already proved
(`QOU.Archimedean.cLiTwo_reflection_ofReal`), so it is also the connected open
set an identity-theorem continuation needs. -/


end QOU.MathlibExt
