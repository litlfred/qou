import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.QStep
import QOU.Core.RingInverse

/-!
# Algebraic Core of the Stokes–Jacobian `1/12` Squeeze, Cancellation, & `Â²` Factorisation

Pure `[CommRing K]` / `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` algebra (`0` `ℝ` imports,
`0` `[Field K]` binders):

1. `taylor4`: degree-4 Taylor polynomial `x + x²/2 + x³/6 + x⁴/24` over `[CommRing K]` (`/` as `Ring.inverse`).
2. `key_identity_alg` & `numerator_expand`: exact rational decomposition of
   `E / x² − 1 / (1 − E⁻¹)² − 1 / 12` with manifestly non-negative polynomial numerator.
3. `stokesJacobian_sub_hbar_bounds_alg`: over any strict linearly ordered commutative ring `K` where
   `2, 3, 5, E, E − 1, x` are units, for `x > 0` and any `E : K` whose degree-4 Taylor remainder
   `t = E − 1 − taylor4 x` satisfies `0 ≤ t`,
   `1 / 12 ≤ E / x² − 1 / (1 − E⁻¹)²`, and if `2 * x ≤ 1` and `100 * t ≤ x⁵`, also
   `≤ 1 / 12 + x / 4`.
4. `mass_ratio_eq_volume_ratio`: common-prefactor cancellation over a commutative ring.
5. `inv_one_sub_sq_eq_ahat_sq_alg`: algebraic `Â²` identity
   `1 / (1 − (u⁻¹)²)² = (u² / t²) · ((t / 2) / ((u − u⁻¹) / 2))²` over a commutative ring,
   with `Ring.inverse` and unit hypotheses. `hbarQAlg` is also over a commutative ring.

The analytic `Real.exp` / `Real.log` / `HasDerivAt` / `Tendsto` / `HasSum` instantiation lives in
`QOU.Transcendental.Observations.ConnectorStokesJacobianReal`.
-/

namespace QOU.Observations.ConnectorStokesJacobian

/-- Algebraic backward `q`-step `ℏ_q = 1 − q⁻¹` over a commutative ring (`q⁻¹ = Ring.inverse q`). -/
noncomputable def hbarQAlg {K : Type*} [CommRing K] (q : K) : K :=
  QStep.stepBwd (Ring.inverse q)

/-- Degree-4 Taylor polynomial of `eˣ − 1` over `[CommRing K]` (`/` as `Ring.inverse`). -/
noncomputable def taylor4 {K : Type*} [CommRing K] (x : K) : K :=
  x + x ^ 2 * Ring.inverse 2 + x ^ 3 * Ring.inverse 6 + x ^ 4 * Ring.inverse 24

private lemma ringInverse_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a : K} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a := by
  have e := Ring.mul_inverse_cancel a hu
  by_contra h
  push Not at h
  have : a * Ring.inverse a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le h
  linarith

/-- Exact rational numerator identity over `[CommRing K]` with unit hypotheses:
`E · x⁻² − (1 − E⁻¹)⁻² − 12⁻¹ = N · (12 x² (E − 1)²)⁻¹`. -/
theorem key_identity_alg {K : Type*} [CommRing K] {E x : K}
    (hE0 : IsUnit E) (hE1 : IsUnit (E - 1)) (hx : IsUnit x)
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    E * Ring.inverse (x ^ 2) - Ring.inverse ((1 - Ring.inverse E) ^ 2) - Ring.inverse 12 =
      (12 * E * ((E - 1) ^ 2 - x ^ 2 * E) - x ^ 2 * (E - 1) ^ 2) *
        Ring.inverse (12 * x ^ 2 * (E - 1) ^ 2) := by
  have h12 : IsUnit (12 : K) := by
    rw [show (12 : K) = 2 * 2 * 3 by ring]; exact (h2.mul h2).mul h3
  have eE := Ring.mul_inverse_cancel E hE0
  have eE1 := Ring.mul_inverse_cancel (E - 1) hE1
  have ex := Ring.mul_inverse_cancel x hx
  have e12 := Ring.mul_inverse_cancel (12 : K) h12
  have hE2_inv : Ring.inverse ((1 - Ring.inverse E) ^ 2) = E ^ 2 * Ring.inverse (E - 1) ^ 2 := by
    refine QOU.Core.RingInverse.inverse_eq_of_mul_eq_one ?_
    have hstep : (1 - Ring.inverse E) * (E * Ring.inverse (E - 1)) = 1 := by
      linear_combination (-Ring.inverse (E - 1)) * eE + eE1
    calc (1 - Ring.inverse E) ^ 2 * (E ^ 2 * Ring.inverse (E - 1) ^ 2)
        = ((1 - Ring.inverse E) * (E * Ring.inverse (E - 1))) ^ 2 := by ring
      _ = 1 := by rw [hstep, one_pow]
  have hden_inv : Ring.inverse (12 * x ^ 2 * (E - 1) ^ 2) =
      Ring.inverse 12 * Ring.inverse x ^ 2 * Ring.inverse (E - 1) ^ 2 := by
    refine QOU.Core.RingInverse.inverse_eq_of_mul_eq_one ?_
    have hx2 : x ^ 2 * Ring.inverse x ^ 2 = 1 := by rw [← mul_pow, ex, one_pow]
    have hE12 : (E - 1) ^ 2 * Ring.inverse (E - 1) ^ 2 = 1 := by rw [← mul_pow, eE1, one_pow]
    calc 12 * x ^ 2 * (E - 1) ^ 2 * (Ring.inverse 12 * Ring.inverse x ^ 2 * Ring.inverse (E - 1) ^ 2)
        = (12 * Ring.inverse 12) * (x ^ 2 * Ring.inverse x ^ 2) *
            ((E - 1) ^ 2 * Ring.inverse (E - 1) ^ 2) := by ring
      _ = 1 := by rw [e12, hx2, hE12, one_mul, one_mul]
  rw [hE2_inv, hden_inv, ← Ring.inverse_pow x 2]
  have hx2 : x ^ 2 * Ring.inverse x ^ 2 = 1 := by rw [← mul_pow, ex, one_pow]
  have hE12 : (E - 1) ^ 2 * Ring.inverse (E - 1) ^ 2 = 1 := by rw [← mul_pow, eE1, one_pow]
  grind

/-- Integer-coefficient 22-term numerator `1152 * stokesNumerator x t` over any `[CommRing K]`,
with every coefficient a positive integer. -/
def stokesNumerator1152 {K : Type*} [CommRing K] (x t : K) : K :=
  13824*t^3 + 1728*t^2*x^4 + 6912*t^2*x^3 + 5760*t^2*x^2 + 41472*t^2*x + 13824*t^2
    + 72*t*x^8 + 576*t*x^7 + 1632*t*x^6 + 5376*t*x^5 + 10368*t*x^4 + 16128*t*x^3
    + 27648*t*x^2 + 27648*t*x + x^12 + 12*x^11 + 58*x^10 + 216*x^9 + 568*x^8
    + 1056*x^7 + 1440*x^6 + 1152*x^5

/-- Explicit 22-term polynomial numerator of `E / x² − 1 / (1 − E⁻¹)² − 1 / 12` in `x` and
`t = E − 1 − taylor4 x`, over any `[CommRing K]` (`/` as `Ring.inverse`). -/
noncomputable def stokesNumerator {K : Type*} [CommRing K] (x t : K) : K :=
  stokesNumerator1152 x t * Ring.inverse 1152

/-- Integer-coefficient scaled Stokes numerator `1152 * stokesScaledPoly x s` over `[CommRing K]`. -/
def stokesScaledPoly1152 {K : Type*} [CommRing K] (x s : K) : K :=
  13824*s^3*x^10 + 1728*s^2*x^9 + 6912*s^2*x^8 + 5760*s^2*x^7 + 41472*s^2*x^6 + 13824*s^2*x^5
    + 72*s*x^8 + 576*s*x^7 + 1632*s*x^6 + 5376*s*x^5 + 10368*s*x^4 + 16128*s*x^3
    + 27648*s*x^2 + 27648*s*x + x^7 + 12*x^6 + 58*x^5 + 216*x^4 + 568*x^3
    + 1056*x^2 + 1440*x + 1152

/-- Scaled Stokes numerator `stokesNumerator x (s * x⁵) / x⁵` over `[CommRing K]`. -/
noncomputable def stokesScaledPoly {K : Type*} [CommRing K] (x s : K) : K :=
  stokesScaledPoly1152 x s * Ring.inverse 1152

/-- Expansion of the Stokes–Jacobian numerator in `x` and Taylor remainder `t = E − 1 − taylor4 x`,
with every coefficient strictly positive (`2` and `3` units). -/
theorem numerator_expand {K : Type*} [CommRing K] (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K))
    (x t : K) :
    (12 * (1 + taylor4 x + t) * ((taylor4 x + t) ^ 2 - x ^ 2 * (1 + taylor4 x + t))
        - x ^ 2 * (taylor4 x + t) ^ 2) = stokesNumerator x t := by
  have h6 : IsUnit (6 : K) := by rw [show (6 : K) = 2 * 3 by ring]; exact h2.mul h3
  have h24 : IsUnit (24 : K) := by rw [show (24 : K) = 2 * 2 * 2 * 3 by ring]; exact ((h2.mul h2).mul h2).mul h3
  have h1152 : IsUnit (1152 : K) := by
    rw [show (1152 : K) = 24 * 24 * 2 by ring]; exact (h24.mul h24).mul h2
  have h24_mul : 24 * taylor4 x = 24 * x + 12 * x ^ 2 + 4 * x ^ 3 + x ^ 4 := by
    unfold taylor4
    have e2 := Ring.mul_inverse_cancel (2 : K) h2
    have e6 := Ring.mul_inverse_cancel (6 : K) h6
    have e24 := Ring.mul_inverse_cancel (24 : K) h24
    linear_combination (12 * x ^ 2) * e2 + (4 * x ^ 3) * e6 + x ^ 4 * e24
  have hcleared :
      1152 * (12 * (1 + taylor4 x + t) * ((taylor4 x + t) ^ 2 - x ^ 2 * (1 + taylor4 x + t))
          - x ^ 2 * (taylor4 x + t) ^ 2) = stokesNumerator1152 x t := by
    have h1 : 24 ^ 3 * (12 * (1 + taylor4 x + t) * ((taylor4 x + t) ^ 2 - x ^ 2 * (1 + taylor4 x + t))
          - x ^ 2 * (taylor4 x + t) ^ 2) =
        12 * (24 + 24 * taylor4 x + 24 * t) * ((24 * taylor4 x + 24 * t) ^ 2 -
            24 * x ^ 2 * (24 + 24 * taylor4 x + 24 * t)) -
          24 * x ^ 2 * (24 * taylor4 x + 24 * t) ^ 2 := by ring
    have h2' : 12 * (24 + (24 * x + 12 * x ^ 2 + 4 * x ^ 3 + x ^ 4) + 24 * t) *
        (((24 * x + 12 * x ^ 2 + 4 * x ^ 3 + x ^ 4) + 24 * t) ^ 2 -
          24 * x ^ 2 * (24 + (24 * x + 12 * x ^ 2 + 4 * x ^ 3 + x ^ 4) + 24 * t)) -
        24 * x ^ 2 * ((24 * x + 12 * x ^ 2 + 4 * x ^ 3 + x ^ 4) + 24 * t) ^ 2 =
        12 * stokesNumerator1152 x t := by
      unfold stokesNumerator1152; ring
    have h12 : IsUnit (12 : K) := by rw [show (12 : K) = 2 * 2 * 3 by ring]; exact (h2.mul h2).mul h3
    rw [h24_mul] at h1
    have h3' : (12 : K) * (1152 * (12 * (1 + taylor4 x + t) *
          ((taylor4 x + t) ^ 2 - x ^ 2 * (1 + taylor4 x + t)) - x ^ 2 * (taylor4 x + t) ^ 2)) =
        12 * stokesNumerator1152 x t := by
      rw [← h2', ← h1]; ring
    exact h12.mul_left_cancel h3'
  unfold stokesNumerator
  rw [← hcleared, mul_comm (1152 : K), mul_assoc _ (1152 : K),
    Ring.mul_inverse_cancel (1152 : K) h1152, mul_one]

private lemma stokesNumerator1152_nonneg {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x t : K} (hx : 0 ≤ x) (ht : 0 ≤ t) :
    0 ≤ stokesNumerator1152 x t := by
  unfold stokesNumerator1152; positivity

private lemma stokesNumerator1152_scale {K : Type*} [CommRing K] (x s : K) :
    stokesNumerator1152 x (s * x ^ 5) = x ^ 5 * stokesScaledPoly1152 x s := by
  unfold stokesNumerator1152 stokesScaledPoly1152; ring

private lemma s_monom_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {s x : K} (hs0 : 0 ≤ s) (hs1 : 100 * s ≤ 1) (hx0 : 0 ≤ x) (hx2 : 2 * x ≤ 1)
    {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) :
    200 * (s ^ a * x ^ b) ≤ 1 := by
  have hs_le1 : s ≤ 1 := by linarith
  have hx_le1 : x ≤ 1 := by linarith
  have hsa : 100 * s ^ a ≤ 1 := by
    have := pow_le_of_le_one hs0 hs_le1 ha
    linarith
  have hxb : 2 * x ^ b ≤ 1 := by
    have := pow_le_of_le_one hx0 hx_le1 hb
    linarith
  have h1 : (100 * s ^ a) * (2 * x ^ b) ≤ 1 * 1 :=
    mul_le_mul hsa hxb (mul_nonneg (by norm_num) (pow_nonneg hx0 b)) (by norm_num)
  linarith

private lemma x_monom_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {x : K} (hx0 : 0 ≤ x) (hx2 : 2 * x ≤ 1) {b : ℕ} (hb : 2 ≤ b) :
    4 * x ^ b ≤ 1 := by
  obtain ⟨k, rfl⟩ : ∃ k, b = 2 + k := ⟨b - 2, by omega⟩
  have hxk : x ^ k ≤ 1 := pow_le_one₀ hx0 (by linarith)
  have hx_sq : 4 * x ^ 2 ≤ 1 := by
    have h1 : (2 * x) * (2 * x) ≤ 1 * 1 := mul_le_mul hx2 hx2 (by linarith) (by norm_num)
    linarith
  have h2 : (4 * x ^ 2) * x ^ k ≤ 1 * 1 :=
    mul_le_mul hx_sq hxk (pow_nonneg hx0 k) (by norm_num)
  rw [pow_add]
  linarith

private lemma stokesScaledPoly1152_le_3456 {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x s : K} (hx0 : 0 ≤ x) (hx2 : 2 * x ≤ 1)
    (hs0 : 0 ≤ s) (hs1 : 100 * s ≤ 1) :
    stokesScaledPoly1152 x s ≤ 3456 := by
  unfold stokesScaledPoly1152
  have b1 := s_monom_le hs0 hs1 hx0 hx2 (a := 3) (b := 10) (by decide) (by decide)
  have b2 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 9) (by decide) (by decide)
  have b3 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 8) (by decide) (by decide)
  have b4 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 7) (by decide) (by decide)
  have b5 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 6) (by decide) (by decide)
  have b6 := s_monom_le hs0 hs1 hx0 hx2 (a := 2) (b := 5) (by decide) (by decide)
  have b7 : 200 * (s * x ^ 8) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 8) (by decide) (by decide)
  have b8 : 200 * (s * x ^ 7) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 7) (by decide) (by decide)
  have b9 : 200 * (s * x ^ 6) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 6) (by decide) (by decide)
  have b10 : 200 * (s * x ^ 5) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 5) (by decide) (by decide)
  have b11 : 200 * (s * x ^ 4) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 4) (by decide) (by decide)
  have b12 : 200 * (s * x ^ 3) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 3) (by decide) (by decide)
  have b13 : 200 * (s * x ^ 2) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 2) (by decide) (by decide)
  have b14 : 200 * (s * x) ≤ 1 := by
    simpa using s_monom_le hs0 hs1 hx0 hx2 (a := 1) (b := 1) (by decide) (by decide)
  have c7 := x_monom_le hx0 hx2 (b := 7) (by decide)
  have c6 := x_monom_le hx0 hx2 (b := 6) (by decide)
  have c5 := x_monom_le hx0 hx2 (b := 5) (by decide)
  have c4 := x_monom_le hx0 hx2 (b := 4) (by decide)
  have c3 := x_monom_le hx0 hx2 (b := 3) (by decide)
  have c2 := x_monom_le hx0 hx2 (b := 2) (by decide)
  linarith

/-- **Ordered-Ring Two-Sided `1/12` Squeeze (`0` `ℝ`, `0` `[Field K]`):**
for `x > 0` and `0 ≤ E − 1 − taylor4 x` with `2, 3, E, E − 1, x` units,
`12⁻¹ ≤ E · x⁻² − (1 − E⁻¹)⁻²`; if also `100 · (E − 1 − taylor4 x) ≤ x⁵` when `2 · x ≤ 1`, then
`E · x⁻² − (1 − E⁻¹)⁻² ≤ 12⁻¹ + x · 4⁻¹`. -/
theorem stokesJacobian_sub_hbar_bounds_alg {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {E x : K} (hx : 0 < x)
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K))
    (hE0 : IsUnit E) (hE1 : IsUnit (E - 1)) (hxu : IsUnit x)
    (ht0_in : 0 ≤ E - 1 - taylor4 x)
    (ht1_in : 2 * x ≤ 1 → 100 * (E - 1 - taylor4 x) ≤ x ^ 5) :
    Ring.inverse 12 ≤ E * Ring.inverse (x ^ 2) - Ring.inverse ((1 - Ring.inverse E) ^ 2) ∧
      (2 * x ≤ 1 →
        E * Ring.inverse (x ^ 2) - Ring.inverse ((1 - Ring.inverse E) ^ 2) ≤
          Ring.inverse 12 + x * Ring.inverse 4) := by
  have h4 : IsUnit (4 : K) := by rw [show (4 : K) = 2 * 2 by ring]; exact h2.mul h2
  have h6 : IsUnit (6 : K) := by rw [show (6 : K) = 2 * 3 by ring]; exact h2.mul h3
  have h12 : IsUnit (12 : K) := by rw [show (12 : K) = 4 * 3 by ring]; exact h4.mul h3
  have h24 : IsUnit (24 : K) := by rw [show (24 : K) = 2 * 12 by ring]; exact h2.mul h12
  have h1152 : IsUnit (1152 : K) := by
    rw [show (1152 : K) = 24 * 24 * 2 by ring]; exact (h24.mul h24).mul h2
  have hi2_pos : 0 < Ring.inverse (2 : K) := ringInverse_pos zero_lt_two h2
  have hi6_pos : 0 < Ring.inverse (6 : K) := ringInverse_pos (by norm_num) h6
  have hi24_pos : 0 < Ring.inverse (24 : K) := ringInverse_pos (by norm_num) h24
  have hi1152_pos : 0 < Ring.inverse (1152 : K) := ringInverse_pos (by norm_num) h1152
  obtain ⟨t, ht⟩ : ∃ t : K, t = E - 1 - taylor4 x := ⟨_, rfl⟩
  have ht0 : 0 ≤ t := ht ▸ ht0_in
  have hEt : E = 1 + taylor4 x + t := by rw [ht]; ring
  have hu : E - 1 = taylor4 x + t := by rw [hEt]; ring
  have hux : x ≤ taylor4 x + t := by
    have : (0 : K) ≤ x ^ 2 * Ring.inverse 2 + x ^ 3 * Ring.inverse 6 + x ^ 4 * Ring.inverse 24 := by
      positivity
    unfold taylor4; linarith
  have hux0 : 0 < taylor4 x + t := lt_of_lt_of_le hx hux
  have hkey := key_identity_alg hE0 hE1 hxu h2 h3
  rw [hu] at hkey hE1
  rw [hEt] at hkey ⊢
  rw [numerator_expand h2 h3] at hkey
  have hden_pos : 0 < 12 * x ^ 2 * (taylor4 x + t) ^ 2 := by positivity
  have hden_u : IsUnit (12 * x ^ 2 * (taylor4 x + t) ^ 2) :=
    (h12.mul (hxu.pow 2)).mul (hE1.pow 2)
  have hdeni_pos : 0 < Ring.inverse (12 * x ^ 2 * (taylor4 x + t) ^ 2) :=
    ringInverse_pos hden_pos hden_u
  constructor
  · have hN : 0 ≤ stokesNumerator x t :=
      mul_nonneg (stokesNumerator1152_nonneg hx.le ht0) hi1152_pos.le
    have := mul_nonneg hN hdeni_pos.le
    linarith
  · intro hx2
    have ht1 : 100 * t ≤ x ^ 5 := ht ▸ ht1_in hx2
    have hx5_pos : 0 < x ^ 5 := pow_pos hx 5
    have hx5_u : IsUnit (x ^ 5) := hxu.pow 5
    have hx5i_pos : 0 < Ring.inverse (x ^ 5) := ringInverse_pos hx5_pos hx5_u
    set s : K := t * Ring.inverse (x ^ 5) with hs
    have hts : t = s * x ^ 5 := by
      rw [hs, mul_assoc, Ring.inverse_mul_cancel _ hx5_u, mul_one]
    have hs0 : 0 ≤ s := mul_nonneg ht0 hx5i_pos.le
    have hs1 : 100 * s ≤ 1 := by
      have hm := mul_le_mul_of_nonneg_right ht1 hx5i_pos.le
      rw [mul_assoc, Ring.mul_inverse_cancel _ hx5_u] at hm
      exact hm
    have hR := stokesScaledPoly1152_le_3456 hx.le hx2 hs0 hs1
    have hN1152_le : stokesNumerator1152 x t ≤ 3456 * x ^ 5 := by
      rw [hts, stokesNumerator1152_scale]
      exact (mul_le_mul_of_nonneg_left hR hx5_pos.le).trans_eq (mul_comm _ _)
    have hNle : stokesNumerator x t ≤ 3 * x ^ 5 := by
      unfold stokesNumerator
      have hm := mul_le_mul_of_nonneg_right hN1152_le hi1152_pos.le
      have hr : 3456 * x ^ 5 * Ring.inverse 1152 = 3 * x ^ 5 := by
        linear_combination (3 * x ^ 5) * Ring.mul_inverse_cancel (1152 : K) h1152
      rwa [hr] at hm
    have hden' : 12 * x ^ 4 ≤ 12 * x ^ 2 * (taylor4 x + t) ^ 2 := by
      have hsq : x ^ 2 ≤ (taylor4 x + t) ^ 2 := pow_le_pow_left₀ hx.le hux 2
      have hx2_nn : (0 : K) ≤ 12 * x ^ 2 := mul_nonneg (by norm_num) (sq_nonneg x)
      calc 12 * x ^ 4 = 12 * x ^ 2 * x ^ 2 := by ring
        _ ≤ 12 * x ^ 2 * (taylor4 x + t) ^ 2 := mul_le_mul_of_nonneg_left hsq hx2_nn
    have hi4_pos : 0 < Ring.inverse (4 : K) := ringInverse_pos (by norm_num) h4
    have hq_mul : stokesNumerator x t ≤ x * Ring.inverse 4 * (12 * x ^ 2 * (taylor4 x + t) ^ 2) := by
      refine hNle.trans ?_
      have hx4_nn : 0 ≤ x * Ring.inverse 4 := mul_nonneg hx.le hi4_pos.le
      have heq : 3 * x ^ 5 = x * Ring.inverse 4 * (12 * x ^ 4) := by
        linear_combination (-3 * x ^ 5) * Ring.mul_inverse_cancel (4 : K) h4
      calc 3 * x ^ 5 = x * Ring.inverse 4 * (12 * x ^ 4) := heq
        _ ≤ x * Ring.inverse 4 * (12 * x ^ 2 * (taylor4 x + t) ^ 2) :=
          mul_le_mul_of_nonneg_left hden' hx4_nn
    have hq : stokesNumerator x t * Ring.inverse (12 * x ^ 2 * (taylor4 x + t) ^ 2) ≤
        x * Ring.inverse 4 := by
      have hm := mul_le_mul_of_nonneg_right hq_mul hdeni_pos.le
      rw [mul_assoc (x * Ring.inverse 4), Ring.mul_inverse_cancel _ hden_u, mul_one] at hm
      exact hm
    rw [← sub_le_iff_le_add', hkey]
    exact hq

/-- **Cancellation.** If `m K = S K · F` for every hyperbolic `K`, with a common unit `F`,
then for hyperbolic `a, b` the mass ratio is the `S`-ratio; `F` drops out. -/
theorem mass_ratio_eq_volume_ratio {K ι : Type*} [CommRing K]
    (hyperbolic : ι → Prop) (m S : ι → K) (F : K) (hF : IsUnit F)
    (hm : ∀ k, hyperbolic k → m k = S k * F) {a b : ι}
    (ha : hyperbolic a) (hb : hyperbolic b) :
    m a * Ring.inverse (m b) = S a * Ring.inverse (S b) := by
  rw [hm a ha, hm b hb, Ring.mul_inverse_rev]
  linear_combination S a * Ring.inverse (S b) * Ring.mul_inverse_cancel F hF

/-- **Algebraic `Â²` identity (`4 sinh²(t/2) = eᵗ (1 − e⁻ᵗ)²` over a commutative ring):**
with `u` standing for `e^{t/2}`, `1 / (1 − (u⁻¹)²)² = (u² / t²) · ((t / 2) / ((u − u⁻¹) / 2))²`,
every inverse being `Ring.inverse`. -/
theorem inv_one_sub_sq_eq_ahat_sq_alg {K : Type*} [CommRing K] {u t : K}
    (hu : IsUnit u) (ht : IsUnit t) (h2 : IsUnit (2 : K))
    (hdiff : IsUnit (u - Ring.inverse u)) :
    Ring.inverse ((1 - Ring.inverse u ^ 2) ^ 2)
      = (u ^ 2 * Ring.inverse (t ^ 2))
        * ((t * Ring.inverse 2) * Ring.inverse ((u - Ring.inverse u) * Ring.inverse 2)) ^ 2 := by
  have hu' := Ring.mul_inverse_cancel u hu
  have ht' := Ring.mul_inverse_cancel t ht
  have h2' := Ring.mul_inverse_cancel _ h2
  have hd' := Ring.mul_inverse_cancel _ hdiff
  rw [← Ring.inverse_pow t 2]
  set ui := Ring.inverse u
  set ti := Ring.inverse t
  set i2 := Ring.inverse (2 : K)
  set di := Ring.inverse (u - ui)
  clear_value ui ti i2 di
  rw [QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (b := (u * di) ^ 2) (by
        linear_combination (u * (1 - ui ^ 2) * di + 1) * hd'
          - (u * (1 - ui ^ 2) * di + 1) * ui * di * hu'),
      QOU.Core.RingInverse.inverse_eq_of_mul_eq_one (b := di * 2) (by linear_combination di * (u - ui) * h2' + hd')]
  linear_combination (-4 * di ^ 2 * i2 ^ 2 * u ^ 2 * (t * ti + 1)) * ht'
    + (-di ^ 2 * u ^ 2 * (2 * i2 + 1)) * h2'

end QOU.Observations.ConnectorStokesJacobian
