import QOU.Transcendental.Observations.QCltFMN.Corollary30
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.JonesKolmogorovRoot

/-!
# `QCltFMN`: `jones_kolmogorov_root`

Consequence of Féray–Méliot–Nikeghbali, Corollary 30 (`fmnCorollary30`); overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `jones_kolmogorov_root`
-/

namespace QOU.Observations.QCltFMN

open Polynomial MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb
open QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovJonesRoot
open QOU.Observations.QCltMarkovJonesRootPath
open QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure

/-- **Berry–Esseen at the discrete Jones values `δ = 2cos(π/k)`, `k ≥ 4`**, constant `76.36`, no
cited hypothesis. -/
theorem jones_kolmogorov_root {k : ℕ} (hk : 4 ≤ k) {δ : ℝ}
    (hδ : δ = 2 * Real.cos (Real.pi / k)) (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ j : ℕ, ∫ x, x ^ j ∂μ = mom T n j) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) :=
  QOU.Observations.QCltMarkovJonesRoot.jones_kolmogorov_root fmnCorollary30 hk hδ T hn

end QOU.Observations.QCltFMN
