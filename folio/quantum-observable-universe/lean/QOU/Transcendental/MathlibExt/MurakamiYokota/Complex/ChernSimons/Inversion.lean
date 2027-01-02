/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OffAxis.CLiTwoExtExp

/-!
# The inversion formula of the dilogarithm

Archimedean step: T1 `inversion`
-/

set_option autoImplicit false

open Complex QOU.MathlibExt

namespace MathlibExt.MurakamiYokota

/-- `Li₂(z) + Li₂(1/z) = -π²/6 - log(-z)²/2`. -/
theorem inversion {z : ℂ} (hz : z.im ≠ 0) :
    cLiTwoExt z + cLiTwoExt z⁻¹ = -(Real.pi : ℂ) ^ 2 / 6 - log (-z) ^ 2 / 2 := by
  have h := invCombo_eq (w := z) (Or.inr (by rw [Complex.neg_im]; exact neg_ne_zero.2 hz))
  unfold invCombo at h
  push_cast at h
  linear_combination h

end MathlibExt.MurakamiYokota
