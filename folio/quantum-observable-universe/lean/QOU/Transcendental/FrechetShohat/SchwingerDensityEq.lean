import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 1 of 9: `schwinger_density_eq`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 schwinger_density_eq
-/

namespace QOU.MathlibExt.FrechetShohat

open MeasureTheory Filter Topology
open scoped NNReal ENNReal

/-! ## The moment-problem predicates (definitions — no gap content) -/

/-- `HasStieltjesMoments μ M`: the measure `μ` on `ℝ` is supported on
`[0,∞)` (no mass on `Iio 0`), every monomial `s^k` is integrable, and the
`k`-th moment is `M k`. This is the Stieltjes-side moment-data predicate
of the classical moment problem. -/
def HasStieltjesMoments (μ : Measure ℝ) (M : ℕ → ℝ) : Prop :=
  μ (Set.Iio 0) = 0 ∧
    ∀ k : ℕ, Integrable (fun s : ℝ => s ^ k) μ ∧ ∫ s, s ^ k ∂μ = M k

/-- `StieltjesDeterminate M`: at most one probability measure on `ℝ`
supported on `[0,∞)` has moment sequence `M` — the *determinacy*
property of the Stieltjes moment problem. -/
def StieltjesDeterminate (M : ℕ → ℝ) : Prop :=
  ∀ μ ν : Measure ℝ, IsProbabilityMeasure μ → IsProbabilityMeasure ν →
    HasStieltjesMoments μ M → HasStieltjesMoments ν M → μ = ν

/-- `CarlemanCondition M`: the Carleman series `Σ_k M_k^{−1/(2k)}`
diverges (stated as non-summability, matching
`QOU.Archimedean.BorelProperTimeMoment.carleman_divergence`, which
proves exactly this for `M k = k!`). The `k = 0` term is the harmless
constant `M 0 ^ 0 = 1` under Lean's `1/0 = 0` convention. -/
def CarlemanCondition (M : ℕ → ℝ) : Prop :=
  ¬ Summable (fun k : ℕ => (M k) ^ (-(1 / (2 * (k : ℝ)))))

/-! ## The unit Schwinger measure and its factorial moments (PROVED) -/

/-- The unit Schwinger (proper-time) measure `e^{−s}·ds` on `(0,∞)`,
as a Borel measure on `ℝ`. Coincides with the rate-1 exponential
distribution `ProbabilityTheory.expMeasure 1`. -/
noncomputable def schwingerMeasure : Measure ℝ :=
  (volume.restrict (Set.Ioi 0)).withDensity fun s => ENNReal.ofReal (Real.exp (-s))

lemma schwinger_density_eq :
    (fun s : ℝ => ENNReal.ofReal (Real.exp (-s)))
      = fun s : ℝ => ((Real.exp (-s)).toNNReal : ℝ≥0∞) := rfl
end QOU.MathlibExt.FrechetShohat
