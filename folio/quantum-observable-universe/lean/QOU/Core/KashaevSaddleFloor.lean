import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith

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

end QOU.Core
