import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic

/-!
# `OneLoopPrefactorInvariance`, step 1 of 9: `law_inverts`

Split from `QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 law_inverts
-/

namespace OneLoopPrefactorInvariance
open Real

/-- **The law inverts.**  For positive `τ` and `c`, `c = √(1/(2τ))` and
`τ = 1/(2c²)` say the same thing.  Stated separately because it is the only
step in `vdv_c_sigma_iff_tau` that is about the law rather than the constant. -/
theorem law_inverts {t c : ℝ} (ht : 0 < t) (hc : 0 < c) :
    c = Real.sqrt (1 / (2 * t)) ↔ t = 1 / (2 * c ^ 2) := by
  have h2t : (0:ℝ) < 2 * t := by linarith
  constructor
  · intro h
    have hsq : c ^ 2 = 1 / (2 * t) := by
      rw [h]; exact Real.sq_sqrt (le_of_lt (by positivity))
    rw [hsq]
    field_simp
  · intro h
    have hc2 : (0:ℝ) < c ^ 2 := by positivity
    have : 1 / (2 * t) = c ^ 2 := by
      rw [h]; field_simp
    rw [this, Real.sqrt_sq hc.le]
end OneLoopPrefactorInvariance
