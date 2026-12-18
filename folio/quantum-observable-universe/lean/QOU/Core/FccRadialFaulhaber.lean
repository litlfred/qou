import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

/-!
# The radial cap profile summed over a row: an exact Faulhaber identity

For the radial lattice-point estimate behind the `A^(-2/3)` coefficient `5M/3` of
`prop:fcc-site-sum-ball-limit` (bean qou-5m3c), the profile of the ball `|x| ≤ R` integrated over
the other two coordinates is, up to the factor `π/6`, the polynomial `R³ − 3R y² + 2|y|³` in the
remaining coordinate `y`. Its sum over the integers `|y| ≤ m` is exact, by Faulhaber:
with `t = R − m`,

  `R³ + 2 ∑_{y=1}^{m} (R³ − 3R y² + 2y³) = R⁴ − R t (2t − 1)(t − 1) + t²(t − 1)²`.

Since `∫_{−R}^{R} (R³ − 3R y² + 2|y|³) dy = R⁴`, the lattice sum misses the integral by
`−R t(2t−1)(t−1) + t²(t−1)²`, which is `O(R)` when `0 ≤ t < 1`. The identity holds in every
commutative ring: no division, no analysis.
-/

open Finset

namespace QOU.Core.FccRadialFaulhaber

/-- **Faulhaber for the radial profile.** -/
theorem radial_profile_sum {A : Type*} [CommRing A] (R : A) (m : ℕ) :
    R ^ 3 + 2 * ∑ y ∈ range m, (R ^ 3 - 3 * R * ((y : A) + 1) ^ 2 + 2 * ((y : A) + 1) ^ 3) =
      R ^ 4 - R * (R - m) * (2 * (R - m) - 1) * (R - m - 1) + (R - m) ^ 2 * (R - m - 1) ^ 2 := by
  induction m with
  | zero => simp; ring
  | succ m ih =>
    rw [sum_range_succ, mul_add, ← add_assoc, ih]; push_cast; ring

end QOU.Core.FccRadialFaulhaber
