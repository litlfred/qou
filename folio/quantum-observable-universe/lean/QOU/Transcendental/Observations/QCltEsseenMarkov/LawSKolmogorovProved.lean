import QOU.Transcendental.Observations.QCltEsseenMarkov.JonesKolmogorovProved
import QOU.Transcendental.Observations.QCltEsseenKolmogorov
import QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal
import QOU.Transcendental.Observations.QCltMarkovJonesRoot
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.WSNonnegRoot

/-!
# `QCltEsseenMarkov`, step 3 of 5: `lawS_kolmogorov_proved`

Split from `QOU.Transcendental.Observations.QCltEsseenMarkov` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lawS_kolmogorov_proved
-/


namespace QOU.Observations.QCltEsseenMarkov

open Polynomial MeasureTheory ProbabilityTheory Real Set
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenKolmogorov
open QOU.Observations.QCltMarkovSecondMoment


/-! ## `lawS` itself, at `δ = q + q⁻¹` (via faithfulness) -/

section LawS

open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesLawS
open QOU.Observations.QCltMarkovJonesFaithful QOU.Observations.QCltMarkovJonesPositivity

/-- **`lawS_kolmogorov_unconditional` without `hFMN`.** For `q > 0`, `δ = q + q⁻¹`, every
Markov trace `T` at `(δ, δ⁻¹)` and `n ≥ 1`, there is a finite `Λ` annihilating `S_n` in
`TL_{n+1}(δ)`; `lawS T n Λ` is a probability law with moments `τ_n(S_n^k)`, and its
distribution function at scale `√(n v)`, `v = 1 − δ⁻²`, is within `kolBound δ δ⁻¹ n` of `Φ`. -/
theorem lawS_kolmogorov_proved {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)
    (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ Λ : Finset ℝ, aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0 ∧
      IsProbabilityMeasure (lawS T n Λ) ∧ (∀ k : ℕ, ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k) ∧
      ∀ a : ℝ, |(lawS T n Λ).real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBound δ δ⁻¹ n := by
  obtain ⟨Λ, hΛ⟩ := exists_ann_TLFin hq hδ n
  have hpos := wS_nonneg_jones hq hδ T hΛ
  have hmom := lawS_moment hΛ hpos
  exact ⟨Λ, hΛ, lawS_isProb_jones hq hδ T hΛ, hmom, fun a =>
    kolmogorov_of_moments_atomic (Λ := Λ) (w := wS T n Λ) T hpos hmom hn
      ((by
          have h2δ := two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))
          exact jones_variance_pos h2δ
            (mul_inv_cancel₀ (ne_of_gt (by linarith))))) a⟩

end LawS

/-! ## The path-model law at `δ = 2cos(π/k)` -/

section Root

open QOU.Observations.QCltMarkovJonesRoot

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
  (hA : ∀ a b, A a b → A b a) {ν : V → ℝ} {δ : ℝ} (hν : ∀ a, 0 < ν a)
  (heig : ∀ a, ∑ x ∈ Finset.univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2) {n : ℕ}


end Root
end QOU.Observations.QCltEsseenMarkov
