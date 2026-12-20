import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import QOU.Transcendental.FrechetShohat.SchwingerMeasureUniv
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 5 of 9: `integrable_pow_schwingerMeasure`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integrable_pow_schwingerMeasure
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

instance : IsProbabilityMeasure schwingerMeasure := ⟨schwingerMeasure_univ⟩

/-- The Schwinger measure as a bundled probability measure on `ℝ` —
the weak-convergence limit object of the balanced q-Borel kernel
family. -/
noncomputable def schwingerProbabilityMeasure : ProbabilityMeasure ℝ :=
  ⟨schwingerMeasure, inferInstance⟩

/-- Every monomial is integrable against the Schwinger measure
(the Gamma integral converges). -/
theorem integrable_pow_schwingerMeasure (k : ℕ) :
    Integrable (fun s : ℝ => s ^ k) schwingerMeasure := by
  rw [schwingerMeasure, schwinger_density_eq,
    integrable_withDensity_iff_integrable_smul schwinger_density_measurable]
  have h0 : (fun s : ℝ => ((Real.exp (-s)).toNNReal : ℝ≥0) • s ^ k)
      = fun s : ℝ => Real.exp (-s) * s ^ (((k : ℝ) + 1) - 1) := by
    funext s
    rw [NNReal.smul_def, Real.coe_toNNReal _ (Real.exp_nonneg _), smul_eq_mul,
      show ((k : ℝ) + 1) - 1 = ((k : ℕ) : ℝ) by ring,
      Real.rpow_natCast]
  rw [h0]
  exact Real.GammaIntegral_convergent (by positivity)
end QOU.MathlibExt.FrechetShohat
