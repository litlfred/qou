import QOU.Transcendental.Observations.QCltFMN.Corollary30
import QOU.Transcendental.Observations.QCltBerryEsseenCited

/-!
# `QCltFMN`: `kolmogorov_rate`

Consequence of Féray–Méliot–Nikeghbali, Corollary 30 (`fmnCorollary30`); overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `kolmogorov_rate`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovSecondMoment

/-- **Berry–Esseen rate for a sequence**: `QCltBerryEsseenCited.kolmogorov_rate_of_FMN` with
the cited corollary proved, so without that hypothesis. -/
theorem kolmogorov_rate (μ : ℕ → Measure ℝ) [∀ n, IsProbabilityMeasure (μ n)] (D A s : ℝ)
    (hD : 0 < D) (hA : 0 < A) (hs : 0 < s)
    (hmgf : ∀ n, HasMGFNearZero (μ n)) (hcent : ∀ n, ∫ x, x ∂(μ n) = 0)
    (hcum : ∀ n : ℕ, 1 ≤ n → UniformCumulantBound (μ n) n D A)
    (hvar : ∀ n : ℕ, 1 ≤ n → (n : ℝ) * D * s ^ 2 ≤ variance id (μ n))
    (n : ℕ) (hn : 1 ≤ n) (a : ℝ) :
    |(μ n).real (Set.Iic (a * √(variance id (μ n))))
        - (gaussianReal 0 1).real (Set.Iic a)|
      ≤ (7636 / 100 : ℝ) * A ^ 3 * √D / s ^ 3 / √(n : ℝ) :=
  QOU.Observations.QCltBerryEsseenCited.kolmogorov_rate_of_FMN fmnCorollary30 μ D A s hD hA hs
    hmgf hcent hcum hvar n hn a

end QOU.Observations.QCltFMN
