import QOU.Transcendental.Zeta.GammaKnownCases.TranscendentalGammaOneFourth

/-!
# `GammaKnownCases`, step 13 of 14: `transcendental_gamma_fifth_or`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 transcendental_gamma_fifth_or
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- Grinspan gives: `Γ(1/5)` or `Γ(2/5)` is transcendental. -/
theorem transcendental_gamma_fifth_or [h : GrinspanFifths] :
    Transcendental ℚ (Gamma ((1 / 5 : ℚ) : ℂ)) ∨ Transcendental ℚ (Gamma ((2 / 5 : ℚ) : ℂ)) := by
  obtain ⟨i, j, hij, hind⟩ := h.exists_pair
  have h0 := hind.transcendental 0
  have h1 := hind.transcendental 1
  fin_cases i <;> fin_cases j <;> simp_all

end
end QOU.Transcendental.Zeta.GammaStandard
