import Mathlib.Tactic

/-!
# The 5₂ argument sector: the ordered-ring core

Ordered-ring half of `QOU.Transcendental.Nuclear.FiveTwoArgSector` (per-theorem strangler,
shard S1-nuclear). Same namespace, so every old name still resolves.

With `y₂ = a + b i` the upper member of the conjugate pair, `R = a² + b²`, `c = cos φ`,
`s = sin φ`, the Vieta relations `2cR = 1 + 2aR` and `2a(R − 1) = R² − R − 1` force `R > 1` and
Route 27's obligation `s·a < c·b`. Both are statements about an ordered commutative ring: the
cosine and sine enter only through `c² + s² = 1` and `s > 0`. The arguments, the branch window
and the complex wrappers stay in the transcendental file.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The bridge: on the constraint set `(s·a)² − (c·b)² = a² − c²R`, so the sign of
`a² − c²R` decides `s·a` against `c·b` once their own signs are known. -/
theorem sq_gap {a b c s R : K} (hR : R = a ^ 2 + b ^ 2) (hcs : c ^ 2 + s ^ 2 = 1) :
    (s * a) ^ 2 - (c * b) ^ 2 = a ^ 2 - c ^ 2 * R := by
  linear_combination a ^ 2 * hcs + c ^ 2 * hR

/-- From `v² < u²` with `u, v < 0`, conclude `u < v`. -/
theorem lt_of_sq_gt_of_neg {u v : K} (hu : u < 0) (hv : v < 0) (h : v ^ 2 < u ^ 2) : u < v := by
  by_contra hcon
  push_neg at hcon
  nlinarith [mul_nonneg (neg_nonneg.mpr hu.le) (sub_nonneg.mpr hcon),
             mul_nonneg (neg_nonneg.mpr hv.le) (sub_nonneg.mpr hcon)]

/-- From `u² < v²` with `0 < u`, `0 < v`, conclude `u < v`. -/
theorem lt_of_sq_lt_of_pos {u v : K} (hu : 0 < u) (hv : 0 < v) (h : u ^ 2 < v ^ 2) : u < v := by
  nlinarith

set_option maxHeartbeats 800000 in
/-- **`‖y₂‖² > 1` for the conjugate pair** — equivalently, the real root `1/R` is
below `1`.

From the Vieta relation alone: `b² > 0` forces `4R(R−1)² > (R²−R−1)²`, and on
`(0,1]` the left side is at most `16/27` — certificate `(3R−1)²(4−3R) ≥ 0` —
while the right side is at least `1`. -/
theorem one_lt_normSq {a b R : K} (hb : 0 < b) (hR : R = a ^ 2 + b ^ 2)
    (h2 : 2 * a * (R - 1) = R ^ 2 - R - 1) : 1 < R := by
  by_contra hcon
  push_neg at hcon
  have hRpos : 0 < R := by nlinarith [sq_nonneg a]
  rcases eq_or_lt_of_le hcon with h | hlt
  · rw [h] at h2; norm_num at h2
  · have hkey : (R ^ 2 - R - 1) ^ 2 < 4 * R * (R - 1) ^ 2 := by
      have hb2 : 0 < b ^ 2 := by positivity
      nlinarith [mul_pos hb2 (mul_pos (sub_pos.mpr hlt) (sub_pos.mpr hlt))]
    nlinarith [mul_nonneg (sq_nonneg (3 * R - 1)) (by linarith : (0:K) ≤ 4 - 3 * R)]

set_option maxHeartbeats 1600000 in
/-- **Route 27's obligation, proved: `s·a < c·b`.**

`y₂ = a + b i` with `b > 0` is the upper member of the conjugate pair,
`R = ‖y₂‖²`, `c = cos φ`, `s = sin φ > 0`. The hypotheses are Vieta consequences:
`h1` is `e₁ = 2c` with the real root written as `1/R`, and `h2` is `e₂ − e₁ = 1`
cleared of denominators.

Route 27 measured `max(s·a − c·b) = −0.3365` over the arc and left this open.
Three sign certificates discharge it; see the module docstring. -/
theorem sa_lt_cb {a b c s R : K} (hb : 0 < b) (hs : 0 < s)
    (hR : R = a ^ 2 + b ^ 2)
    (h1 : 2 * c * R = 1 + 2 * a * R)
    (h2 : 2 * a * (R - 1) = R ^ 2 - R - 1)
    (hcs : c ^ 2 + s ^ 2 = 1) :
    s * a < c * b := by
  have hR1 : 1 < R := one_lt_normSq hb hR h2
  have hRpos : 0 < R := by linarith
  have hR1' : 0 < R - 1 := sub_pos.mpr hR1
  have hgap := sq_gap hR hcs
  have hca : a < c := by
    have h : 2 * R * (c - a) = 1 := by linear_combination h1
    nlinarith
  -- `(2cR)² = (1+2aR)²` rewrites the sign of `a² − c²R` as the sign of `−E`.
  have hsqE : 4 * c ^ 2 * R ^ 2
      = 4 * a ^ 2 * R + (1 + 4 * a * R + 4 * a ^ 2 * R * (R - 1)) := by
    linear_combination (2 * c * R + 1 + 2 * a * R) * h1
  rcases le_or_gt a 0 with ha | ha
  · rcases le_or_gt 0 c with hc | hc
    · -- `s·a ≤ 0 ≤ c·b`, and they cannot both vanish: `a = 0` forces `c > 0`.
      rcases lt_or_eq_of_le ha with ha' | ha'
      · have h₁ : s * a < 0 := mul_neg_of_pos_of_neg hs ha'
        have h₂ : 0 ≤ c * b := mul_nonneg hc hb.le
        linarith
      · have hc0 : 0 < c := ha' ▸ hca
        have h₁ : s * a = 0 := by rw [ha']; ring
        have h₂ : 0 < c * b := mul_pos hc0 hb
        linarith
    · -- `a < 0 < −c`: `E < 0`, so `a² > c²R`, so `s·a < c·b` with both negative.
      have ha' : a < 0 := by
        rcases lt_or_eq_of_le ha with h | h
        · exact h
        · exfalso
          rw [h] at h1
          nlinarith [mul_neg_of_neg_of_pos hc hRpos]
      -- `R² − R < 1` because `a < 0`
      have hB : R ^ 2 - R < 1 := by nlinarith [mul_neg_of_neg_of_pos ha' hR1']
      -- `R³ − R² < 1` because `c < 0`
      have h2aR : 2 * a * R < -1 := by nlinarith [mul_neg_of_neg_of_pos hc hRpos]
      have h2Rid : 2 * a * R * (R - 1) = R ^ 3 - R ^ 2 - R := by linear_combination R * h2
      have hA : R ^ 3 - R ^ 2 < 1 := by nlinarith [mul_lt_mul_of_pos_right h2aR hR1']
      -- so `R³(R−1)² = (R³−R²)·(R²−R)` is a product of two factors in `(0,1)`
      have hApos : 0 < R ^ 3 - R ^ 2 := by nlinarith
      have hBpos : 0 < R ^ 2 - R := by nlinarith
      have hAB : R ^ 3 * (R - 1) ^ 2 < 1 := by
        have hfac : R ^ 3 * (R - 1) ^ 2 = (R ^ 3 - R ^ 2) * (R ^ 2 - R) := by ring
        rw [hfac]; nlinarith
      have hEid : (1 + 4 * a * R + 4 * a ^ 2 * R * (R - 1)) * (R - 1)
          = R ^ 3 * (R - 1) ^ 2 - 1 := by
        linear_combination (2 * R + R * (2 * a * (R - 1) + (R ^ 2 - R - 1))) * h2
      have hE : 1 + 4 * a * R + 4 * a ^ 2 * R * (R - 1) < 0 := by
        by_contra hcon
        push_neg at hcon
        nlinarith [mul_nonneg hcon hR1'.le]
      have hstep : 4 * c ^ 2 * R ^ 2 < 4 * a ^ 2 * R := by linarith
      have hc2R : c ^ 2 * R < a ^ 2 := by
        by_contra hcon
        push_neg at hcon
        nlinarith [mul_le_mul_of_nonneg_left hcon (by linarith : (0:K) ≤ 4 * R)]
      exact lt_of_sq_gt_of_neg (mul_neg_of_pos_of_neg hs ha')
        (mul_neg_of_neg_of_pos hc hb) (by linarith)
  · -- `a > 0`: `c > a > 0`, and `E > 0` termwise.
    have hc0 : 0 < c := lt_trans ha hca
    have hE : 0 < 1 + 4 * a * R + 4 * a ^ 2 * R * (R - 1) := by
      have h₁ : 0 < 4 * a * R := by positivity
      have h₂ : 0 < 4 * a ^ 2 * R * (R - 1) := by positivity
      linarith
    have hstep : 4 * a ^ 2 * R < 4 * c ^ 2 * R ^ 2 := by linarith
    have hc2R : a ^ 2 < c ^ 2 * R := by
      by_contra hcon
      push_neg at hcon
      nlinarith [mul_le_mul_of_nonneg_left hcon (by linarith : (0:K) ≤ 4 * R)]
    exact lt_of_sq_lt_of_pos (mul_pos hs ha) (mul_pos hc0 hb) (by linarith)


end QOU.QBeta.FiveTwoDeformedSaddle
