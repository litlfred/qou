import QOU.Transcendental.Observations.QCltMarkovJonesRoot.OneLtTwoCos
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 13 of 15: `exists_law_root`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_law_root
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


open MeasureTheory in
/-- **Jones positivity at `δ = 2cos(π/k)`, as a law.** For `k ≥ 3`, every Markov tower at
`(δ, δ⁻¹)` and every `n`, there is a finitely supported probability law on `ℝ` whose moments
are `τ_n(S_n^k)` (the spectral law of `S_n` in the `A_{k−1}` path representation). -/
theorem exists_law_root {k : ℕ} (hk : 3 ≤ k) {δ : ℝ} (hδ : δ = 2 * Real.cos (π / k))
    (T : MarkovTower δ δ⁻¹) (n : ℕ) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
      ∧ (∀ j : ℕ, Integrable (fun x => x ^ j) μ) ∧ ∀ j : ℕ, ∫ x, x ^ j ∂μ = mom T n j := by
  subst hδ
  exact exists_law_graph (A := adjFin (n := k - 1)) adjFin_symm' nuA_pos
    (nuA_eig (by omega)) ⟨0, by omega⟩ (two_cos_pos hk) T n


end Root
end QOU.Observations.QCltMarkovJonesRoot
