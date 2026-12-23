import QOU.Transcendental.Zeta.WeilPositivity.ZeroMultNeZeroIff
import QOU.Transcendental.Zeta.WeilPositivity.RiemannXiNeZeroOfOneLeRe

/-!
# The zeros of `ξ` lie in the open critical strip

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 re_mem_of_zeroMult_ne_zero
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Complex

/-- The zeros of `ξ` lie in the open strip `0 < Re s < 1`. -/
theorem re_mem_of_zeroMult_ne_zero {ρ : ℂ} (h : zeroMult ρ ≠ 0) : 0 < ρ.re ∧ ρ.re < 1 := by
  rw [zeroMult_ne_zero_iff] at h
  constructor <;> by_contra hc <;> rw [not_lt] at hc
  · exact riemannXi_ne_zero_of_one_le_re (s := 1 - ρ) (by simpa using hc)
      ((riemannXi_one_sub ρ).trans h)
  · exact riemannXi_ne_zero_of_one_le_re hc h

end QOU.Transcendental.Zeta.Weil
