import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.LawSKolmogorovJones
import QOU.Transcendental.Observations.QCltMarkovJonesSymmetric
import QOU.Transcendental.Observations.QCltMarkovBerryEsseen

/-!
# `QCltMarkovJonesPositivity`, step 6 of 6: `jones_kolmogorov_of_two_le`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesPositivity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 jones_kolmogorov_of_two_le
-/

namespace QOU.Observations.QCltMarkovJonesPositivity
open Polynomial
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric
open MeasureTheory ProbabilityTheory
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph

/-- **The same bound for every `δ ≥ 2`.** -/
theorem jones_kolmogorov_of_two_le (hFMN : FMNCorollary30) {δ : ℝ} (hδ : 2 ≤ δ)
    (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨q, hq, hδq⟩ := exists_q_of_two_le hδ
  exact jones_kolmogorov hFMN hq hδq T hn

end QOU.Observations.QCltMarkovJonesPositivity
