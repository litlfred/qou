import QOU.Transcendental.Zeta.WeilPositivity.ZeroMultNeZeroIff
import Mathlib.NumberTheory.LSeries.Nonvanishing

/-!
# The zeros of `ξ` lie in the open critical strip

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 re_mem_of_zeroMult_ne_zero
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

/-- The zeros of `ξ` lie in the open strip `0 < Re s < 1`. -/
theorem re_mem_of_zeroMult_ne_zero {ρ : ℂ} (h : zeroMult ρ ≠ 0) : 0 < ρ.re ∧ ρ.re < 1 := by
  rw [zeroMult_ne_zero_iff] at h
  constructor <;> by_contra hc <;> rw [not_lt] at hc
  · exact riemannXi_ne_zero_of_one_le_re (s := 1 - ρ) (by simpa using hc)
      ((riemannXi_one_sub ρ).trans h)
  · exact riemannXi_ne_zero_of_one_le_re hc h

end QOU.Transcendental.Zeta.Weil
