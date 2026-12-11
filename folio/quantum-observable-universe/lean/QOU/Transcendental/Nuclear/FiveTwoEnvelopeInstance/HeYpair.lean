import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.DVdyYpairSndEqZero

/-!
# `FiveTwoEnvelopeInstance`, step 27 of 61: `he_Ypair`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 he_Ypair
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`heⱼ` at BOTH pair branches, for every `Y′`.**

`∂V/∂y` is zero there, so the envelope condition holds outright rather than by
`Y′` being annihilated — stronger than `hasDerivAt_envelopeS` asks for, and
strictly easier to use. Together with `re_dVdy_mul_eq_zero_of_real` at the real
branch, this discharges all three of `he₁ he₂ he₃`.

⚠ `Ico 0 π`, never `Icc`. At `φ = π` this is **FALSE** — `argSum = 2π` there
(Route 38 G15), for exactly the reason `VSide` fails: `x·y = 2.2469796` lands on
Li₂'s cut, so `arg(1−xy)` and `arg(1−y/x)` are both `π` instead of cancelling. -/
theorem he_Ypair {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ) (hhi : φ < Real.pi)
    (Y' : ℂ) :
    (dVdy (arcX φ) ((Ypair φ).1) * Y').re = 0
      ∧ (dVdy (arcX φ) ((Ypair φ).2) * Y').re = 0 := by
  constructor
  · rw [dVdy_Ypair_fst_eq_zero h hlo hhi, zero_mul, Complex.zero_re]
  · rw [dVdy_Ypair_snd_eq_zero h hlo hhi, zero_mul, Complex.zero_re]

end QOU.QBeta.FiveTwoDeformedSaddle
