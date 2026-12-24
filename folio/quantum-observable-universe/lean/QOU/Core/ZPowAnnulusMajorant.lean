import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# QOU.Core.ZPowAnnulusMajorant — integer powers on an annulus are dominated by the two radii

Algebraic lemma extracted from `QOU.Transcendental.Nuclear.C1ConnectionPoles`
(`norm_le_annulus`, the Weierstrass majorant for the complex `θ_P` series; per-theorem
transcendental strangler, owner 2026-12-04: "take 'algebraic looking' proofs"). There the
inequality was proved over `ℝ` by writing `xⁿ = exp (n log x)` and using monotonicity of
`exp` and `log`. Nothing analytic is needed: it holds in every ordered commutative ring `K`,
with the inverse of a unit written `Ring.inverse` (over a field it is `⁻¹`).

Let `0 < r ≤ x ≤ R`.
* `pow_le_add_pow`: for `k ∈ ℕ`, `xᵏ ≤ Rᵏ + rᵏ`, since powers are monotone on `[0, ∞)` and
  `rᵏ ≥ 0`.
* `inverse_pow_le_add_inverse_pow`: if `r, x, R` are units, `1/xᵏ ≤ 1/Rᵏ + 1/rᵏ`, since the
  inverse of a positive unit is positive and inversion is antitone on positive units
  (`1/xᵏ = (1/xᵏ)·rᵏ·(1/rᵏ) ≤ (1/xᵏ)·xᵏ·(1/rᵏ) = 1/rᵏ`).
Together: `xⁿ ≤ Rⁿ + rⁿ` for every `n ∈ ℤ`, which is how the source file uses them.

The norm of the complex variable and the summability of the majorant stay in the source
file; only this ordered-field inequality moved.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ZPowAnnulusMajorant

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- On `0 < r ≤ x ≤ R`, `xᵏ ≤ Rᵏ + rᵏ` for every `k ∈ ℕ`. -/
theorem pow_le_add_pow {r x R : K} (hr : 0 < r) (h1 : r ≤ x) (h2 : x ≤ R) (k : ℕ) :
    x ^ k ≤ R ^ k + r ^ k := by
  have hx : 0 < x := lt_of_lt_of_le hr h1
  have hk : x ^ k ≤ R ^ k := pow_le_pow_left₀ hx.le h2 k
  have hrk : 0 ≤ r ^ k := pow_nonneg hr.le k
  linarith

/-- The inverse of a positive unit is positive. -/
theorem inverse_pos {a : K} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a := by
  have h : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a hu
  rcases lt_trichotomy (Ring.inverse a) 0 with hn | h0 | hp
  · nlinarith [mul_neg_of_pos_of_neg ha hn]
  · rw [h0, mul_zero] at h; exact absurd h zero_ne_one
  · exact hp

/-- On `0 < r ≤ x ≤ R` with `r, x, R` units, `1/xᵏ ≤ 1/Rᵏ + 1/rᵏ` for every `k ∈ ℕ`. -/
theorem inverse_pow_le_add_inverse_pow {r x R : K} (hr : 0 < r) (h1 : r ≤ x) (h2 : x ≤ R)
    (hru : IsUnit r) (hxu : IsUnit x) (hRu : IsUnit R) (k : ℕ) :
    Ring.inverse (x ^ k) ≤ Ring.inverse (R ^ k) + Ring.inverse (r ^ k) := by
  have hx : 0 < x := lt_of_lt_of_le hr h1
  have hR : 0 < R := lt_of_lt_of_le hx h2
  have ha := inverse_pos (pow_pos hx k) (hxu.pow k)
  have hb := inverse_pos (pow_pos hr k) (hru.pow k)
  have hc := inverse_pos (pow_pos hR k) (hRu.pow k)
  have hxa : x ^ k * Ring.inverse (x ^ k) = 1 := Ring.mul_inverse_cancel _ (hxu.pow k)
  have hrb : r ^ k * Ring.inverse (r ^ k) = 1 := Ring.mul_inverse_cancel _ (hru.pow k)
  have hk : r ^ k ≤ x ^ k := pow_le_pow_left₀ hr.le h1 k
  have hab : Ring.inverse (x ^ k) ≤ Ring.inverse (r ^ k) := by
    have := mul_le_mul_of_nonneg_right hk (mul_nonneg ha.le hb.le)
    calc Ring.inverse (x ^ k) = Ring.inverse (x ^ k) * (r ^ k * Ring.inverse (r ^ k)) := by
            rw [hrb, mul_one]
      _ = r ^ k * (Ring.inverse (x ^ k) * Ring.inverse (r ^ k)) := by ring
      _ ≤ x ^ k * (Ring.inverse (x ^ k) * Ring.inverse (r ^ k)) := this
      _ = Ring.inverse (r ^ k) := by rw [← mul_assoc, hxa, one_mul]
  linarith

end QOU.Core.ZPowAnnulusMajorant
