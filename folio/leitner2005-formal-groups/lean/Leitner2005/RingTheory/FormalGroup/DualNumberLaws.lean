-- TODO upstream: Mathlib.RingTheory.FormalGroup.DualNumberLaws
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Tactic.LinearCombination

/-!
# Chapter 7 of the 2005 thesis: the examples over `𝔽_p[ε]/ε²`

F. C. Leitner, *Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic*,
thesis, U. Arizona 2005, Ch. 7 (Concluding Remarks). The thesis gives two non-commutative
one-dimensional formal group laws over `k = 𝔽_p[ε]/ε²`,
`F(X, Y) = X + Y + ε X Y^p` and `F'(X, Y) = X + Y + ε X^p Y`, and states that the construction of
Chapter 6 turns them into the commutative laws `X + Y` and `H(X, Y) = X + Y + ε X^p Y^p`.

This file checks the editor's claims recorded in the folio block
`ex:non-commutative-one-dimensional`:

* `F`, `F'` and `H` are associative (`F_assoc`, `F'_assoc`, `H_assoc`);
* for `p` odd, `φ(X) = X − ½ ε X^{2p}` carries `H` to the additive law (`H_iso_additive`), so
  both commutative approximations are isomorphic to `𝔾_a`.

The identities are stated for elements of any commutative ring `A` of characteristic `p` with
`ε² = 0`. Taking `A = k[X, Y, Z]` (or the power-series ring) gives the formal group laws. That the
Chapter 6 construction yields these laws is not formalised here.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Ch. 7.
-/

namespace FormalGroup.DualNumber

variable {A : Type*} [CommRing A] (p : ℕ) [Fact p.Prime] [CharP A p] (ε : A)

/-- `F(X, Y) = X + Y + ε X Y^p`. -/
def F (x y : A) : A := x + y + ε * x * y ^ p

/-- `F'(X, Y) = X + Y + ε X^p Y`, the opposite law of `F`. -/
def F' (x y : A) : A := x + y + ε * x ^ p * y

/-- `H(X, Y) = X + Y + ε X^p Y^p`. -/
def H (x y : A) : A := x + y + ε * x ^ p * y ^ p

variable {p ε}

theorem eps_pow_p (hε : ε ^ 2 = 0) : ε ^ p = 0 := by
  have hp : 2 ≤ p := (Fact.out : p.Prime).two_le
  rw [show p = 2 + (p - 2) by omega, pow_add, hε, zero_mul]

/-- In characteristic `p` with `ε² = 0`, `(a + b + ε c)^p = a^p + b^p`. -/
theorem pow_p_add_add_eps (hε : ε ^ 2 = 0) (a b c : A) :
    (a + b + ε * c) ^ p = a ^ p + b ^ p := by
  rw [add_pow_char, add_pow_char, mul_pow, eps_pow_p hε, zero_mul, add_zero]

theorem F_assoc (hε : ε ^ 2 = 0) (x y z : A) :
    F p ε (F p ε x y) z = F p ε x (F p ε y z) := by
  unfold F
  rw [mul_assoc ε y, pow_p_add_add_eps hε]
  linear_combination (x * y ^ p * z ^ p) * hε

theorem F'_assoc (hε : ε ^ 2 = 0) (x y z : A) :
    F' p ε (F' p ε x y) z = F' p ε x (F' p ε y z) := by
  unfold F'
  rw [mul_assoc ε (x ^ p), pow_p_add_add_eps hε]
  linear_combination (-(x ^ p * y ^ p * z)) * hε

/-- `F` and `F'` are opposite laws: `F'(x, y) = F(y, x)`. -/
theorem F'_eq_F_swap (x y : A) : F' p ε x y = F p ε y x := by
  unfold F F'; ring

theorem H_comm (x y : A) : H p ε x y = H p ε y x := by
  unfold H; ring

theorem H_assoc (hε : ε ^ 2 = 0) (x y z : A) :
    H p ε (H p ε x y) z = H p ε x (H p ε y z) := by
  unfold H
  rw [mul_assoc ε (x ^ p), pow_p_add_add_eps hε, mul_assoc ε (y ^ p), pow_p_add_add_eps hε]
  ring

/-- For `p` odd (`2` invertible, `h = ½`), `φ(x) = x − h ε x^{2p}` satisfies
`φ(H(x, y)) = φ(x) + φ(y)`: `H` is isomorphic to the additive law. -/
theorem H_iso_additive (hε : ε ^ 2 = 0) (h : A) (h2 : 2 * h = 1) (x y : A) :
    let φ : A → A := fun t => t - h * ε * t ^ (2 * p)
    φ (H p ε x y) = φ x + φ y := by
  intro φ
  simp only [φ, H]
  rw [pow_mul', mul_assoc ε (x ^ p), pow_p_add_add_eps hε]
  have e : (x ^ p + y ^ p) ^ 2 = x ^ (2 * p) + 2 * x ^ p * y ^ p + y ^ (2 * p) := by ring
  rw [e]
  linear_combination (-(x ^ p * y ^ p * ε)) * h2

end FormalGroup.DualNumber
