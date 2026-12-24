import QOU.Transcendental.Observations.QCltMarkovJonesRoot
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 2 of 15: `exists_law_graph`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_law_graph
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


include hA hν heig in
open MeasureTheory in
/-- **Positivity, as a law.** For a graph with a positive vector `ν` such that
`Σ_{x ∼ a} ν_x² = δ ν_a²` (`δ > 0`), every Markov tower at `(δ, δ⁻¹)` and every `n`, there is
a finitely supported probability law on `ℝ` whose moments are `τ_n(S_n^k)`. -/
theorem exists_law_graph (v₀ : V) (hδ : 0 < δ) (T : MarkovTower δ δ⁻¹) (n : ℕ) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
      ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧ ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k := by
  obtain ⟨Λ, hann⟩ := exists_annP hA hν heig (n := n)
  have hpos := fun l (hl : l ∈ Λ) => specWeight_nonnegP hA hν heig v₀ hδ hann hl
  refine ⟨specMeasure (trM ν δ v₀ n) (sMatP hA hν heig n) Λ,
    specMeasure_isProb _ hann (trM_one hA hν heig v₀ hδ.ne') hpos, fun t => specMeasure_exp _ t,
    fun k => integrable_atomic _ _ _, fun k => ?_⟩
  rw [specMeasure_moment _ hann hpos, mom_eq_trM hA hν heig v₀ hδ.ne' T]


end Graph
end QOU.Observations.QCltMarkovJonesRoot
