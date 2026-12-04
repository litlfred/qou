import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# QOU.Core.CuspExcursion — how far a vertical geodesic climbs a cusp (algebraic part)

Owner, 2026-12-04 (Carl): "where is approximation living on? still some geometric object
there. horns? what is growth rate?" and "lean formalize all this so we can connect".

The cusp of the modular surface is a horn: finite area, infinite length. A rational
`m/n` is a cusp; `g ∈ SL₂(ℤ)` with bottom row `(−n, m)` sends it to `∞`, and the point
`x + iy` of the vertical geodesic over `x` lands at height
`y / (n² ((x − m/n)² + y²))` (`QOU.Transcendental.Bridges.Liouville.CuspExcursion`).
With `d = x − m/n`, this height is at most `1 / (2 n² |d|)`, attained at `y = |d|`
(`cuspHeight_le`, `cuspHeight_at_abs`). So **a good rational approximation is a deep
excursion into the horn**: `|x − m/n| = n^{−μ}` gives a climb to height `n^{μ−2}/2`.
(Notation, owner 2026-12-04: `q` is the deformation parameter, rationals are `m/n`,
primes are `p₁, p₂, …`.)

Both statements are inequalities in an ordered field (AM–GM, `d² + y² ≥ 2|d|y`); the
geodesic, the group action and the irrationality exponent live behind the boundary.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CuspExcursion

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Height reached at the point `x + iy` after moving the cusp `m/n` to `∞`, written with
`d = x − m/n`: `y / (n² (d² + y²))`. -/
def cuspHeight (n d y : K) : K := y / (n ^ 2 * (d ^ 2 + y ^ 2))

/-- **The climb is bounded by `1/(2n²|d|)`.** -/
theorem cuspHeight_le {n d y : K} (hn : n ≠ 0) (hd : d ≠ 0) (hy : 0 < y) :
    cuspHeight n d y ≤ 1 / (2 * n ^ 2 * |d|) := by
  unfold cuspHeight
  have hq2 : 0 < n ^ 2 := by positivity
  have had : 0 < |d| := abs_pos.mpr hd
  have hden : 0 < n ^ 2 * (d ^ 2 + y ^ 2) := by positivity
  rw [div_le_div_iff₀ hden (by positivity)]
  have h : 2 * |d| * y ≤ d ^ 2 + y ^ 2 := by
    nlinarith [sq_nonneg (|d| - y), sq_abs d]
  nlinarith [mul_le_mul_of_nonneg_left h hq2.le]

/-- **The bound is attained at `y = |d|`.** -/
theorem cuspHeight_at_abs {n d : K} (hn : n ≠ 0) (hd : d ≠ 0) :
    cuspHeight n d |d| = 1 / (2 * n ^ 2 * |d|) := by
  unfold cuspHeight
  have had : |d| ≠ 0 := abs_ne_zero.mpr hd
  rw [sq_abs]
  field_simp
  rw [sq_abs]
  ring

end QOU.Core.CuspExcursion
