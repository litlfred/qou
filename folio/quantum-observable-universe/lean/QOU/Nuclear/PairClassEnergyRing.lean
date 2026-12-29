import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# An energy that counts like and unlike pairs has no linear term, over a commutative ring

`QOU.Nuclear.NucleonSU4Characters` proves over the integers that an energy with one value for every
like pair and one for every unlike pair cannot give the form `t² + 8 t` of the Wigner supermultiplet
energy. Here the coefficients lie in any commutative ring in which `2` is not a zero divisor.

* `pairClass_even_in_t`: the pair-class energy depends on `t = N - Z` only through `t²`.
* `pairClass_not_su4_even`, `pairClass_not_su4_odd`, `pairClass_not_su4_four`: if
  `α + β t² = κ (t² + 8 t)` for all even `t`, for all odd `t`, or for all `t` divisible by four, then
  `α = β = κ = 0`.

The hypothesis on `2` is needed: where `2 = 0` the form `t² + 8 t` is `t²`, and `α = 0`, `β = κ = 1`
solves the equation (`pairClass_su4_two`).
-/

namespace QOU.Nuclear.PairClassEnergyRing

variable {R : Type*} [CommRing R]

/-- The pair-class energy at fixed `A = Z + N` is a function of `t²`, where `t = N - Z`. -/
theorem pairClass_even_in_t (a b Z N : R) :
    2 * (a * (Z * (Z - 1) + N * (N - 1)) + 2 * b * (Z * N))
      = (a - b) * (N - Z) ^ 2 + (a + b) * (Z + N) ^ 2 - 2 * a * (Z + N) := by
  ring

private theorem eq_zero_of_pow_two_mul (h2 : ∀ x : R, 2 * x = 0 → x = 0) (n : ℕ) (x : R)
    (h : 2 ^ n * x = 0) : x = 0 := by
  induction n with
  | zero => simpa using h
  | succ n ih => exact ih (h2 _ (by linear_combination h))

/-- **No linear term, `t` even.** -/
theorem pairClass_not_su4_even (h2 : ∀ x : R, 2 * x = 0 → x = 0) (α β κ : R)
    (h : ∀ k : ℕ, α + β * (2 * k) ^ 2 = κ * ((2 * k) ^ 2 + 8 * (2 * k))) :
    α = 0 ∧ β = 0 ∧ κ = 0 := by
  have h0 := h 0
  have h1 := h 1
  have h3 := h 2
  push_cast at h0 h1 h3
  have hα : α = 0 := by linear_combination h0
  have hκ : κ = 0 := eq_zero_of_pow_two_mul h2 5 κ (by linear_combination h3 - 4 * h1 + 3 * h0)
  have hβ : β = 0 := eq_zero_of_pow_two_mul h2 2 β (by linear_combination h1 - h0 + 20 * hκ)
  exact ⟨hα, hβ, hκ⟩

/-- **No linear term, `t` odd.** -/
theorem pairClass_not_su4_odd (h2 : ∀ x : R, 2 * x = 0 → x = 0) (α β κ : R)
    (h : ∀ k : ℕ, α + β * (2 * k + 1) ^ 2 = κ * ((2 * k + 1) ^ 2 + 8 * (2 * k + 1))) :
    α = 0 ∧ β = 0 ∧ κ = 0 := by
  have h0 := h 0
  have h1 := h 1
  have h3 := h 2
  push_cast at h0 h1 h3
  have hκ : κ = 0 := eq_zero_of_pow_two_mul h2 4 κ (by linear_combination h3 - 3 * h1 + 2 * h0)
  have hβ : β = 0 := eq_zero_of_pow_two_mul h2 3 β (by linear_combination h1 - h0 + 24 * hκ)
  have hα : α = 0 := by linear_combination h0 - hβ + 9 * hκ
  exact ⟨hα, hβ, hκ⟩

/-- **No linear term, `t` divisible by four.** -/
theorem pairClass_not_su4_four (h2 : ∀ x : R, 2 * x = 0 → x = 0) (α β κ : R)
    (h : ∀ k : ℕ, α + β * (4 * k) ^ 2 = κ * ((4 * k) ^ 2 + 8 * (4 * k))) :
    α = 0 ∧ β = 0 ∧ κ = 0 := by
  have h0 := h 0
  have h1 := h 1
  have h3 := h 2
  push_cast at h0 h1 h3
  have hα : α = 0 := by linear_combination h0
  have hκ : κ = 0 := eq_zero_of_pow_two_mul h2 6 κ (by linear_combination h3 - 4 * h1 + 3 * h0)
  have hβ : β = 0 := eq_zero_of_pow_two_mul h2 4 β (by linear_combination h1 - h0 + 48 * hκ)
  exact ⟨hα, hβ, hκ⟩

/-- Where `2 = 0` the conclusion fails: `α = 0`, `β = κ = 1` solves the equation for every `t`. -/
theorem pairClass_su4_two (h2 : (2 : R) = 0) (t : R) :
    (0 : R) + 1 * t ^ 2 = 1 * (t ^ 2 + 8 * t) := by
  linear_combination (-4 * t) * h2

end QOU.Nuclear.PairClassEnergyRing
