import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSKolmogorov

/-!
# `QCltMarkovSpectralMeasure`, step 2 of 2: `level_one_law_iff_jones`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 level_one_law_iff_jones
-/


namespace QOU.Observations.QCltMarkovSpectralMeasure

open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

section LevelOne

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulantsGeneral
variable {δ ε : ℝ} (T : MarkovTower δ ε)


/-- **Level one at the Jones parameter `ε = 1/δ`:** a representing law exists iff `δ² ≥ 1`. -/
theorem level_one_law_iff_jones (hJ : δ * ε = 1) :
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧
        ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T 1 k) ↔ 1 ≤ δ ^ 2 := by
  have hδ : δ ≠ 0 := by rintro rfl; simp at hJ
  rw [level_one_law_iff T hδ]
  have he : ε / δ = 1 / δ ^ 2 := by
    rw [eq_inv_of_mul_eq_one_right hJ]
    field_simp
  rw [he]
  have hp : 0 < δ ^ 2 := by positivity
  constructor
  · rintro ⟨_, b⟩; rwa [div_le_one hp] at b
  · intro h; exact ⟨by positivity, by rwa [div_le_one hp]⟩


end LevelOne
end QOU.Observations.QCltMarkovSpectralMeasure
