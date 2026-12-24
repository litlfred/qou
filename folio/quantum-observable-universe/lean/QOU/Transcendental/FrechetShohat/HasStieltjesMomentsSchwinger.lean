import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import QOU.Transcendental.FrechetShohat.IntegralPowSchwingerMeasure
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 7 of 9: `hasStieltjesMoments_schwinger`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasStieltjesMoments_schwinger
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

/-- The Schwinger measure realizes the factorial Stieltjes moment data —
the `HasStieltjesMoments` package, fully proved. -/
theorem hasStieltjesMoments_schwinger :
    HasStieltjesMoments schwingerMeasure fun k => (k.factorial : ℝ) :=
  ⟨schwingerMeasure_Iio_zero, fun k =>
    ⟨integrable_pow_schwingerMeasure k, integral_pow_schwingerMeasure k⟩⟩
end QOU.MathlibExt.FrechetShohat
