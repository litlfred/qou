import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Int.Units
import Mathlib.Algebra.Ring.GeomSum

/-!
# The categorical action's own ring has no integer augmentation

Companion to `NPSecondOrderClassification` and `NPSecondOrderObstructions`. Those files fix the
second-order n–p coefficient `m` only up to an integer, and the integer-gap theorem
(`NPSecondOrderObstructions.integer_m_forbidden_open_interval`) shows that no integer closes the
split. Both rest on an augmentation `ε : R → ℤ` at `q = 1` (`NPSecondOrderClassification.BarAug`).

The categorical action of the paper is the closure `ev ∘ swap ∘ (Φ ⊗ id) ∘ coev`. In convention D
its Markov parameter is `z_D = q³/(q² + 1) = q²·[2]⁻¹`, and its loop value is `[2] = q + q⁻¹`. So
the ring in which the action takes its values contains an inverse `e` of `[2]`. This file records
what that does to the second-order bookkeeping, over any commutative ring `R` with `q·qi = 1`
and `e·(q + qi) = 1`.

1. `no_int_augmentation`: there is no ring map `ε : R → ℤ` with `ε q = 1`. So `BarAug`, and with
   it the integer classification of `m`, does not apply to the ring of the categorical action.
2. `zD_mul`: `(q² + 1)·(q²·e) = q³`, so `q²·e` is the convention-D Markov parameter.
3. `two_e_sub_one`: `2e − 1 = −e·qi·(q − 1)²`, so `2e ≡ 1` modulo `(q − 1)²`.
4. `four_e_second_order`: `4e − 2 + (q − 1)² = e·qi·(q − 1)³·(q + 1)`, that is `2e ≡ 1 − u²/2`:
   the bar-even element `2e` has second-order coefficient `−1/2`.
5. `dyadic_level`: for every `k`, `(q − 1)³ ∣ 2ᵏ·eᵏ·(q + qi − 2) − (q − 1)²`. The bar-even element
   `eᵏ·([2] − 2)` vanishes at `q = 1` and has second-order coefficient `2⁻ᵏ`. Adding integer
   multiples of these to the cell moves `m` by any dyadic rational.

## What is NOT claimed

That the n–p cell is read in this ring, or which power of `e` it carries: those are the open
choices. Item 5 shows that allowing `e` makes `m` range over all dyadic rationals, so it removes
the integer obstruction without fixing `m`; fixing it needs a principle that bounds the power of
`[2]⁻¹` and picks the carrier. No measured value appears.
-/

namespace QOU.Nuclear.NPLoopValueRing

variable {R : Type*} [CommRing R] {q qi e : R}

/-- **No integer augmentation.** If `q` is a unit and `q + q⁻¹` is invertible, no ring map to `ℤ`
sends `q` to `1`: it would send `q + q⁻¹` to the non-unit `2`. -/
theorem no_int_augmentation (hq : q * qi = 1) (he : e * (q + qi) = 1) :
    ¬ ∃ ε : R →+* ℤ, ε q = 1 := by
  rintro ⟨ε, hε⟩
  have h1 : ε q * ε qi = 1 := by rw [← map_mul, hq, map_one]
  rw [hε, one_mul] at h1
  have h2 : ε e * (ε q + ε qi) = 1 := by rw [← map_add, ← map_mul, he, map_one]
  rw [hε, h1] at h2
  omega

/-- `q²·e` is the convention-D Markov parameter: `(q² + 1)·(q²·e) = q³`. -/
theorem zD_mul (hq : q * qi = 1) (he : e * (q + qi) = 1) :
    (q ^ 2 + 1) * (q ^ 2 * e) = q ^ 3 := by
  linear_combination (-(e * q ^ 2)) * hq + q ^ 3 * he

/-- `[2] − 2 = q⁻¹·(q − 1)²`. -/
theorem two_sub (hq : q * qi = 1) : q + qi - 2 = qi * (q - 1) ^ 2 := by
  linear_combination (2 - q) * hq

/-- `2e − 1 = −e·q⁻¹·(q − 1)²`. -/
theorem two_e_sub_one (hq : q * qi = 1) (he : e * (q + qi) = 1) :
    2 * e - 1 = -(e * qi * (q - 1) ^ 2) := by
  linear_combination (e * (q - 2)) * hq + he

/-- **Second order of `2e`.** `4e − 2 + (q − 1)² = e·q⁻¹·(q − 1)³·(q + 1)`: in the ring of the
categorical action `2e = 1 − u²/2 + O(u³)`, a half-integer second-order coefficient. -/
theorem four_e_second_order (hq : q * qi = 1) (he : e * (q + qi) = 1) :
    4 * e - 2 + (q - 1) ^ 2 = e * qi * (q - 1) ^ 3 * (q + 1) := by
  linear_combination (-(e * (q ^ 3 - 2 * q ^ 2 - q + 4))) * hq + (-q ^ 2 + 2 * q + 1) * he

theorem four_e_second_order_dvd (hq : q * qi = 1) (he : e * (q + qi) = 1) :
    (q - 1) ^ 3 ∣ 4 * e - 2 + (q - 1) ^ 2 :=
  ⟨e * qi * (q + 1), by rw [four_e_second_order hq he]; ring⟩

/-- `(2e)ᵏ·q⁻¹ ≡ 1` modulo `q − 1`. -/
theorem two_e_pow_qi (hq : q * qi = 1) (he : e * (q + qi) = 1) (k : ℕ) :
    (q - 1) ∣ (2 * e) ^ k * qi - 1 := by
  have h1 : (q - 1) ∣ 2 * e - 1 :=
    ⟨-(e * qi * (q - 1)), by rw [two_e_sub_one hq he]; ring⟩
  have h2 : (q - 1) ∣ (2 * e) ^ k - 1 := by
    have := sub_dvd_pow_sub_pow (2 * e) 1 k
    rw [one_pow] at this
    exact h1.trans this
  have h3 : (q - 1) ∣ qi - 1 := ⟨-qi, by linear_combination hq⟩
  obtain ⟨a, ha⟩ := h2
  obtain ⟨b, hb⟩ := h3
  exact ⟨a * qi + b, by linear_combination qi * ha + hb⟩

/-- **Dyadic levels.** `eᵏ·([2] − 2)` is bar-even, vanishes at `q = 1`, and
`2ᵏ·eᵏ·([2] − 2) ≡ (q − 1)²` modulo `(q − 1)³`: its second-order coefficient is `2⁻ᵏ`. -/
theorem dyadic_level (hq : q * qi = 1) (he : e * (q + qi) = 1) (k : ℕ) :
    (q - 1) ^ 3 ∣ 2 ^ k * (e ^ k * (q + qi - 2)) - (q - 1) ^ 2 := by
  obtain ⟨c, hc⟩ := two_e_pow_qi hq he k
  refine ⟨c, ?_⟩
  rw [two_sub hq]
  have : (2 : R) ^ k * (e ^ k * (qi * (q - 1) ^ 2)) = ((2 * e) ^ k * qi) * (q - 1) ^ 2 := by
    rw [mul_pow]; ring
  rw [this]
  linear_combination (q - 1) ^ 2 * hc

end QOU.Nuclear.NPLoopValueRing
