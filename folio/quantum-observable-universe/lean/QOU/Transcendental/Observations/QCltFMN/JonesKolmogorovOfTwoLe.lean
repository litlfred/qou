import QOU.Transcendental.Observations.QCltFMN.Corollary30
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltFMN`: `jones_kolmogorov_of_two_le`

Consequence of Féray–Méliot–Nikeghbali, Corollary 30 (`fmnCorollary30`); overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `jones_kolmogorov_of_two_le`
-/

namespace QOU.Observations.QCltFMN

open Polynomial MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb
open QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovCumulantsAllOrders
open QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovTreeBound
open QOU.Observations.QCltMarkovTreeGraph

/-- **Berry–Esseen for the Jones trace, `δ ≥ 2`**, constant `76.36`, no cited hypothesis. -/
theorem jones_kolmogorov_of_two_le {δ : ℝ} (hδ : 2 ≤ δ)
    (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) :=
  QOU.Observations.QCltMarkovJonesPositivity.jones_kolmogorov_of_two_le fmnCorollary30 hδ T hn

end QOU.Observations.QCltFMN
