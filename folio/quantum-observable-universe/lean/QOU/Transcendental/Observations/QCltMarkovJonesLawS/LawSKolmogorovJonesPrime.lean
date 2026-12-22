import QOU.Transcendental.Observations.QCltMarkovJonesLawS.LawSIsProbJones
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 7 of 9: `lawS_kolmogorov_jones'`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 lawS_kolmogorov_jones'
-/

namespace QOU.Observations.QCltMarkovJonesLawS
open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Core.LagrangeSpectralWeight (specWeight_eq_zero_of_not_mem specWeight_indep)
section Jones
variable {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)
variable {n : ℕ} {Λ : Finset ℝ}

include hq hδ in
/-- **Berry–Esseen for `lawS` itself, conditional only on `FMNCorollary30`.** Under `hann`,
`lawS T n Λ` is a probability law with moments `τ_n(S_n^k)`, and for `n ≥ 1` its distribution
function at scale `√(n v)`, `v = 1 − δ⁻²`, is within `76.36·A³/(√(v/12))³·√(12/n)` of `Φ`. -/
theorem lawS_kolmogorov_jones' (hFMN : FMNCorollary30)
    (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) (hn : 1 ≤ n) :
    IsProbabilityMeasure (lawS T n Λ) ∧ (∀ k : ℕ, ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k) ∧
      ∀ a : ℝ, |(lawS T n Λ).real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) :=
  ⟨lawS_isProb_jones hq hδ T hann, lawS_moment hann (wS_nonneg_jones hq hδ T hann),
    lawS_kolmogorov_jones hFMN hq hδ T hann hn⟩

end Jones

end QOU.Observations.QCltMarkovJonesLawS
