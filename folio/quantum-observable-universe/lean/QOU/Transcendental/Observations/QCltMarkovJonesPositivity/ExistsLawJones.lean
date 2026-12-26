import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.KolmogorovOfMoments
import QOU.Transcendental.Observations.QCltMarkovJonesSymmetric
import QOU.Transcendental.Observations.QCltMarkovBerryEsseen

/-!
# `QCltMarkovJonesPositivity`, step 2 of 6: `exists_law_jones`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesPositivity` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_law_jones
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

/-- **Jones positivity, as a law.** For real `q > 0`, `δ = q + q⁻¹`, every Markov tower at
`(δ, δ⁻¹)` and every `n`, there is a finitely supported probability law on `ℝ` whose moments are
`τ_n(S_n^k)`. -/
theorem exists_law_jones {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)
    (n : ℕ) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
      ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧ ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k := by
  obtain ⟨Λ, hann⟩ := exists_ann hq hδ (n := n)
  have hpos := fun l (hl : l ∈ Λ) => specWeight_nonneg hq hδ hann hl
  refine ⟨specMeasure (trM q δ n) (sMat hq hδ n) Λ,
    specMeasure_isProb _ hann (QOU.Core.SpinChainSymmetric.trS_one (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))))) hpos, fun t => specMeasure_exp _ t,
    fun k => integrable_atomic _ _ _, fun k => ?_⟩
  rw [specMeasure_moment _ hann hpos, QOU.Core.SpinChainSymmetric.mom_eq_trS (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv])))) T]; rfl
end QOU.Observations.QCltMarkovJonesPositivity
