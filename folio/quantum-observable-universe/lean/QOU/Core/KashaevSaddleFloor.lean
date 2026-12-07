import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.KashaevSaddleFloor — the saddle index `⌊5N/6⌋` is within `1/N` of `5/6`

Algebraic lemma extracted from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant`
(per-theorem strangler; owner ruling 2026-12-06, archimedean debt is real debt).
The content is an exact floor bound, stated multiplied out so it needs no division:
with `F = ⌊5N/6⌋`, `|(6F − 5N)·p| ≤ 6p` for every `p ≥ 0` (take `p = π`).

Generic ordered commutative ring; no `[Field]`, no `field_simp`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact floor bound, multiplied out: `|(6·⌊5N/6⌋ − 5N)·p| ≤ 6p` for `p ≥ 0`. -/
theorem saddleFloor_mul_abs_le (N : ℕ) {p : R} (hp : 0 ≤ p) :
    |(6 * ((5 * N / 6 : ℕ) : R) - 5 * N) * p| ≤ 6 * p := by
  have h1 : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h2 : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have h1R : 6 * ((5 * N / 6 : ℕ) : R) ≤ 5 * N := by exact_mod_cast h1
  have h2R : 5 * (N : R) < 6 * ((5 * N / 6 : ℕ) : R) + 6 := by exact_mod_cast h2
  rw [abs_le]
  constructor <;> nlinarith

/-- The saddle angle `θ = ⌊5N/6⌋·p/N` (here `θ·N = ⌊5N/6⌋·p`) is within `p/N` of `5p/6`,
stated multiplied out over a commutative ring: `|6θ − 5p|·N ≤ 6p`. -/
theorem saddleAngle_abs_mul_le (N : ℕ) {θ p : R} (hp : 0 ≤ p)
    (hθ : θ * N = ((5 * N / 6 : ℕ) : R) * p) :
    |6 * θ - 5 * p| * N ≤ 6 * p := by
  have h := saddleFloor_mul_abs_le (R := R) N hp
  have e : (6 * θ - 5 * p) * N = (6 * ((5 * N / 6 : ℕ) : R) - 5 * N) * p := by
    linear_combination 6 * hθ
  have hN : (0 : R) ≤ N := Nat.cast_nonneg N
  calc |6 * θ - 5 * p| * N = |(6 * θ - 5 * p) * N| := by
        rw [abs_mul, abs_of_nonneg hN]
    _ ≤ 6 * p := by rw [e]; exact h

/-- Division-free form over a commutative ring with the units `iN = 1/N`, `s = 1/6` supplied:
if `θ = ⌊5N/6⌋·p·iN` then `|θ − 5p·s| ≤ p·iN`. -/
theorem saddleAngle_abs_le_inv (N : ℕ) {θ p iN s : R} (hp : 0 ≤ p)
    (hθ : θ = ((5 * N / 6 : ℕ) : R) * p * iN) (hiN : iN * N = 1) (hiN0 : 0 ≤ iN)
    (hs : 6 * s = 1) (hs0 : 0 ≤ s) :
    |θ - 5 * p * s| ≤ p * iN := by
  have h := saddleAngle_abs_mul_le (R := R) N hp (θ := θ) (by rw [hθ]; linear_combination ((5 * N / 6 : ℕ) : R) * p * hiN)
  have e : θ - 5 * p * s = s * (6 * θ - 5 * p) := by linear_combination (-θ) * hs
  have h2 : |θ - 5 * p * s| = s * |6 * θ - 5 * p| := by rw [e, abs_mul, abs_of_nonneg hs0]
  have h3 : s * (|6 * θ - 5 * p| * N) ≤ s * (6 * p) := mul_le_mul_of_nonneg_left h hs0
  calc |θ - 5 * p * s| = s * (|6 * θ - 5 * p| * N) * iN := by
        rw [h2]; linear_combination (-(s * |6 * θ - 5 * p|)) * hiN
    _ ≤ s * (6 * p) * iN := mul_le_mul_of_nonneg_right h3 hiN0
    _ = p * iN := by linear_combination (p * iN) * hs

end QOU.Core
