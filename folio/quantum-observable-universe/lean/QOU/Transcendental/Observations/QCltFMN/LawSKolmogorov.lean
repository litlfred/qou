import QOU.Transcendental.Observations.QCltFMN.Corollary30
import QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal

/-!
# `QCltFMN`: `lawS_kolmogorov`

Consequence of Féray–Méliot–Nikeghbali, Corollary 30 (`fmnCorollary30`); overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `lawS_kolmogorov`
-/

namespace QOU.Observations.QCltFMN

open Polynomial MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb
open QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovJonesFaithful
open QOU.Observations.QCltMarkovJonesLawS
open QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovSpectralMeasure

/-- **Berry–Esseen for the spectral law of the generator sum**, `δ = q + q⁻¹`, `q > 0`, constant
`76.36`, no cited hypothesis. -/
theorem lawS_kolmogorov {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)
    (T : MarkovTower δ δ⁻¹)
    {n : ℕ} (hn : 1 ≤ n) :
    ∃ Λ : Finset ℝ, aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0 ∧
      IsProbabilityMeasure (lawS T n Λ) ∧ (∀ k : ℕ, ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k) ∧
      ∀ a : ℝ, |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) :=
  QOU.Observations.QCltMarkovJonesFaithful.lawS_kolmogorov_unconditional hq hδ fmnCorollary30 T hn

end QOU.Observations.QCltFMN
