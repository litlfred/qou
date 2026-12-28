import QOU.Transcendental.MathlibExt.MedianSum.QSeries.QCoeffSummablePow

/-!
# The mean of the two ray integrals of a `q`-series: `QCoeff.summable_qser`

A step of `QSeries`.

Archimedean step: T2 QCoeff.summable_qser
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem QCoeff.summable_qser {c : ℕ → ℂ} (hc : QCoeff c) (s : ℝ) {w : ℂ} (hw : 0 < w.im) :
    Summable fun n : ℕ => c n * (n : ℂ) ^ (-(s : ℂ)) * exp (2 * Real.pi * I * n * w) :=
  .of_norm <| (hc.summable_pow s hw).congr fun n => by rw [norm_mul _ (exp _), norm_qexp]

end MathlibExt.MedianSum
