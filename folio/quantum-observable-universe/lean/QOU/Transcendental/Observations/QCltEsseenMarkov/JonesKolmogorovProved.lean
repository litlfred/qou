import QOU.Transcendental.Observations.QCltEsseenMarkov
import QOU.Transcendental.Observations.QCltEsseenKolmogorov
import QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal
import QOU.Transcendental.Observations.QCltMarkovJonesRoot
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.WSNonnegRoot

/-!
# `QCltEsseenMarkov`, step 2 of 5: `jones_kolmogorov_proved`

Split from `QOU.Transcendental.Observations.QCltEsseenMarkov` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 jones_kolmogorov_proved
-/


namespace QOU.Observations.QCltEsseenMarkov

open Polynomial MeasureTheory ProbabilityTheory Real Set
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenKolmogorov
open QOU.Observations.QCltMarkovSecondMoment


/-! ## The spin-chain law at `δ = q + q⁻¹ ≥ 2` -/

section Jones

open QOU.Observations.QCltMarkovJonesSymmetric

/-- **Berry–Esseen at the Jones parameter `δ = q + q⁻¹`, proved** (no `FMNCorollary30`). For
real `q > 0`, every Markov tower `T` at `(δ, δ⁻¹)` and every `n ≥ 1` there is a finitely
supported probability law with moments `τ_n(S_n^k)` whose distribution function at scale
`√(n v)`, `v = 1 − δ⁻²`, is within `kolBound δ δ⁻¹ n` of `Φ`. -/
theorem jones_kolmogorov_proved {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)
    (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBound δ δ⁻¹ n := by
  obtain ⟨Λ, hann⟩ := exists_ann hq hδ (n := n)
  set w := specWeight (trM q δ n) (sMat hq hδ n) Λ with hwdef
  have hpos : ∀ l ∈ Λ, 0 ≤ w l := fun l hl => specWeight_nonneg hq hδ hann hl
  have hmom : ∀ k : ℕ, ∫ x, x ^ k ∂(atomic Λ w) = mom T n k := fun k => by
    have := specMeasure_moment (trM q δ n) hann hpos k
    rw [QOU.Core.SpinChainSymmetric.mom_eq_trS (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv])))) T]
    exact this
  have hP : IsProbabilityMeasure (atomic Λ w) :=
    specMeasure_isProb _ hann (QOU.Core.SpinChainSymmetric.trS_one (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))))) hpos
  exact ⟨atomic Λ w, hP, fun t => integrable_atomic Λ w _, hmom,
    fun a => kolmogorov_of_moments_atomic (n := n) T hpos hmom hn
      ((by
          have h2δ := two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))
          exact QOU.Observations.QCltMarkovJonesPositivity.jones_variance_pos h2δ
            (mul_inv_cancel₀ (ne_of_gt (by linarith))))) a⟩

end Jones


end QOU.Observations.QCltEsseenMarkov
