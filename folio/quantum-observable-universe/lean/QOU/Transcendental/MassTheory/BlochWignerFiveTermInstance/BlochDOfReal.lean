import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.HasFDerivAtFiveSumSnd

/-!
# `BlochWignerFiveTermInstance`, step 20 of 24: `blochD_ofReal`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 blochD_ofReal
-/

open Complex QOU.MathlibExt

namespace QOU.Archimedean.FiveTermProof

theorem blochD_ofReal (r : ℝ) : blochD (r : ℂ) = 0 := by
  unfold blochD
  by_cases h : (1 : ℝ) < r
  · rw [if_pos ⟨by simp, by simpa using h⟩,
      show (r : ℂ)⁻¹ = ((r⁻¹ : ℝ) : ℂ) by push_cast; rfl,
      DNZ_ofReal (inv_le_one_of_one_le₀ h.le)]
    simp
  · rw [if_neg (fun h' => h (by simpa using h'.2)), DNZ_ofReal (not_lt.1 h)]

end QOU.Archimedean.FiveTermProof
