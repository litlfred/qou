import QOU.Transcendental.Zeta.GammaKnownCases.TranscendentalGammaOneThird

/-!
# `GammaKnownCases`, step 12 of 14: `transcendental_gamma_one_fourth`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 transcendental_gamma_one_fourth
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- Chudnovsky gives the transcendence of `Γ(1/4)`. -/
theorem transcendental_gamma_one_fourth [h : ChudnovskyOneFourth] :
    Transcendental ℚ (Gamma ((1 / 4 : ℚ) : ℂ)) := by
  simpa using h.algebraicIndependent.transcendental 1

end
end QOU.Transcendental.Zeta.GammaStandard
