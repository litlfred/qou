import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.RatioPeriodicB

/-!
# `FaddeevRatioPeriodic`, step 4 of 9: `ratio_periodic_binv`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 ratio_periodic_binv
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- Period form of `ratio_shift_binv`. -/
theorem ratio_periodic_binv (hΦ : FaddeevPhi b Φ) (hΨ : FaddeevPhi b Ψ) (w : ℂ)
    (hA : 1 + Complex.exp (2 * (Real.pi : ℂ) * (w - I / (2 * b)) / b) ≠ 0) :
    Ψ (w - I / b) / Φ (w - I / b) = Ψ w / Φ w := by
  have h := ratio_shift_binv hΦ hΨ (w - I / (2 * b)) hA
  have e1 : w - I / (2 * b) - I / (2 * b) = w - I / b := by ring
  have e2 : w - I / (2 * b) + I / (2 * b) = w := by ring
  rwa [e1, e2] at h

/-! ### 2. The prefactor zero sets are nowhere dense -/

end QOU.Mathlib.FaddeevRatioPeriodic
