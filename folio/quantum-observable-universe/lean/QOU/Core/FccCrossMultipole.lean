import Mathlib.Tactic

/-!
# The cube-cross multipole tower: the fifth-order truncation of `(1 + u)^{-1/2}`

Algebraic layer of step 3 of bean qou-ver3 (block `prop:fcc-site-sum-ball-limit`). For a separation
`z` and an offset `w` inside two cube crosses, `|z + w|² = |z|²(1 + u)` with
`u = (2 z·w + |w|²)/|z|²`, so `1/|z + w| = |z|⁻¹ (1 + u)^{-1/2}`. The degree-4 truncation
`p4(u)/128` of `(1 + u)^{-1/2}` has rational coefficients `binom(-1/2, k)`, and its error is fifth order
in `u` by a ring identity, with no series and no limit:

* `p4_sq_identity` (commutative ring): `(1 + u)·p4(u)² − 128² = u⁵·q4(u)`.
* `truncation_bound` (ordered ring): if `s ≥ 0`, `s² = 1 + u` and `|u| ≤ 1/2`, then
  `|128 − s·p4(u)| ≤ 83·|u|⁵`. At `ℝ`, `s = |z + w|/|z|`.

Averaged over the cube cross, the terms of `p4` of order at most 4 in `w` give `1/|z|` exactly plus the
cubic harmonic `(19/480)(35 Σ zᵢ⁴ − 21|z|⁴)/|z|⁹` (orders 1–3 cancel by `QOU.Nuclear.FccBallCoulombLimit.
cross_first_moment` and `cross_second_moment`); every other term is `O(|z|⁻⁶)`.

No measured value appears.
-/

namespace QOU.Nuclear.FccBallCoulombLimit

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `128 ×` the degree-4 truncation of `(1+u)^{-1/2}`. -/
def p4 (u : K) : K := 128 - 64 * u + 48 * u ^ 2 - 40 * u ^ 3 + 35 * u ^ 4

/-- The quotient in `(1+u)·p4² − 128² = u⁵·q4`. -/
def q4 (u : K) : K := 8064 - 3360 * u + 2160 * u ^ 2 - 1575 * u ^ 3 + 1225 * u ^ 4

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem p4_sq_identity (u : K) : (1 + u) * p4 u ^ 2 - 128 ^ 2 = u ^ 5 * q4 u := by
  unfold p4 q4; ring

theorem p4_pos (u : K) (h2 : 2 * u ≤ 1) : 0 < p4 u := by
  unfold p4; nlinarith [sq_nonneg u, sq_nonneg (u ^ 2), mul_nonneg (sq_nonneg u) (sq_nonneg u)]

theorem abs_q4_le (u : K) (h1 : -1 ≤ 2 * u) (h2 : 2 * u ≤ 1) : |q4 u| ≤ 10624 := by
  unfold q4
  have hu : |u| ≤ 1 := by rw [abs_le]; constructor <;> linarith
  have hu2 : u ^ 2 ≤ 1 := by nlinarith [abs_nonneg u, sq_abs u]
  have hu3 : |u ^ 3| ≤ 1 := by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) hu
  have hu4 : u ^ 4 ≤ 1 := by nlinarith
  rw [abs_le] at hu hu3 ⊢
  constructor <;> nlinarith [sq_nonneg u, sq_nonneg (u ^ 2)]

/-- **The truncation error is fifth order.** If `s ≥ 0`, `s² = 1 + u` and `|u| ≤ 1/2`, then
`|128 − s·p4(u)| ≤ 83·|u|⁵`. (At `ℝ`, `s = √(1+u)`: `1/s = p4(u)/128 + O(u⁵)`.) -/
theorem truncation_bound (u s : K) (hs : 0 ≤ s) (hss : s ^ 2 = 1 + u) (h1 : -1 ≤ 2 * u)
    (h2 : 2 * u ≤ 1) : |128 - s * p4 u| ≤ 83 * |u| ^ 5 := by
  have hp := p4_pos u h2
  have hq := abs_q4_le u h1 h2
  have hden : 128 ≤ 128 + s * p4 u := by nlinarith [mul_nonneg hs hp.le]
  have key : (128 - s * p4 u) * (128 + s * p4 u) = -(u ^ 5 * q4 u) := by
    rw [← p4_sq_identity]; linear_combination (-(p4 u) ^ 2) * hss
  have habs : |128 - s * p4 u| * (128 + s * p4 u) = |u| ^ 5 * |q4 u| := by
    rw [← abs_of_pos (by linarith : (0:K) < 128 + s * p4 u), ← abs_mul, key, abs_neg, abs_mul,
      abs_pow]
  have h5 : 0 ≤ |u| ^ 5 := by positivity
  nlinarith [abs_nonneg (128 - s * p4 u)]

end QOU.Nuclear.FccBallCoulombLimit
