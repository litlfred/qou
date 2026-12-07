import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.BlochDOfReal

/-!
# `BlochWignerFiveTermInstance`, step 21 of 24: `fiveSum_ofReal`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 fiveSum_ofReal
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem fiveSum_ofReal (a b : ℝ) : fiveSum (a : ℂ) (b : ℂ) = 0 := by
  unfold fiveSum
  rw [show (b : ℂ) / (a : ℂ) = ((b / a : ℝ) : ℂ) by push_cast; rfl,
    show (1 - (a : ℂ)⁻¹) / (1 - (b : ℂ)⁻¹) = (((1 - a⁻¹) / (1 - b⁻¹) : ℝ) : ℂ) by push_cast; rfl,
    show (1 - (a : ℂ)) / (1 - (b : ℂ)) = (((1 - a) / (1 - b) : ℝ) : ℂ) by push_cast; rfl]
  simp only [blochD_ofReal]
  ring

end QOU.Archimedean.FiveTermProof
