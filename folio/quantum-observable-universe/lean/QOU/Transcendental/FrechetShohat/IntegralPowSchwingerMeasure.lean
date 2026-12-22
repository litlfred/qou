import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import QOU.Transcendental.FrechetShohat.IntegrablePowSchwingerMeasure
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 6 of 9: `integral_pow_schwingerMeasure`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integral_pow_schwingerMeasure
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

/-- **The factorial moments (proved).** The `k`-th moment of the unit
Schwinger measure is `k!`: `∫ s^k · e^{−s} ds = Γ(k+1) = k!`. Together
with `QOU.Archimedean.BorelProperTimeMoment.moment_eq_factorial` (the
`ds/s`-shifted form) this is the moment-data leg of the balanced-kernel
convergence theorem. -/
theorem integral_pow_schwingerMeasure (k : ℕ) :
    ∫ s, s ^ k ∂schwingerMeasure = (k.factorial : ℝ) := by
  rw [schwingerMeasure, schwinger_density_eq,
    integral_withDensity_eq_integral_smul schwinger_density_measurable]
  have hcong : (fun s : ℝ => ((Real.exp (-s)).toNNReal : ℝ≥0) • s ^ k)
      = fun s : ℝ => Real.exp (-s) * s ^ (((k : ℝ) + 1) - 1) := by
    funext s
    rw [NNReal.smul_def, Real.coe_toNNReal _ (Real.exp_nonneg _), smul_eq_mul,
      show ((k : ℝ) + 1) - 1 = ((k : ℕ) : ℝ) by ring,
      Real.rpow_natCast]
  rw [hcong, ← Real.Gamma_eq_integral (by positivity : (0 : ℝ) < (k : ℝ) + 1)]
  exact_mod_cast Real.Gamma_nat_eq_factorial k
end QOU.MathlibExt.FrechetShohat
