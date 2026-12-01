/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt

set_option autoImplicit false

/-!
# `Real.rpow ↔ Real.sqrt` bridges for QOU substrate computations (transcendental boundary)

Relocated behind `QOU/Transcendental/` under bean `qou-dk7p`. Provides the conversion lemmas
needed when closed forms are stated in `Real.rpow` half-integer-exponent form and reduced to
polynomial-in-`Real.sqrt q` identities.
-/

namespace QOU.MathlibExt.RpowAlgebra

/-- `q^{1/2} = sqrt(q)` for `q ≥ 0`. -/
theorem rpow_half (q : ℝ) (_hq : 0 ≤ q) :
    q ^ ((1 : ℝ) / 2) = Real.sqrt q :=
  (Real.sqrt_eq_rpow q).symm

/-- `q^{-1/2} = (sqrt q)⁻¹` for `q > 0`. -/
theorem rpow_neg_half (q : ℝ) (hq : 0 < q) :
    q ^ ((-1 : ℝ) / 2) = (Real.sqrt q)⁻¹ := by
  rw [show ((-1 : ℝ) / 2) = -((1 : ℝ) / 2) by ring]
  rw [Real.rpow_neg (le_of_lt hq), rpow_half q (le_of_lt hq)]

/-- `(sqrt q)^2 = q` for `q ≥ 0`. -/
theorem sqrt_sq_eq (q : ℝ) (hq : 0 ≤ q) :
    (Real.sqrt q) ^ 2 = q := by
  rw [sq, Real.mul_self_sqrt hq]

/-- `q^{5/2} = (sqrt q)^5` for `q ≥ 0`. -/
theorem rpow_five_half (q : ℝ) (hq : 0 ≤ q) :
    q ^ ((5 : ℝ) / 2) = (Real.sqrt q) ^ 5 := by
  have h_decomp : ((5 : ℝ) / 2) = 2 + (1 : ℝ) / 2 := by ring
  rw [h_decomp]
  rcases eq_or_lt_of_le hq with rfl | hq_pos
  · rw [Real.sqrt_zero, Real.zero_rpow (by norm_num : (2 + (1 : ℝ) / 2) ≠ 0)]; norm_num
  · rw [Real.rpow_add hq_pos]
    rw [rpow_half q hq]
    have : q ^ (2 : ℝ) = (Real.sqrt q) ^ 4 := by
      rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num]
      rw [Real.rpow_natCast]
      rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul]
      rw [sqrt_sq_eq q hq]
    rw [this]
    ring

end QOU.MathlibExt.RpowAlgebra
