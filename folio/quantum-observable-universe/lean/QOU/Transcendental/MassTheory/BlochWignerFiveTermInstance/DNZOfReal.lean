import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.ImCLiTwoExtOfReal

/-!
# `BlochWignerFiveTermInstance`, step 7 of 24: `DNZ_ofReal`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T3 DNZ_ofReal
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

theorem DNZ_ofReal {t : ℝ} (ht : t ≤ 1) : DNZ (t : ℂ) = 0 := by
  unfold DNZ
  rw [im_cLiTwoExt_ofReal ht,
    show (1 : ℂ) - (t : ℂ) = ((1 - t : ℝ) : ℂ) by push_cast; ring,
    Complex.arg_ofReal_of_nonneg (by linarith)]
  ring

end QOU.Archimedean.FiveTermProof
