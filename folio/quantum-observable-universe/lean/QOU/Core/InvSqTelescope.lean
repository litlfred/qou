import Mathlib.Tactic

/-!
# The telescoping majorant `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)`

Moved out of `QOU.Transcendental.InvSquareRateLocatedCut` by the per-theorem strangler
(name and namespace unchanged): an ordered-field inequality, no limit.
-/

set_option autoImplicit false

namespace QOU.Transcendental.InvSquareRateLocatedCut

/-- `1/(k+1)² ≤ 2/(k+1) − 2/(k+2)`: the telescoping majorant. -/
theorem inv_sq_le_telescope (k : ℝ) (hk : 0 ≤ k) :
    1 / (k + 1) ^ 2 ≤ 2 / (k + 1) - 2 / (k + 2) := by
  have h1 : 0 < k + 1 := by linarith
  have h2 : 0 < k + 2 := by linarith
  rw [div_sub_div _ _ h1.ne' h2.ne', div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

end QOU.Transcendental.InvSquareRateLocatedCut
