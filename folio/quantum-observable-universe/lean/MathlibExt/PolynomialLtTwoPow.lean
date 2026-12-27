import Mathlib.Tactic

/-!
# A polynomial is below a power of two somewhere

For all natural numbers `C` and `m` there is a `k` with `C (k + 1)^m < 2^k`
(`exists_poly_lt_two_pow`), proved with natural numbers only. An affine function of `t` is below
`2^t` at some `t` (`exists_affine_lt_two_pow`); at `k = 2^t − 1` the polynomial bound is
`C · 2^{tm} < 2^{C + tm}`, and the exponent `C + tm` is affine in `t`.
-/

namespace MathlibExt.PolynomialLtTwoPow

/-- An affine function of `t` is eventually below `2 ^ t`. -/
theorem exists_affine_lt_two_pow (a b : ℕ) : ∃ t : ℕ, a + b * t < 2 ^ t := by
  set s := a + 2 * b + 1 with hs
  refine ⟨2 * s, ?_⟩
  have h1 : s < 2 ^ s := Nat.lt_two_pow_self
  have h2 : 2 ^ (2 * s) = 2 ^ s * 2 ^ s := by rw [two_mul, pow_add]
  rw [h2]
  have h3 : (s + 1) * (s + 1) ≤ 2 ^ s * 2 ^ s := Nat.mul_le_mul h1 h1
  nlinarith

/-- Every polynomial bound `C (k + 1)^m` is beaten by `2 ^ k` at some `k`. -/
theorem exists_poly_lt_two_pow (C m : ℕ) : ∃ k : ℕ, C * (k + 1) ^ m < 2 ^ k := by
  obtain ⟨t, ht⟩ := exists_affine_lt_two_pow (C + 1) m
  have hpos : 0 < 2 ^ t := Nat.pos_of_ne_zero (by positivity)
  refine ⟨2 ^ t - 1, ?_⟩
  have hk : 2 ^ t - 1 + 1 = 2 ^ t := Nat.sub_add_cancel hpos
  rw [hk, ← pow_mul]
  have hC : C < 2 ^ C := Nat.lt_two_pow_self
  have hle : C + t * m ≤ 2 ^ t - 1 := by
    have : C + t * m < 2 ^ t := by nlinarith
    omega
  calc C * 2 ^ (t * m) < 2 ^ C * 2 ^ (t * m) :=
        Nat.mul_lt_mul_of_pos_right hC (by positivity)
    _ = 2 ^ (C + t * m) := by rw [pow_add]
    _ ≤ 2 ^ (2 ^ t - 1) := Nat.pow_le_pow_right (by norm_num) hle

end MathlibExt.PolynomialLtTwoPow
