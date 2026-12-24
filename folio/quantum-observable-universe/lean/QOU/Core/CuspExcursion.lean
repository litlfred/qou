import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith

/-!
# QOU.Core.CuspExcursion — how far a vertical geodesic climbs a cusp (algebraic part)

Owner, 2026-12-04 (Carl): "where is approximation living on? still some geometric object
there. horns? what is growth rate?" and "lean formalize all this so we can connect".

The cusp of the modular surface is a horn: finite area, infinite length. A rational
`m/n` is a cusp; `g ∈ SL₂(ℤ)` with bottom row `(−n, m)` sends it to `∞`, and the point
`x + iy` of the vertical geodesic over `x` lands at height
`y / (n² ((x − m/n)² + y²))` (`QOU.Transcendental.Bridges.Liouville.CuspExcursion`).
With `d = x − m/n`, this height is at most `1 / (2 n² |d|)`, attained at `y = |d|`
(`climb_le`, `climb_at_abs` here, with the denominator cleared; the quotient
`cuspHeight` itself is formed at the real place in the bridge). So **a good rational approximation is a deep
excursion into the horn**: `|x − m/n| = n^{−μ}` gives a climb to height `n^{μ−2}/2`.
(Notation, owner 2026-12-04: `q` is the deformation parameter, rationals are `m/n`,
primes are `p₁, p₂, …`.)

Both statements hold over any ordered commutative ring (AM–GM, `d² + y² ≥ 2|d|y`); the
geodesic, the group action and the irrationality exponent live behind the boundary.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CuspExcursion

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- AM–GM in an ordered commutative ring: `2|d|y ≤ d² + y²`. -/
theorem two_abs_mul_le (d y : R) : 2 * |d| * y ≤ d ^ 2 + y ^ 2 := by
  nlinarith [sq_nonneg (|d| - y), sq_abs d, le_abs_self y, abs_nonneg d, sq_nonneg (|d| + y)]

/-- **The climb is bounded**, denominators cleared: `y · 2n²|d| ≤ n²(d² + y²)`, i.e. the
height `y / (n²(d² + y²))` is at most `1/(2n²|d|)`. -/
theorem climb_le (n d y : R) : y * (2 * n ^ 2 * |d|) ≤ n ^ 2 * (d ^ 2 + y ^ 2) := by
  nlinarith [mul_le_mul_of_nonneg_left (two_abs_mul_le d y) (sq_nonneg n)]

/-- **The bound is attained at `y = |d|`.** -/
theorem climb_at_abs (n d : R) : |d| * (2 * n ^ 2 * |d|) = n ^ 2 * (d ^ 2 + |d| ^ 2) := by
  rw [sq_abs]; nlinarith [sq_abs d]

end QOU.Core.CuspExcursion
