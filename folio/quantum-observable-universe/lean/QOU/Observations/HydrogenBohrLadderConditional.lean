import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Hydrogen line ladder: a conditional class and what it derives

`HydrogenBohrLadderClass` is the conditional carrier for the claim that the electron-braid
level ladder is the `1/n²` ladder on the Rydberg energy with the reduced-mass factor. It is a
conjecture: no instance is given, and the angular-momentum (fine-structure) structure of the
electron braid is not covered by it.

The class states the *hypothesis* (binding energy of level `n` is `-(Ry·rm)/n²`). The
theorems derive the line energies, the sign, and a ratio that no longer depends on `Ry` or
`rm`: Lyman-α / Balmer-α `= 27/5`. No measured value appears. Generic field `R`
(§7c); no ordering is needed.
-/

set_option autoImplicit false

namespace QOU.Observations.HydrogenBohrLadderConditional

/-- Conditional class: the level ladder of the electron braid is Bohr's `1/n²` ladder. -/
class HydrogenBohrLadderClass (R : Type*) [Field R] (Ry rm : R) (binding : ℕ → R) : Prop where
  ladder : ∀ n : ℕ, 0 < n → binding n = -(Ry * rm) / ((n : R) ^ 2)

variable {R : Type*} [Field R] {Ry rm : R} {binding : ℕ → R}

/-- Line energy between levels `n₁ < n₂`. -/
def line (binding : ℕ → R) (n₁ n₂ : ℕ) : R := binding n₂ - binding n₁

/-- Derived line energy: `Ry·rm·(1/n₁² − 1/n₂²)`. -/
theorem line_eq [HydrogenBohrLadderClass R Ry rm binding] {n₁ n₂ : ℕ}
    (h₁ : 0 < n₁) (h₂ : 0 < n₂) :
    line binding n₁ n₂ = Ry * rm * (1 / (n₁ : R) ^ 2 - 1 / (n₂ : R) ^ 2) := by
  unfold line
  rw [HydrogenBohrLadderClass.ladder (binding := binding) (Ry := Ry) (rm := rm) n₂ h₂,
    HydrogenBohrLadderClass.ladder (binding := binding) (Ry := Ry) (rm := rm) n₁ h₁]
  ring

/-- Lyman-α is `3/4` of `Ry·rm`. -/
theorem lyman_alpha [HydrogenBohrLadderClass R Ry rm binding] [CharZero R] :
    line binding 1 2 = Ry * rm * (3 / 4) := by
  rw [line_eq (Ry := Ry) (rm := rm) (by norm_num) (by norm_num)]
  push_cast; ring

/-- Balmer-α is `5/36` of `Ry·rm`. -/
theorem balmer_alpha [HydrogenBohrLadderClass R Ry rm binding] [CharZero R] :
    line binding 2 3 = Ry * rm * (5 / 36) := by
  rw [line_eq (Ry := Ry) (rm := rm) (by norm_num) (by norm_num)]
  push_cast; ring

/-- Falsifiable consequence independent of `Ry` and `rm`: the Lyman-α to Balmer-α energy
ratio is `27/5` whenever `Ry·rm ≠ 0`. -/
theorem lyman_over_balmer [HydrogenBohrLadderClass R Ry rm binding] [CharZero R]
    (h : Ry * rm ≠ 0) : line binding 1 2 / line binding 2 3 = 27 / 5 := by
  rw [lyman_alpha (Ry := Ry) (rm := rm), balmer_alpha (Ry := Ry) (rm := rm)]
  have h1 : Ry ≠ 0 := left_ne_zero_of_mul h
  have h2 : rm ≠ 0 := right_ne_zero_of_mul h
  field_simp
  ring

end QOU.Observations.HydrogenBohrLadderConditional
