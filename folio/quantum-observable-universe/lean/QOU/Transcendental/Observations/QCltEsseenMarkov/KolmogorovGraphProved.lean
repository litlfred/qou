import QOU.Transcendental.Observations.QCltEsseenMarkov.LawSKolmogorovProved
import QOU.Transcendental.Observations.QCltEsseenKolmogorov
import QOU.Transcendental.Observations.QCltMarkovJonesFaithfulReal
import QOU.Transcendental.Observations.QCltMarkovJonesRoot
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.WSNonnegRoot

/-!
# `QCltEsseenMarkov`, step 4 of 5: `kolmogorov_graph_proved`

Split from `QOU.Transcendental.Observations.QCltEsseenMarkov` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kolmogorov_graph_proved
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


include hA hν heig in
/-- **`kolmogorov_graph` without `hFMN`**: for `δ > 1` with a positive graph eigenvector. -/
theorem kolmogorov_graph_proved (v₀ : V) (hδ : 1 < δ) (T : MarkovTower δ δ⁻¹) (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBound δ δ⁻¹ n := by
  have hδ0 : 0 < δ := by linarith
  obtain ⟨Λ, hann⟩ := exists_annP hA hν heig (n := n)
  set w := specWeight (trM ν δ v₀ n) (sMatP hA hν heig n) Λ with hwdef
  have hpos : ∀ l ∈ Λ, 0 ≤ w l := fun l hl => specWeight_nonnegP hA hν heig v₀ hδ0 hann hl
  have hmom : ∀ k : ℕ, ∫ x, x ^ k ∂(atomic Λ w) = mom T n k := fun k => by
    have := specMeasure_moment (trM ν δ v₀ n) hann hpos k
    rw [mom_eq_trM hA hν heig v₀ hδ0.ne' T]
    exact this
  have hP : IsProbabilityMeasure (atomic Λ w) :=
    specMeasure_isProb _ hann (trM_one hA hν heig v₀ hδ0.ne') hpos
  exact ⟨atomic Λ w, hP, fun t => integrable_atomic Λ w _, hmom,
    fun a => kolmogorov_of_moments_atomic (n := n) T hpos hmom hn
      (variance_pos_of_one_lt hδ) a⟩


end Root
end QOU.Observations.QCltEsseenMarkov
