import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Data.Rat.Init
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# QOU.Knot.HomflySkeinReference — the 2-strand skein reference, and a mirror

Bean `qou-7ue5`. Proves over any `[CommRing R]` with unit parameters `(v z : Rˣ)` (§7c) that
the two `computations/` 2-strand HOMFLY implementations (`homflypt_reference_qa._torus_homfly`
and `homflypt_engine.homflypt_2strand`) are related by the HOMFLY mirror substitution
`(v, z) ↦ (v⁻¹, −z)`:

* `skein_two` : `skein v z 2 = v z + (v − v³) z⁻¹`.
* `skein_three` : `skein v z 3 = 2v² − v⁴ + v² z²`.
* `engine_k2_is_mirror` / `engine_k3_is_mirror` : the engine's `k = 2, 3` table entries equal
  `skein v⁻¹ (-z) 2` and `skein v⁻¹ (-z) 3`.
* `plain_inversion_ne_mirror` / `plain_inversion_eq_mirror_at_three` : rational witness at
  `v = 1/2, z = ±1` separating `v ↦ v⁻¹` from `(v, z) ↦ (v⁻¹, −z)`.

## References
- [lickorish1997] W. B. R. Lickorish, *An Introduction to Knot Theory*, ch. 15.
- [leitner2026] `computations/homflypt_reference_qa.py`, `computations/homflypt_engine.py`.
-/

namespace QOU.Knot.HomflySkeinReference

variable {R : Type*} [CommRing R]

/-- The 2-strand skein recurrence for `P(closure(σ₁ⁿ))` in the Lickorish convention
`v⁻¹P(L₊) − vP(L₋) = zP(L₀)` for units `v z : Rˣ`. -/
def skein (v z : Rˣ) : ℕ → R
  | 0 => ((↑v⁻¹ : R) - (v : R)) * (↑z⁻¹ : R)
  | 1 => 1
  | (n + 2) => (v : R) ^ 2 * skein v z n + (v : R) * (z : R) * skein v z (n + 1)

/-- The positive Hopf link. -/
theorem skein_two (v z : Rˣ) :
    skein v z 2 = (v : R) * (z : R) + ((v : R) - (v : R) ^ 3) * (↑z⁻¹ : R) := by
  show (v : R) ^ 2 * (((↑v⁻¹ : R) - (v : R)) * (↑z⁻¹ : R)) + (v : R) * (z : R) * 1 = _
  linear_combination ((v : R) * (↑z⁻¹ : R)) * v.mul_inv

/-- The right-handed trefoil. -/
theorem skein_three (v z : Rˣ) :
    skein v z 3 = 2 * (v : R) ^ 2 - (v : R) ^ 4 + (v : R) ^ 2 * (z : R) ^ 2 := by
  show (v : R) ^ 2 * 1 + (v : R) * (z : R) * skein v z 2 = _
  rw [skein_two v z]
  linear_combination ((v : R) * ((v : R) - (v : R) ^ 3)) * z.mul_inv

/-- **The engine's `k = 2` entry is the reference at the mirror `(v⁻¹, −z)`.** -/
theorem engine_k2_is_mirror (v z : Rˣ) :
    (↑v⁻¹ : R) ^ 3 * (↑z⁻¹ : R) - (↑v⁻¹ : R) * (↑z⁻¹ : R) - (↑v⁻¹ : R) * (z : R) =
      skein v⁻¹ (-z) 2 := by
  rw [skein_two v⁻¹ (-z)]
  have hnz : (↑((-z)⁻¹ : Rˣ) : R) = -(↑z⁻¹ : R) := by
    symm
    apply Units.eq_inv_of_mul_eq_one_left
    simp [z.mul_inv]
  rw [hnz]
  simp
  ring

/-- **The engine's `k = 3` entry is the reference at the mirror `(v⁻¹, −z)`.** -/
theorem engine_k3_is_mirror (v z : Rˣ) :
    -((↑v⁻¹ : R) ^ 4) + 2 * (↑v⁻¹ : R) ^ 2 + (↑v⁻¹ : R) ^ 2 * (z : R) ^ 2 =
      skein v⁻¹ (-z) 3 := by
  rw [skein_three v⁻¹ (-z)]
  simp
  ring

/-- Rational unit `1 / 2` in `ℚˣ` for the `z`-sign witness. -/
def halfUnitQ : ℚˣ := ⟨(2 : ℚ)⁻¹, 2, by norm_num, by norm_num⟩

/-- **The `z`-sign is not optional:** at `v = 1/2, z = 1` vs `z = -1`, `k = 2` differs. -/
theorem plain_inversion_ne_mirror :
    skein halfUnitQ (1 : ℚˣ) 2 ≠ skein halfUnitQ (-1 : ℚˣ) 2 := by
  rw [skein_two, skein_two]
  simp [halfUnitQ]
  norm_num

/-- At `k = 3`, by contrast, they agree (`z` occurs only as `z²`). -/
theorem plain_inversion_eq_mirror_at_three :
    skein halfUnitQ (1 : ℚˣ) 3 = skein halfUnitQ (-1 : ℚˣ) 3 := by
  rw [skein_three, skein_three]
  simp [halfUnitQ]

end QOU.Knot.HomflySkeinReference
