import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The real part of a non-real root of the `μ` cubic is below one, over an ordered ring

The algebraic core of `tau_root_re_lt_one` in
`QOU.Transcendental.MassTheory.BlochWignerPositive`. Writing a root of
`s³ − 6s² + 8s − 4` as `s = x + iy`, the real and imaginary parts of the cubic are

* `x³ − 3xy² − 6(x² − y²) + 8x − 4 = 0`,
* `y (3x² − y² − 12x + 8) = 0`.

If `0 < y`, the second gives `y² = 3x² − 12x + 8`; substituting in the first leaves
`4(2x³ − 12x² + 22x − 11) = 0`, and that cubic has no root `x ≥ 1` at which
`3x² − 12x + 8` is positive. So `x < 1`. Stated over any strictly ordered commutative
ring, with the two parts as hypotheses; the complex theorem takes them from `Re` and `Im`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.MuCubicRootRealPart

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **`x < 1` at a root of the `μ` cubic with positive imaginary part**, from its real
and imaginary parts. -/
theorem re_lt_one_of_parts {x y : R} (hy : 0 < y)
    (hre : x ^ 3 - 3 * x * y ^ 2 - 6 * (x ^ 2 - y ^ 2) + 8 * x - 4 = 0)
    (him : y * (3 * x ^ 2 - y ^ 2 - 12 * x + 8) = 0) :
    x < 1 := by
  have hy2 : y ^ 2 = 3 * x ^ 2 - 12 * x + 8 := by
    have := (mul_eq_zero.1 him).resolve_left hy.ne'
    linear_combination -this
  have hg : 4 * (2 * x ^ 3 - 12 * x ^ 2 + 22 * x - 11) = 0 := by
    rw [hy2] at hre
    linear_combination -hre
  by_contra hx
  push_neg at hx
  have hpos : 0 < 3 * x ^ 2 - 12 * x + 8 := by rw [← hy2]; positivity
  nlinarith [sq_nonneg (x - 2), sq_nonneg (x - 3)]

end QOU.Core.MuCubicRootRealPart
