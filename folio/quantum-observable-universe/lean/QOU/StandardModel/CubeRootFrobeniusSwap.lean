import Mathlib.Tactic

/-!
# Frobenius at p acts on cube roots of unity by the residue of p mod 3

Companion to audit addendum 13. For `x³ = 1`, the p-power map `x ↦ x^p` depends only on `p mod 3`:
trivial when `p ≡ 1`, and the swap `x ↦ x²` (exchanging the two primitive roots) when `p ≡ 2`.
This is the local face of the sign bit: at a prime `p ≡ 2 (mod 3)` (and at the real place, where
the same swap is complex conjugation) the two primitive roots are exchanged. Pure algebra over
a commutative monoid; no claim about the Prym class.
-/

namespace QOU.StandardModel.CubeRootFrobeniusSwap

variable {R : Type*} [CommMonoid R]

theorem pow_eq_pow_mod_three {x : R} (h3 : x ^ 3 = 1) (n : ℕ) : x ^ n = x ^ (n % 3) := by
  conv_lhs => rw [← Nat.div_add_mod n 3, pow_add, pow_mul, h3, one_pow, one_mul]

/-- `p ≡ 1 (mod 3)`: Frobenius fixes every cube root of unity. -/
theorem frob_fixes_of_mod_one {x : R} (h3 : x ^ 3 = 1) {p : ℕ} (hp : p % 3 = 1) :
    x ^ p = x := by
  rw [pow_eq_pow_mod_three h3, hp, pow_one]

/-- `p ≡ 2 (mod 3)`: Frobenius sends `x` to `x²`, the other primitive root. -/
theorem frob_swaps_of_mod_two {x : R} (h3 : x ^ 3 = 1) {p : ℕ} (hp : p % 3 = 2) :
    x ^ p = x ^ 2 := by
  rw [pow_eq_pow_mod_three h3, hp]

end QOU.StandardModel.CubeRootFrobeniusSwap
