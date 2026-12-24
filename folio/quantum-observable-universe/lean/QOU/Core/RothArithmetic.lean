import MathlibExt.RothAuxiliaryPolynomial
import MathlibExt.WronskianHeight
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Pure arithmetic behind the Roth–Siegel height bound

Bean `qou-ifwe` (per-theorem paydown, issue #12311). Moved here from
`QOU.Transcendental.MathlibExt.RothSiegelBound`: three statements that use no analysis at all.

* `card_idxBoxF_le_two_pow`: the unknown count `#box ≤ 2^{Σ r_h}`.
* `pow_le_pow_of_height`: `A ≤ C₀·W^S`, `S ≤ 2m·r₀` and `C₀^{mq}·W^{2m²q} ≤ H₀^p` give
  `A^{mq} ≤ H₀^{r₀p}` over `ℤ`.
* `le_pow_of_le`: `T ≤ H₀` gives `T ≤ H₀^p` for `p ≥ 1`.

Names and namespace (`MvPolynomial`) are unchanged.
-/

open Finset

namespace MvPolynomial

/-- **The box, in the budget's currency.**  `#box ≤ 2^{Σ r_h}` — the unknown count grows only
exponentially in the total degree. -/
theorem card_idxBoxF_le_two_pow {m : ℕ} (r : Fin m → ℕ) :
    Fintype.card {n // n ∈ idxBoxF r} ≤ 2 ^ (∑ h, r h) := by
  rw [Fintype.card_coe, card_idxBoxF, card_idxBox]
  exact prod_succ_le_two_pow_sum r

/-- **The arithmetic.**  `A ≤ C₀·W^S` with `S ≤ 2m·r₀` and `C₀^{mq}·W^{2m²q} ≤ H₀^p` gives
`A^{mq} ≤ H₀^{r₀p}` — the height clause, from a condition on `H₀` alone. -/
theorem pow_le_pow_of_height {A C₀ W H₀ : ℤ} {S r₀ m q p : ℕ}
    (hA0 : 0 ≤ A) (hA : A ≤ C₀ * W ^ S) (hC₀1 : 1 ≤ C₀) (hW1 : 1 ≤ W)
    (hS : S ≤ 2 * m * r₀) (hr₀ : 1 ≤ r₀)
    (hH : C₀ ^ (m * q) * W ^ (2 * m * m * q) ≤ H₀ ^ p) :
    A ^ (m * q) ≤ H₀ ^ (r₀ * p) := by
  have hC₀0 : (0 : ℤ) ≤ C₀ := le_trans zero_le_one hC₀1
  have hW0 : (0 : ℤ) ≤ W := le_trans zero_le_one hW1
  have hbase : (0 : ℤ) ≤ C₀ ^ (m * q) * W ^ (2 * m * m * q) := by positivity
  -- the left side, expanded
  have hL : A ^ (m * q) ≤ C₀ ^ (m * q) * W ^ (S * (m * q)) := by
    calc A ^ (m * q) ≤ (C₀ * W ^ S) ^ (m * q) := pow_le_pow_left₀ hA0 hA _
      _ = C₀ ^ (m * q) * W ^ (S * (m * q)) := by rw [mul_pow, ← pow_mul]
  have hexp : S * (m * q) ≤ 2 * m * m * q * r₀ := by nlinarith [hS, Nat.zero_le (m * q)]
  have hL2 : C₀ ^ (m * q) * W ^ (S * (m * q))
      ≤ C₀ ^ (m * q) * W ^ (2 * m * m * q * r₀) :=
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hW1 hexp) (by positivity)
  -- the right side, expanded
  have hR : (C₀ ^ (m * q) * W ^ (2 * m * m * q)) ^ r₀ ≤ (H₀ ^ p) ^ r₀ :=
    pow_le_pow_left₀ hbase hH _
  have hRexp : (H₀ ^ p) ^ r₀ = H₀ ^ (r₀ * p) := by rw [← pow_mul, mul_comm]
  have hRL : C₀ ^ (m * q) * W ^ (2 * m * m * q * r₀)
      ≤ (C₀ ^ (m * q) * W ^ (2 * m * m * q)) ^ r₀ := by
    rw [mul_pow, ← pow_mul, ← pow_mul]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    exact pow_le_pow_right₀ hC₀1 (by nlinarith [hr₀, Nat.zero_le (m * q)])
  rw [← hRexp]
  exact le_trans hL (le_trans hL2 (le_trans hRL hR))

/-- `T ≤ H₀` gives `T ≤ H₀^p` for `p ≥ 1`, so a **floor on the selected heights** discharges the
height clause's premise — and the selection already takes a floor. -/
theorem le_pow_of_le {T H₀ : ℤ} {p : ℕ} (hT1 : 1 ≤ T) (hp : 1 ≤ p) (h : T ≤ H₀) :
    T ≤ H₀ ^ p := by
  have hH₀1 : 1 ≤ H₀ := le_trans hT1 h
  calc T ≤ H₀ := h
    _ = H₀ ^ 1 := (pow_one H₀).symm
    _ ≤ H₀ ^ p := pow_le_pow_right₀ hH₀1 hp

/-! ## Heights of rationals

Moved from `QOU.Transcendental.MathlibExt.RothFinalAssembly` (owner card 2026-12-11, "Core moves,
then split per precedent"): these three statements are about `ℚ`, `ℤ` and `ℕ` only, so they belong on the
algebraic side. Names, namespace and statements are unchanged. -/

/-- **The height of any representation bounds the height.**  For `b ≠ 0`, reducing `a/b` divides the
numerator and the denominator, so `H(a/b) ≤ max(|a|, |b|)` whether or not `a/b` was in lowest
terms.  Both scaling bounds are this lemma at a different representation. -/
theorem height_divInt_le {a b : ℤ} (hb : b ≠ 0) :
    max (Rat.divInt a b).num.natAbs (Rat.divInt a b).den ≤ max a.natAbs b.natAbs := by
  have hden : (Rat.divInt a b).den ≤ b.natAbs := by
    have hdvd : (((Rat.divInt a b).den : ℤ)) ∣ b := Rat.den_dvd a b
    have hle := Nat.le_of_dvd (Int.natAbs_pos.mpr hb) (Int.natAbs_dvd_natAbs.mpr hdvd)
    rwa [Int.natAbs_natCast] at hle
  refine max_le ?_ (le_trans hden (le_max_right _ _))
  rcases eq_or_ne a 0 with rfl | ha
  · simp
  · exact le_trans (Nat.le_of_dvd (Int.natAbs_pos.mpr ha)
      (Int.natAbs_dvd_natAbs.mpr (Rat.num_dvd a hb))) (le_max_left _ _)

/-- **`H(nκ) ≤ n·H(κ)`**, from the representation `nκ = (n·κ.num)/κ.den`. -/
theorem height_nsmul_le {n : ℕ} (hn : 0 < n) (κ : ℚ) :
    max (((n : ℚ) * κ).num.natAbs) (((n : ℚ) * κ).den)
      ≤ n * max κ.num.natAbs κ.den := by
  have hden0 : ((κ.den : ℕ) : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr κ.den_nz
  have hrepr : ((n : ℚ) * κ) = Rat.divInt ((n : ℤ) * κ.num) ((κ.den : ℕ) : ℤ) := by
    rw [Rat.divInt_eq_div]
    conv_lhs => rw [← Rat.num_div_den κ]
    push_cast
    ring
  rw [hrepr]
  refine le_trans (height_divInt_le hden0) ?_
  rw [Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast]
  refine max_le (Nat.mul_le_mul_left n (le_max_left _ _)) ?_
  calc κ.den ≤ max κ.num.natAbs κ.den := le_max_right _ _
    _ = 1 * max κ.num.natAbs κ.den := (one_mul _).symm
    _ ≤ n * max κ.num.natAbs κ.den := Nat.mul_le_mul_right _ hn

/-- **Every rational has height at least 1**, because its denominator does. -/
theorem one_le_height (κ : ℚ) : 1 ≤ max κ.num.natAbs κ.den :=
  le_trans κ.pos (le_max_right _ _)

end MvPolynomial
