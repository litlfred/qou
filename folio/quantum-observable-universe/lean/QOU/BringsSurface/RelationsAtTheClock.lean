/-
  QOU.BringsSurface.RelationsAtTheClock
  Work note: docs/audits/2027-01-02-why-the-closings-vanish.md
-/
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Which relations between the closings hold at a given point

An operator has the values `x₁, x₂` on a strand of degree two and `x₃, x₄, x₅` on a strand of degree
three, with sum zero. Write `s = x₁ + x₂`, `p = x₁ x₂`, `e` and `c` for the second and third elementary
symmetric polynomial of `x₃, x₄, x₅`. Suppose that `p = s² - e` and `c = s p - s e`. By `power_sums` this holds if the sums of squares and of
cubes vanish and `2` and `3` are not zero divisors. Suppose also that no relation `m p = n s²` holds with
`m, n` in a subring `k`, except `m = n = 0`. Then the only relation `p = a s² + b e` with coefficients in
`k` is `p = s² - e`. If `s` is not a zero divisor, the only relation `c = d s³ + f s e` with coefficients
in `k` is `c = s³ - 2 s e`.
-/

namespace QOU.BringsSurface.RelationsAtTheClock

variable {K : Type*} [CommRing K]

/-- The sums of squares and of cubes, written with the quantities of the two strands. -/
theorem power_sums (x₁ x₂ x₃ x₄ x₅ : K) (h : x₁ + x₂ + x₃ + x₄ + x₅ = 0) :
    x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 + x₅ ^ 2
        = 2 * ((x₁ + x₂) ^ 2 - (x₃ * x₄ + x₃ * x₅ + x₄ * x₅) - x₁ * x₂) ∧
      x₁ ^ 3 + x₂ ^ 3 + x₃ ^ 3 + x₄ ^ 3 + x₅ ^ 3
        = 3 * (x₃ * x₄ * x₅ - (x₁ + x₂) * (x₁ * x₂)
            + (x₁ + x₂) * (x₃ * x₄ + x₃ * x₅ + x₄ * x₅)) := by
  obtain rfl : x₅ = -(x₁ + x₂ + x₃ + x₄) := by linear_combination h
  constructor <;> ring

/-- The quadratic relation with coefficients in `k` is unique. -/
theorem quadratic_unique (k : Subring K) {s p e a b : K} (ha : a ∈ k) (hb : b ∈ k)
    (free : ∀ m ∈ k, ∀ n ∈ k, m * p = n * s ^ 2 → m = 0 ∧ n = 0)
    (h₂ : p = s ^ 2 - e) (h : p = a * s ^ 2 + b * e) : a = 1 ∧ b = -1 := by
  obtain ⟨h₁, h₃⟩ := free (1 + b) (k.add_mem k.one_mem hb) (a + b) (k.add_mem ha hb)
    (by linear_combination h + b * h₂)
  exact ⟨by linear_combination h₃ - h₁, by linear_combination h₁⟩

/-- The cubic relation with coefficients in `k` is unique. -/
theorem cubic_unique (k : Subring K) {s p e c d f : K} (hd : d ∈ k) (hf : f ∈ k)
    (free : ∀ m ∈ k, ∀ n ∈ k, m * p = n * s ^ 2 → m = 0 ∧ n = 0)
    (hs : ∀ y, s * y = 0 → y = 0)
    (h₂ : p = s ^ 2 - e) (h₃ : c = s * p - s * e) (h : c = d * s ^ 3 + f * (s * e)) :
    d = 1 ∧ f = -2 := by
  have two : (2 : K) ∈ k := by
    have := k.add_mem k.one_mem k.one_mem
    rwa [one_add_one_eq_two] at this
  have key := hs ((2 + f) * p - (1 + d + f) * s ^ 2)
    (by linear_combination h - h₃ + (f + 1) * s * h₂)
  obtain ⟨h₄, h₅⟩ := free (2 + f) (k.add_mem two hf) (1 + d + f)
    (k.add_mem (k.add_mem k.one_mem hd) hf) (by linear_combination key)
  exact ⟨by linear_combination h₅ - h₄, by linear_combination h₄⟩

end QOU.BringsSurface.RelationsAtTheClock
