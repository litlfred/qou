import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The electroweak scale in electron masses is not a prefactor times a power of `q`

The closed form `v/m_e = 40 q^90` has a prefactor and a depth. This file asks whether any form `c q^n` can hold as a law in `q`,
beside two relations that the paper already uses, in units of the electron mass:

* the lepton relation `M (1 - q⁻¹)² = vol`, with `M` the muon mass;
* the proton relation `m = 2 M |t q⁻³ [3]!| - 12`, with `t (h² + 4) = 4 + h² - 3 h⁴ - h⁶` and `h = q - q⁻¹`.

Results, for `N` the electroweak scale in proton masses, of which only `N ≥ 1` is used:

* `power_lt`: if `1 < q ≤ 5/4` and `(c 2^n + 12) (1 - q⁻¹)² < 2 vol`, then `c q^n < N m`.
* `no_power_law`: so no `c ≥ 0` and `n` satisfy `N m = c q^n` for all such `q`. Near `q = 1` the masses grow without bound in
  units of the electron mass, and `c q^n` does not.

A form `c q^n` can therefore hold at single values of `q` only. A derivation of it that works for every `q` contradicts the two
mass relations. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.VevNoPowerLaw

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The size of the Borromean factor near `q = 1`. -/
theorem one_le_factor {q r t : R} (hr : q * r = 1) (hq : 1 < q) (hq' : 4 * q ≤ 5)
    (ht : t * ((q - r) ^ 2 + 4) = 4 + (q - r) ^ 2 - 3 * (q - r) ^ 4 - (q - r) ^ 6) :
    1 ≤ |t * r ^ 3 * ((q + r) * (q ^ 2 + 1 + r ^ 2))| := by
  have hr0 : 0 < r := by
    by_contra h
    nlinarith [not_lt.1 h]
  have hr1 : r < 1 := by nlinarith
  have hr2 : 4 ≤ 5 * r := by nlinarith
  obtain ⟨x, hx⟩ : ∃ x, x = (q - r) ^ 2 := ⟨_, rfl⟩
  have hx0 : 0 ≤ x := hx ▸ sq_nonneg _
  have hx1 : 4 * x ≤ 1 := by rw [hx]; nlinarith
  have ht' : t * (x + 4) = 4 + x - 3 * x ^ 2 - x ^ 3 := by rw [hx]; linear_combination ht
  have h4 : 4 ≤ t * (x + 4) := by
    rw [ht']
    nlinarith [mul_nonneg hx0 (sub_nonneg.2 hx1), mul_nonneg (mul_nonneg hx0 hx0) (sub_nonneg.2 hx1)]
  have ht1 : 16 ≤ 17 * t := by
    have ht0 : 0 < t := by
      by_contra h
      nlinarith [not_lt.1 h]
    nlinarith
  have hs : 2 ≤ q + r := by nlinarith [sq_nonneg (q - 1), sq_nonneg (q - r)]
  have hs2 : 3 ≤ q ^ 2 + 1 + r ^ 2 := by nlinarith [sq_nonneg (q - r)]
  have h6 : 6 ≤ (q + r) * (q ^ 2 + 1 + r ^ 2) := by nlinarith
  have hr3 : 64 ≤ 125 * r ^ 3 := by
    have := pow_le_pow_left₀ (by norm_num : (0 : R) ≤ 4) hr2 3
    linarith [show (5 * r) ^ 3 = 125 * r ^ 3 by ring]
  have h7 : 1024 ≤ 2125 * (t * r ^ 3) := by
    have := mul_le_mul ht1 hr3 (by norm_num) (by linarith)
    linarith
  refine le_trans ?_ (le_abs_self _)
  have := mul_le_mul h7 h6 (by norm_num) (by linarith)
  linarith

/-- **Above every power.** The electroweak scale exceeds `c q^n` once `q` is close enough to `1`. -/
theorem power_lt {q r t vol M m N c : R} {n : ℕ} (hr : q * r = 1) (hq : 1 < q) (hq' : 4 * q ≤ 5)
    (ht : t * ((q - r) ^ 2 + 4) = 4 + (q - r) ^ 2 - 3 * (q - r) ^ 4 - (q - r) ^ 6)
    (hM : M * (1 - r) ^ 2 = vol) (hm : m = 2 * M * |t * r ^ 3 * ((q + r) * (q ^ 2 + 1 + r ^ 2))| - 12)
    (hN : 1 ≤ N) (hc : 0 ≤ c) (hs : (c * 2 ^ n + 12) * (1 - r) ^ 2 < 2 * vol) :
    c * q ^ n < N * m := by
  have hF := one_le_factor hr hq hq' ht
  have hp : 0 ≤ c * 2 ^ n := by positivity
  have h2 : c * 2 ^ n + 12 < 2 * M := by
    rw [← hM] at hs
    exact lt_of_mul_lt_mul_right (by linarith) (sq_nonneg (1 - r))
  have h3 : c * q ^ n ≤ c * 2 ^ n :=
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith) (by linarith) n) hc
  have h4 : 2 * M ≤ 2 * M * |t * r ^ 3 * ((q + r) * (q ^ 2 + 1 + r ^ 2))| :=
    le_mul_of_one_le_right (by linarith) hF
  have h5 : c * 2 ^ n < m := by linarith
  have h6 : m ≤ N * m := le_mul_of_one_le_left (by linarith) hN
  linarith

/-- **No power law.** Let the muon mass `M`, the proton mass `m`, the trace `t` and the ratio `N ≥ 1` be functions of `q` that
satisfy the lepton and the proton relation for `1 < q ≤ 5/4`. Then no prefactor `c ≥ 0` and depth `n` give `N m = c q^n` for all
these `q`. The positive whole numbers are assumed to be units, as in the rational and the real numbers. -/
theorem no_power_law [Archimedean R] (hu : ∀ k : ℕ, 0 < k → IsUnit (k : R)) {vol : R} (hvol : 0 < vol)
    {t M m N : Rˣ → R}
    (ht : ∀ q : Rˣ, 1 < (q : R) → 4 * (q : R) ≤ 5 → t q * (((q : R) - ↑q⁻¹) ^ 2 + 4) =
      4 + ((q : R) - ↑q⁻¹) ^ 2 - 3 * ((q : R) - ↑q⁻¹) ^ 4 - ((q : R) - ↑q⁻¹) ^ 6)
    (hM : ∀ q : Rˣ, 1 < (q : R) → 4 * (q : R) ≤ 5 → M q * (1 - (↑q⁻¹ : R)) ^ 2 = vol)
    (hm : ∀ q : Rˣ, 1 < (q : R) → 4 * (q : R) ≤ 5 → m q =
      2 * M q * |t q * (↑q⁻¹ : R) ^ 3 * (((q : R) + ↑q⁻¹) * ((q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2))| - 12)
    (hN : ∀ q : Rˣ, 1 < (q : R) → 4 * (q : R) ≤ 5 → 1 ≤ N q) :
    ¬∃ (c : R) (n : ℕ), 0 ≤ c ∧ ∀ q : Rˣ, 1 < (q : R) → 4 * (q : R) ≤ 5 → N q * m q = c * (q : R) ^ n := by
  rintro ⟨c, n, hc, h⟩
  obtain ⟨k, hk⟩ := Archimedean.arch (c * 2 ^ n + 12) (show 0 < 2 * vol by linarith)
  rw [nsmul_eq_mul] at hk
  obtain ⟨a, ha⟩ := hu (k + 4) (by omega)
  obtain ⟨b, hb⟩ := hu (k + 5) (by omega)
  push_cast at ha hb
  have ea : (↑a⁻¹ : R) * (k + 4) = 1 := by rw [← ha]; exact a.inv_mul
  have eb : (↑b⁻¹ : R) * (k + 5) = 1 := by rw [← hb]; exact b.inv_mul
  have hk0 : (0 : R) ≤ k := Nat.cast_nonneg k
  have a0 : 0 < (↑a⁻¹ : R) := by
    by_contra h0; nlinarith [not_lt.1 h0]
  have b0 : 0 < (↑b⁻¹ : R) := by
    by_contra h0; nlinarith [not_lt.1 h0]
  have hqv : ((b * a⁻¹ : Rˣ) : R) = 1 + ↑a⁻¹ := by
    rw [Units.val_mul, hb]; linear_combination ea
  have hrv : (((b * a⁻¹)⁻¹ : Rˣ) : R) = 1 - ↑b⁻¹ := by
    rw [mul_inv_rev, inv_inv, Units.val_mul, ha]; linear_combination eb
  have h1 : 1 < ((b * a⁻¹ : Rˣ) : R) := by rw [hqv]; linarith
  have h2 : 4 * ((b * a⁻¹ : Rˣ) : R) ≤ 5 := by
    rw [hqv]; nlinarith [mul_nonneg a0.le hk0]
  have hsm : (c * 2 ^ n + 12) * (1 - (((b * a⁻¹)⁻¹ : Rˣ) : R)) ^ 2 < 2 * vol := by
    rw [hrv, sub_sub_cancel]
    have hb1 : (↑b⁻¹ : R) ≤ 1 := by nlinarith [mul_nonneg b0.le hk0]
    have hkb : (k : R) * ↑b⁻¹ < 1 := by nlinarith
    have s1 : (c * 2 ^ n + 12) * (↑b⁻¹ : R) ^ 2 ≤ (k * (2 * vol)) * (↑b⁻¹ : R) ^ 2 :=
      mul_le_mul_of_nonneg_right hk (sq_nonneg _)
    have s2 : (k : R) * (↑b⁻¹ : R) ^ 2 < 1 := by nlinarith [mul_nonneg hk0 b0.le]
    have s3 := mul_lt_mul_of_pos_right s2 (show 0 < 2 * vol by linarith)
    linarith
  have hlt := power_lt (n := n) (b * a⁻¹).mul_inv h1 h2 (ht _ h1 h2) (hM _ h1 h2) (hm _ h1 h2)
    (hN _ h1 h2) hc hsm
  rw [h _ h1 h2] at hlt
  exact lt_irrefl _ hlt

end QOU.Observations.VevNoPowerLaw
