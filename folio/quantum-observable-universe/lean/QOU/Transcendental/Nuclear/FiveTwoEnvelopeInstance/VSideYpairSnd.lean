import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.VSideYpairFst

/-!
# `FiveTwoEnvelopeInstance`, step 3 of 61: `vSide_Ypair_snd`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 vSide_Ypair_snd
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem vSide_Ypair_snd {φ : ℝ} (h : Real.sin φ ≠ 0) : VSide (arcX φ) (Ypair φ).2 :=
  vSide_of_root (arcX_normSq φ) (by rw [arcX_im]; exact h)
    (curve_Ypair (arcX_normSq φ) (arcX_re φ)).2

end QOU.QBeta.FiveTwoDeformedSaddle
