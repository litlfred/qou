/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-18-muon-conditional-six-step.md
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Round 2 : exact algebraic identities behind Park's constants for 4₁

Ring-first, no fractions, no ℝ. `s` stands for √3 through `s * s = 3` only.
Scope (a). These are the algebraic shadows of:

* Park Thm 5.1 exponent split, with N = 2n:
  (3N² − 1) = 3(N² − 1) + 2, i.e. (n² − 1/12)/π = (N² − 1)/(4π) + 1/(6π), multiplied by 12π.
* The Weber class invariant at τ = 2√−3: 𝔣₁(τ)²⁴ = 2¹⁰(2 + √3)³ is a root of x² − 53248x + 2²⁰.
* With A = (9 + 7√3)/√2 and B = 4(2 + √3), where 2^{−1/3}𝔣⁸ = A + B and 2^{−1/3}𝔣₂⁸ = A − B:
  A² − B² = 2 − √3, a unit (inverse 2 + √3). This gives
  c₊ + c₋ = Vol/(3π) + (1/6)log 2 − (1/4)log(2 + √3).
  Stated with 2A² in place of A², so that no √2 is needed.
-/

namespace QOU.MassTheory.MuonConditional.ParkFig8

/-- Park's odd-power exponent, multiplied by 12π, at N = 2n:
12(n² − 1/12) = 3(N² − 1) + 2. -/
theorem exponent_split {R : Type*} [CommRing R] (n : R) :
    12 * n ^ 2 - 1 = 3 * ((2 * n) ^ 2 - 1) + 2 := by ring

/-- (2 + √3)³ = 26 + 15√3. -/
theorem cube_unit {R : Type*} [CommRing R] (s : R) (hs : s * s = 3) :
    (2 + s) ^ 3 = 26 + 15 * s := by
  linear_combination (s + 6) * hs

/-- 𝔣₁(2√−3)²⁴ = 2¹⁰(2 + √3)³ is a root of x² − 53248x + 1048576. -/
theorem weber_f1_minpoly {R : Type*} [CommRing R] (s : R) (hs : s * s = 3) :
    (1024 * (26 + 15 * s)) ^ 2 - 53248 * (1024 * (26 + 15 * s)) + 1048576 = 0 := by
  linear_combination (1024 * 1024 * 225) * hs

/-- (2 + √3)(2 − √3) = 1: the unit in c₊ + c₋. -/
theorem unit_inv {R : Type*} [CommRing R] (s : R) (hs : s * s = 3) :
    (2 + s) * (2 - s) = 1 := by
  linear_combination (-1 : R) * hs

/-- 2A² = (9 + 7√3)² and B² = (4(2 + √3))², and 2A² − 2B² = 2(2 − √3).
This is the √2-free form of A² − B² = 2 − √3. -/
theorem weber_product {R : Type*} [CommRing R] (s : R) (hs : s * s = 3) :
    (9 + 7 * s) ^ 2 - 2 * (4 * (2 + s)) ^ 2 = 2 * (2 - s) := by
  linear_combination (49 - 32 : R) * hs

end QOU.MassTheory.MuonConditional.ParkFig8
