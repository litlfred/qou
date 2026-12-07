import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.RatioShiftB

/-!
# `FaddeevRatioPeriodic`, step 2 of 9: `ratio_shift_binv`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 ratio_shift_binv
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- The modular-dual half. The guard is already in the `FaddeevPhi` axiom. -/
theorem ratio_shift_binv (hΦ : FaddeevPhi b Φ) (hΨ : FaddeevPhi b Ψ) (z : ℂ)
    (hA : 1 + Complex.exp (2 * (Real.pi : ℂ) * z / b) ≠ 0) :
    Ψ (z - I / (2 * b)) / Φ (z - I / (2 * b))
      = Ψ (z + I / (2 * b)) / Φ (z + I / (2 * b)) := by
  rw [hΦ.shift_binv z hA, hΨ.shift_binv z hA]
  exact mul_div_mul_left _ _ hA

end QOU.Mathlib.FaddeevRatioPeriodic
