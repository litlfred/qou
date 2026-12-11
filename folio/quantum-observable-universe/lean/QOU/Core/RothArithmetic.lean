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
  classical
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

end MvPolynomial
