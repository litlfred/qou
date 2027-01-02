import QOU.Transcendental.Observations.QCltMarkovJonesPositivity
import QOU.Transcendental.Observations.QCltMarkovJonesSymmetric
import QOU.Transcendental.Observations.QCltMarkovBerryEsseen

/-!
# `QCltMarkovJonesPositivity`, step 4 of 6: `jones_kolmogorov`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesPositivity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 jones_kolmogorov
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

/-- **Unconditional Berry–Esseen at the Jones parameter**, modulo the cited `FMNCorollary30`.
For real `q > 0`, `δ = q + q⁻¹` (so `δ ≥ 2`), `ε = δ⁻¹`, every Markov tower `T` and every
`n ≥ 1`, there is a probability law on `ℝ` with moments `τ_n(S_n^k)` whose distribution
function at scale `√(n v)`, `v = 1 − δ⁻²`, is within `76.36·A³/(√(v/12))³·√(12/n)` of `Φ`. -/
theorem jones_kolmogorov (hFMN : FMNCorollary30) {q : ℝ} (hq : 0 < q) {δ : ℝ}
    (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨μ, hμ, hexp, -, hmom⟩ := exists_law_jones hq hδ T n
  exact ⟨μ, hμ, hexp, hmom, kolmogorov_of_moments hFMN T μ hexp hmom hn
    ((by
        have h2δ := two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))
        exact jones_variance_pos h2δ
          (mul_inv_cancel₀ (ne_of_gt (by linarith)))))⟩
end QOU.Observations.QCltMarkovJonesPositivity
