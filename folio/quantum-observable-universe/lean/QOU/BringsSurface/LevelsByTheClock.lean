/-
  QOU.BringsSurface.LevelsByTheClock
  Work note: docs/audits/2027-01-02-what-is-seen-round-the-clock.md
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# One tick of the clock on the exterior states of two strands on a line

Two strands of degrees `d` and `e` carry the line charges `e` and `-d`. The corner `(i, j)` has `i`
strands of the first and `j` of the second kind, and the charge `e i - d j`. The exponent of one tick,
times `d e (d + e)`, is the sum of the three terms on the left of `corner_tick`. So the exponent is the
whole number `i (d + 1 - i) + j (e + 1 - j)` minus `(i + j)² / (d + e)`: what is not whole depends on the
level `i + j` only.
-/

namespace QOU.BringsSurface.LevelsByTheClock

variable {R : Type*} [CommRing R]

/-- One tick on the corner `(i, j)`, times `d e (d + e)`. -/
theorem corner_tick (d e i j : R) :
    e * (d + e) * (i * (d - i) * (d + 1)) + d * (d + e) * (j * (e - j) * (e + 1))
        + (e * i - d * j) ^ 2
      = d * e * (d + e) * (i * (d + 1 - i) + j * (e + 1 - j)) - d * e * (i + j) ^ 2 := by
  ring

/-- The charge of a corner is `e` times its level, up to multiples of `d + e`. -/
theorem charge_level (d e i j : R) : (d + e) ∣ (e * i - d * j) - e * (i + j) :=
  ⟨-j, by ring⟩

/-- Levels one and two of the inverse values are levels four and three of the values, divided by level
five. -/
theorem mirror {x₁ x₂ x₃ x₄ x₅ y₁ y₂ y₃ y₄ y₅ : R} (h₁ : x₁ * y₁ = 1) (h₂ : x₂ * y₂ = 1)
    (h₃ : x₃ * y₃ = 1) (h₄ : x₄ * y₄ = 1) (h₅ : x₅ * y₅ = 1) :
    (x₁ * x₂ * x₃ * x₄ * x₅) * (y₁ + y₂ + y₃ + y₄ + y₅)
        = x₂ * x₃ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₂ * x₃ * x₅
          + x₁ * x₂ * x₃ * x₄ ∧
      (x₁ * x₂ * x₃ * x₄ * x₅) * (y₁ * y₂ + y₁ * y₃ + y₁ * y₄ + y₁ * y₅ + y₂ * y₃ + y₂ * y₄
          + y₂ * y₅ + y₃ * y₄ + y₃ * y₅ + y₄ * y₅)
        = x₃ * x₄ * x₅ + x₂ * x₄ * x₅ + x₂ * x₃ * x₅ + x₂ * x₃ * x₄ + x₁ * x₄ * x₅ + x₁ * x₃ * x₅
          + x₁ * x₃ * x₄ + x₁ * x₂ * x₅ + x₁ * x₂ * x₄ + x₁ * x₂ * x₃ := by
  have pair : ∀ {a b c d : R}, a * b = 1 → c * d = 1 → a * c * (b * d) = 1 := by
    intro a b c d h h'
    linear_combination c * d * h + h'
  constructor
  · linear_combination x₂ * x₃ * x₄ * x₅ * h₁ + x₁ * x₃ * x₄ * x₅ * h₂ + x₁ * x₂ * x₄ * x₅ * h₃
      + x₁ * x₂ * x₃ * x₅ * h₄ + x₁ * x₂ * x₃ * x₄ * h₅
  · linear_combination x₃ * x₄ * x₅ * pair h₁ h₂ + x₂ * x₄ * x₅ * pair h₁ h₃
      + x₂ * x₃ * x₅ * pair h₁ h₄ + x₂ * x₃ * x₄ * pair h₁ h₅ + x₁ * x₄ * x₅ * pair h₂ h₃
      + x₁ * x₃ * x₅ * pair h₂ h₄ + x₁ * x₃ * x₄ * pair h₂ h₅ + x₁ * x₂ * x₅ * pair h₃ h₄
      + x₁ * x₂ * x₄ * pair h₃ h₅ + x₁ * x₂ * x₃ * pair h₄ h₅

end QOU.BringsSurface.LevelsByTheClock
