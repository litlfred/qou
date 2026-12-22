import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 2 of 9: `schwinger_density_measurable`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 schwinger_density_measurable
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

lemma schwinger_density_measurable :
    Measurable fun s : ℝ => (Real.exp (-s)).toNNReal :=
  (Real.measurable_exp.comp measurable_neg).real_toNNReal
end QOU.MathlibExt.FrechetShohat
