import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.StrictMonoOnRealRootPath

/-!
# `FiveTwoEnvelopeInstance`, step 59 of 61: `pairDisc_eq_zero_unique`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 pairDisc_eq_zero_unique
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`hcoll`, proved.** At most one zero of `pairDisc` on `Icc 0 π`, hence on
the open arc. -/
theorem pairDisc_eq_zero_unique {φ₁ φ₂ : ℝ} (h1 : φ₁ ∈ Set.Icc 0 π)
    (h2 : φ₂ ∈ Set.Icc 0 π) (hz1 : pairDisc φ₁ = 0) (hz2 : pairDisc φ₂ = 0) :
    φ₁ = φ₂ := by
  have key : ∀ φ : ℝ, pairDisc φ = 0 →
      collQuartic (realRootPath φ) = 0 ∧ (1 / 2 : ℝ) ≤ realRootPath φ := by
    intro φ hz
    have hq : collQuartic (realRootPath φ) = 0 := by
      have : pairDisc φ * realRootPath φ ^ 2 * (realRootPath φ - 1) ^ 2
          = collQuartic (realRootPath φ) :=
        pairDisc_mul_eq_collQuartic (unitCubic_realRootPath φ)
      rw [hz] at this
      linarith [this]
    refine ⟨hq, ?_⟩
    -- `pairDisc ≥ 0` forces `t² + t − 1 ≥ 0`, i.e. `t ≥ (√5−1)/2 > 1/2`
    have hW := W_nonneg_of_disc_nonneg (Real.cos_le_one φ) (realRootPath_pos φ)
      (realRootPath_lt_one φ) (unitCubic_realRootPath φ) (by
        have : pairDisc φ = (realRootPath φ - 2 * Real.cos φ) ^ 2
            - 4 * (realRootPath φ ^ 2 - 2 * Real.cos φ * realRootPath φ
              + 2 * Real.cos φ + 1) := rfl
        rw [← this, hz])
    nlinarith [hW, realRootPath_pos φ]
  obtain ⟨hq1, hh1⟩ := key φ₁ hz1
  obtain ⟨hq2, hh2⟩ := key φ₂ hz2
  have heq : realRootPath φ₁ = realRootPath φ₂ :=
    strictMonoOn_collQuartic.injOn hh1 hh2 (by rw [hq1, hq2])
  exact strictMonoOn_realRootPath.injOn h1 h2 heq

end QOU.QBeta.FiveTwoDeformedSaddle
