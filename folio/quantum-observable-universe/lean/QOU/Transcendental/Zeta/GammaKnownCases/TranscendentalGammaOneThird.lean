import QOU.Transcendental.Zeta.GammaKnownCases.RohrlichLangDenominatorOfMem

/-!
# `GammaKnownCases`, step 11 of 14: `transcendental_gamma_one_third`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 transcendental_gamma_one_third
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- Chudnovsky gives the transcendence of `Γ(1/3)`. -/
theorem transcendental_gamma_one_third [h : ChudnovskyOneThird] :
    Transcendental ℚ (Gamma ((1 / 3 : ℚ) : ℂ)) := by
  simpa using h.algebraicIndependent.transcendental 1

end
end QOU.Transcendental.Zeta.GammaStandard
