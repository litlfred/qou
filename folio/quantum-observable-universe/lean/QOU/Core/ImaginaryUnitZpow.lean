import Mathlib.Analysis.Complex.Basic

/-!
# `i ^ (4n + 1) = i`

Moved out of `QOU.Transcendental.TwistFillingNZ` by the per-theorem strangler (name and
namespace unchanged): `i⁴ = 1` in `ℂ`, no limit.
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingNZ

open Complex

theorem I_zpow_four_mul_add_one (n : ℤ) : I ^ (4 * n + 1) = I := by
  rw [zpow_add₀ Complex.I_ne_zero, zpow_mul, zpow_one]
  have : I ^ (4 : ℤ) = 1 := by
    rw [show (4 : ℤ) = ((4 : ℕ) : ℤ) by rfl, zpow_natCast, Complex.I_pow_four]
  rw [this, one_zpow, one_mul]

end QOU.Transcendental.TwistFillingNZ
