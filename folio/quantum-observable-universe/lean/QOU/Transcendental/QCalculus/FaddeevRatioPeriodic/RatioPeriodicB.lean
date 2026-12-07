import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.RatioShiftBinv

/-!
# `FaddeevRatioPeriodic`, step 3 of 9: `ratio_periodic_b`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 ratio_periodic_b
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- Period form of `ratio_shift_b`: the ratio is `ib`-periodic off the prefactor
zeros. (Re-centred at `w = z + ib/2`, so the two shifted arguments become `w` and
`w - ib`.) -/
theorem ratio_periodic_b (hΦ : FaddeevPhi b Φ) (hΨ : FaddeevPhi b Ψ) (w : ℂ)
    (hA : 1 + Complex.exp (2 * (Real.pi : ℂ) * b * (w - I * (b / 2))) ≠ 0) :
    Ψ (w - I * b) / Φ (w - I * b) = Ψ w / Φ w := by
  have h := ratio_shift_b hΦ hΨ (w - I * (b / 2)) hA
  have e1 : w - I * (b / 2) - I * (b / 2) = w - I * b := by ring
  have e2 : w - I * (b / 2) + I * (b / 2) = w := by ring
  rwa [e1, e2] at h

end QOU.Mathlib.FaddeevRatioPeriodic
