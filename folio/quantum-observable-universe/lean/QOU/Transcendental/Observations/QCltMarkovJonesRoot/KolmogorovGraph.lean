import QOU.Transcendental.Observations.QCltMarkovJonesRoot.ExistsLawGraph
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 3 of 15: `kolmogorov_graph`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kolmogorov_graph
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Graph

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
  (hA : ∀ a b, A a b → A b a) {ν : V → ℝ} {δ : ℝ} (hν : ∀ a, 0 < ν a)
  (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2) {n : ℕ}


open MeasureTheory ProbabilityTheory QOU.Observations.QCltBerryEsseenCited
  QOU.Observations.QCltMarkovCumulantBound in
include hA hν heig in
/-- **Berry–Esseen from a positive graph eigenvector**, modulo the cited `FMNCorollary30`: for
`δ > 1` admitting a graph with a positive vector `ν`, `Σ_{x ∼ a} ν_x² = δ ν_a²`, every Markov
tower at `(δ, δ⁻¹)` and every `n ≥ 1`, the bound of `jones_kolmogorov` holds. -/
theorem kolmogorov_graph (hFMN : FMNCorollary30) (v₀ : V) (hδ : 1 < δ) (T : MarkovTower δ δ⁻¹)
    (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨μ, hμ, hexp, -, hmom⟩ := exists_law_graph hA hν heig v₀ (by linarith) T n
  exact ⟨μ, hμ, hexp, hmom, QOU.Observations.QCltMarkovJonesPositivity.kolmogorov_of_moments
    hFMN T μ hexp hmom hn (variance_pos_of_one_lt hδ)⟩

end Graph

/-! ## 2. The `A_{k−1}` graph and `δ = 2 cos(π/k)` -/

section Root

open Real

/-- `s_j = sin(jπ/k)`. -/
noncomputable def sk (k j : ℕ) : ℝ := Real.sin (j * π / k)


end Root
end QOU.Observations.QCltMarkovJonesRoot
