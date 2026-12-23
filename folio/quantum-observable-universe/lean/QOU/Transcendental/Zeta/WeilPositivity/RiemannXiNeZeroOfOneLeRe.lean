import QOU.Core.RiemannXiAlgebra
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# `ξ` does not vanish to the right of the strip

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 riemannXi_ne_zero_of_one_le_re
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Complex

/-- `ξ` has no zero with `Re s ≥ 1`. -/
theorem riemannXi_ne_zero_of_one_le_re {s : ℂ} (hs : 1 ≤ s.re) : riemannXi s ≠ 0 := by
  intro h
  have h1 : s ≠ 1 := by rintro rfl; rw [riemannXi_one] at h; norm_num at h
  have h0 : s ≠ 0 := by rintro rfl; norm_num at hs
  have hΛ : completedRiemannZeta s = 0 := by
    rw [riemannXi_eq h0 h1] at h
    simpa [h0, sub_ne_zero.mpr h1] using h
  exact riemannZeta_ne_zero_of_one_le_re hs (by rw [riemannZeta_def_of_ne_zero h0, hΛ, zero_div])

end QOU.Transcendental.Zeta.Weil
