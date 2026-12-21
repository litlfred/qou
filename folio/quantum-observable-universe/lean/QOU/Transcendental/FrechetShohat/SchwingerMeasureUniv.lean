import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import QOU.Transcendental.FrechetShohat.SchwingerMeasureIioZero
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 4 of 9: `schwingerMeasure_univ`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 schwingerMeasure_univ
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

/-- Total mass one: `∫₀^∞ e^{−s} ds = Γ(1) = 1`. -/
theorem schwingerMeasure_univ : schwingerMeasure Set.univ = 1 := by
  have hint : IntegrableOn (fun s : ℝ => Real.exp (-s)) (Set.Ioi 0) := by
    simpa using exp_neg_integrableOn_Ioi 0 one_pos
  have hI : ∫ s in Set.Ioi (0 : ℝ), Real.exp (-s) = 1 := by
    have h := Real.Gamma_eq_integral (by norm_num : (0 : ℝ) < 1)
    rw [Real.Gamma_one] at h
    simpa using h.symm
  rw [schwingerMeasure, withDensity_apply _ MeasurableSet.univ,
    Measure.restrict_univ,
    ← ofReal_integral_eq_lintegral_ofReal hint
      (Filter.Eventually.of_forall fun s => Real.exp_nonneg _)]
  rw [hI, ENNReal.ofReal_one]
end QOU.MathlibExt.FrechetShohat
