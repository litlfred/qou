import QOU.Transcendental.Observations.QCltEsseenMarkov.KolmogorovGraphProved
import QOU.Transcendental.Observations.QCltEsseenKolmogorov
import QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal
import QOU.Transcendental.Observations.QCltMarkovJonesRoot
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.WSNonnegRoot

/-!
# `QCltEsseenMarkov`, step 5 of 5: `jones_kolmogorov_root_proved`

Split from `QOU.Transcendental.Observations.QCltEsseenMarkov` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 jones_kolmogorov_root_proved
-/


namespace QOU.Observations.QCltEsseenMarkov

open Polynomial MeasureTheory ProbabilityTheory Real Set
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenKolmogorov
open QOU.Observations.QCltMarkovSecondMoment

section Root

open QOU.Observations.QCltMarkovJonesRoot
variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
  (hA : ∀ a b, A a b → A b a) {ν : V → ℝ} {δ : ℝ} (hν : ∀ a, 0 < ν a)
  (heig : ∀ a, ∑ x ∈ Finset.univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2) {n : ℕ}


/-- **`jones_kolmogorov_root` without `hFMN`.** At `δ = 2cos(π/k)`, `k ≥ 4`, for every Markov
tower `T` at `(δ, δ⁻¹)` and `n ≥ 1` there is a finitely supported probability law with
moments `τ_n(S_n^j)` whose distribution function at scale `√(n v)` is within
`kolBound δ δ⁻¹ n` of `Φ`. -/
theorem jones_kolmogorov_root_proved {k : ℕ} (hk : 4 ≤ k) {δ : ℝ}
    (hδ : δ = 2 * Real.cos (π / k)) (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ j : ℕ, ∫ x, x ^ j ∂μ = mom T n j) ∧
      ∀ a : ℝ, |μ.real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBound δ δ⁻¹ n := by
  have h1 : 1 < δ := hδ ▸ one_lt_two_cos hk
  subst hδ
  exact kolmogorov_graph_proved (A := adjFin (n := k - 1)) adjFin_symm' nuA_pos
    (nuA_eig (by omega)) ⟨0, by omega⟩ h1 T hn


end Root
end QOU.Observations.QCltEsseenMarkov
