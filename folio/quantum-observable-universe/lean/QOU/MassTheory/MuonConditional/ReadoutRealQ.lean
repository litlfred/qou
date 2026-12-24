/-
Copyright (c) 2026 litlfred. All rights reserved.
Audit: docs/audits/2026-12-18-muon-conditional-six-step.md
-/
/-
clean algebraic identities behind attack B (2026-12-18).
Any commutative ring; no ℝ, no division.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

namespace QOU.MassTheory.MuonConditional.ReadoutRealQ

variable {R : Type*} [CommRing R]

/-- The 4₁ shape `ζ` (`ζ² − ζ + 1 = 0`): `1 − ζ` is a unit with inverse `ζ`, i.e. `ζ(1 − ζ) = 1`. -/
theorem shape_mul_one_sub {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) : ζ * (1 - ζ) = 1 := by
  linear_combination -h

/-- `Li₀(ζ) = ζ/(1 − ζ) = ζ²`, stated without division: `(1 − ζ)·ζ² = ζ`. -/
theorem li_zero_shape {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) : (1 - ζ) * ζ ^ 2 = ζ := by
  linear_combination (-ζ) * h

/-- `(1 − ζ)³ = −1`, so `Li₋₂(ζ) = ζ(1 + ζ)/(1 − ζ)³ = −(2ζ − 1)`: `(1 − ζ)³·(−(2ζ − 1)) = ζ(1 + ζ)`. -/
theorem one_sub_shape_cube {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) : (1 - ζ) ^ 3 = -1 := by
  linear_combination (2 - ζ) * h

theorem li_neg_two_shape {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) :
    (1 - ζ) ^ 3 * (-(2 * ζ - 1)) = ζ * (1 + ζ) := by
  rw [one_sub_shape_cube h]; linear_combination (-1 : R) * h

/-- `48·B₂(a/2) = 12a² − 24a + 8` (integer form of `B₂(x) = x² − x + 1/6`). Shift ½ (Faddeev, `a = 1`)
and shift 0 (cyclic, `a = 0`): `2·48B₂(½) + 48B₂(0) = 0`, i.e. the first corrections are in ratio `−1 : 2`. -/
def fortyEightB2Half (a : R) : R := 12 * a ^ 2 - 24 * a + 8

theorem faddeev_cyclic_ratio : 2 * fortyEightB2Half (1 : R) + fortyEightB2Half (0 : R) = 0 := by
  simp only [fortyEightB2Half]; ring

/-- The 4₁ two-loop term in the log of the series Φ̂: `697 − 11² = 2·288` and `54·288 = 72²·3` (so the term is `1/54`). -/
theorem two_loop_fortyone : ((697 : ℤ) - 11 ^ 2) = 2 * 288 ∧ (54 : ℤ) * 288 = 72 ^ 2 * 3 := by
  norm_num

end QOU.MassTheory.MuonConditional.ReadoutRealQ
