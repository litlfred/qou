import QOU.Transcendental.Observations.QCltMarkovJonesRoot.ExistsLawRoot
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 14 of 15: `jones_kolmogorov_root`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 jones_kolmogorov_root
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


open MeasureTheory ProbabilityTheory QOU.Observations.QCltBerryEsseenCited
  QOU.Observations.QCltMarkovCumulantBound in
/-- **Berry–Esseen at the discrete Jones values `δ = 2cos(π/k)`, `k ≥ 4`**, modulo the cited
`FMNCorollary30`, with `ε = δ⁻¹`: for every Markov tower `T` and every `n ≥ 1` there is a
probability law on `ℝ` with moments `τ_n(S_n^k)` whose distribution function at scale
`√(n v)`, `v = 1 − δ⁻² > 0`, is within `76.36·A³/(√(v/12))³·√(12/n)` of `Φ` — the right-hand
side of `jones_kolmogorov`. -/
theorem jones_kolmogorov_root (hFMN : FMNCorollary30) {k : ℕ} (hk : 4 ≤ k) {δ : ℝ}
    (hδ : δ = 2 * Real.cos (π / k)) (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ j : ℕ, ∫ x, x ^ j ∂μ = mom T n j) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  have h1 : 1 < δ := hδ ▸ one_lt_two_cos hk
  subst hδ
  exact kolmogorov_graph (A := adjFin (n := k - 1)) adjFin_symm' nuA_pos
    (nuA_eig (by omega)) hFMN ⟨0, by omega⟩ h1 T hn


end Root
end QOU.Observations.QCltMarkovJonesRoot
