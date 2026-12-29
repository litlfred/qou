import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The Schottky relation on the line `Re τ = 1/2`: the algebra

The three products in the Schottky relation on Bring's half-plane are polynomials in theta
constants. On the line `Re τ = 1/2` these polynomials take the form of `products_line`, with real
`a`, `b`, `c`, `d`, `r` and `i² = -1`. The second and the third product are then nonnegative
(`second_nonneg`, `third_nonneg`), so their square roots are real, and the sign of the first one is
the sign of `4a² - r²` (`first_neg`). `box_bound` gives this sign from bounds for the theta
constants at one point; the bounds are in units of `10⁻³`, so that no division is needed.

Source: G. Riera and R. E. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154
(1992), 179–200, Theorem 3.
-/

set_option autoImplicit false

namespace MathlibExt.BringSchottkyLine

section Ring

variable {R : Type*} [CommRing R]

/-- The three products of the relation, from two elements of `R[i]` and an element of `R`. -/
theorem products_line {i : R} (hi : i ^ 2 = -1) (a b c d r : R) :
    ((a + b * i) + (a - b * i) + r) * ((c + d * i) + (c - d * i)) ^ 6 *
      ((a + b * i) + (a - b * i) - r) = (4 * a ^ 2 - r ^ 2) * (2 * c) ^ 6 ∧
    ((a + b * i) - (a - b * i) + r) * ((c - d * i) - (c + d * i)) ^ 6 *
      ((a + b * i) - (a - b * i) - r) = 64 * d ^ 6 * (4 * b ^ 2 + r ^ 2) ∧
    ((c + d * i) + (c - d * i)) ^ 4 * ((a + b * i) + (a - b * i) - r) ^ 4 =
      (2 * c) ^ 4 * (2 * a - r) ^ 4 := by
  refine ⟨by ring, ?_, by ring⟩
  linear_combination (64 * d ^ 6 * (4 * b ^ 2 * (i ^ 6 - i ^ 4 + i ^ 2 - 1) -
    r ^ 2 * (i ^ 4 - i ^ 2 + 1))) * hi

end Ring

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem second_nonneg (b d r : R) : 0 ≤ 64 * d ^ 6 * (4 * b ^ 2 + r ^ 2) := by positivity

theorem third_nonneg (a c r : R) : 0 ≤ (2 * c) ^ 4 * (2 * a - r) ^ 4 :=
  mul_nonneg ((by decide : Even 4).pow_nonneg _) ((by decide : Even 4).pow_nonneg _)

theorem first_neg {a c r : R} (h1 : 5 * |a| ≤ 1) (h2 : 1 ≤ r) (h3 : 0 < c) :
    (4 * a ^ 2 - r ^ 2) * (2 * c) ^ 6 < 0 := by
  refine mul_neg_of_neg_of_pos ?_ (by positivity)
  have h4 : (5 * |a|) ^ 2 ≤ 1 := pow_le_one₀ (by positivity) h1
  rw [mul_pow, sq_abs] at h4
  nlinarith [sq_nonneg a]

/-- A square root `x + iy` of a real number `ρ / 256` is real if `ρ ≥ 0` and is not real if
`ρ < 0`. -/
theorem im_root {x y ρ : R} (h1 : 256 * (x * x - y * y) = ρ) (h2 : 256 * (x * y + y * x) = 0) :
    (0 ≤ ρ → y = 0) ∧ (ρ < 0 → y ≠ 0) := by
  have h3 : x * y = 0 := by linarith [mul_comm x y]
  constructor
  · intro h0
    rcases mul_eq_zero.1 h3 with h4 | h4
    · rw [h4] at h1
      exact mul_self_eq_zero.1 (le_antisymm (by linarith) (mul_self_nonneg y))
    · exact h4
  · intro h0 h4
    rw [h4] at h1
    linarith [mul_self_nonneg x]

theorem box_mul {a b l u l' u' : R} (hl : 0 ≤ l) (hl' : 0 ≤ l') (h : l ≤ a ∧ a ≤ u)
    (h' : l' ≤ b ∧ b ≤ u') : l * l' ≤ a * b ∧ a * b ≤ u * u' :=
  ⟨mul_le_mul h.1 h'.1 hl' (hl.trans h.1),
    mul_le_mul h.2 h'.2 (hl'.trans h'.1) ((hl.trans h.1).trans h.2)⟩

/-- Bounds for the real parts of `B³ A` and `|B|² (B̄ A)`, `A = a₁ + i a₂`, `B = b₁ + i b₂`, in
units of `10⁻³`. -/
theorem box_bound {a₁ a₂ b₁ b₂ : R} (h1 : 1400 ≤ a₁ ∧ a₁ ≤ 1430) (h2 : 1390 ≤ a₂ ∧ a₂ ≤ 1420)
    (h3 : 1000 ≤ b₁ ∧ b₁ ≤ 1002) (h4 : 280 ≤ b₂ ∧ b₂ ≤ 281) :
    5 * |(b₁ ^ 3 - 3 * b₁ * b₂ ^ 2) * a₁ - (3 * b₁ ^ 2 * b₂ - b₂ ^ 3) * a₂| ≤ 10 ^ 12 ∧
      0 < (b₁ ^ 2 + b₂ ^ 2) * (b₁ * a₁ + b₂ * a₂) := by
  have z0 : (0 : R) ≤ 1000 := by norm_num
  have z1 : (0 : R) ≤ 280 := by norm_num
  have d1 := box_mul z0 z0 h3 h3
  have d2 := box_mul z1 z1 h4 h4
  have d3 := box_mul (by norm_num) z0 d1 h3
  have d4 := box_mul z0 (by norm_num) h3 d2
  have d5 := box_mul (by norm_num) z1 d1 h4
  have d6 := box_mul (by norm_num) z1 d2 h4
  have e1 : 760 * 10 ^ 6 ≤ b₁ ^ 3 - 3 * b₁ * b₂ ^ 2 ∧
      b₁ ^ 3 - 3 * b₁ * b₂ ^ 2 ≤ 773 * 10 ^ 6 := by
    constructor <;> linarith [d3.1, d3.2, d4.1, d4.2]
  have e2 : 817 * 10 ^ 6 ≤ 3 * b₁ ^ 2 * b₂ - b₂ ^ 3 ∧
      3 * b₁ ^ 2 * b₂ - b₂ ^ 3 ≤ 826 * 10 ^ 6 := by
    constructor <;> linarith [d5.1, d5.2, d6.1, d6.2]
  have g1 := box_mul (by norm_num) (by norm_num) e1 h1
  have g2 := box_mul (by norm_num) (by norm_num) e2 h2
  refine ⟨?_, ?_⟩
  · have : |(b₁ ^ 3 - 3 * b₁ * b₂ ^ 2) * a₁ - (3 * b₁ ^ 2 * b₂ - b₂ ^ 3) * a₂| ≤
        2 * 10 ^ 11 := abs_le.2 ⟨by linarith [g1.1, g2.2], by linarith [g1.2, g2.1]⟩
    linarith
  · have h5 : 0 < b₁ := lt_of_lt_of_le (by norm_num) h3.1
    have h6 : 0 < b₂ := lt_of_lt_of_le (by norm_num) h4.1
    have h7 : 0 < a₁ := lt_of_lt_of_le (by norm_num) h1.1
    have h8 : 0 < a₂ := lt_of_lt_of_le (by norm_num) h2.1
    positivity

end MathlibExt.BringSchottkyLine
