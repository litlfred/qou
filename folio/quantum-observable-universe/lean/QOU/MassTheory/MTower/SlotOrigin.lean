import Mathlib.Algebra.Order.Field.Power
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gap 1: where the slot functional comes from — ordered-field `zpow` core (`0` `Real.log`)

Algebraic / ordered-field half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SlotOrigin.lean`:
* `zpow_inj_of_one_lt`: over any strict ordered field (`1 < q`), `q ^ x = q ^ y ⟹ x = y` for `x, y : ℤ`.
* `levels_forced_by_stabilisation_zpow` (S1): Markov stabilisation at `z_D` forces integer framing
  exponents `a = −1`, `b = −2` and level weights `q^{a + b m} = q^{−(2m+1)}` with zero `Real.rpow`.

The `Real.rpow` + `Continuous`/`Real.log` versions (`levels_forced_by_stabilisation`, `log_of_mul_add`)
live behind the boundary in `QOU/Transcendental/MassTheory/MTower/SlotOriginReal.lean`.
No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.SlotOrigin

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem zpow_inj_of_one_lt {q : K} (hq : 1 < q) {x y : ℤ} (h : q ^ x = q ^ y) : x = y :=
  (zpow_right_strictMono₀ hq).injective h

/-- **S1 (`zpow`, `[Field K]`).** Stabilisation at `z_D` forces `a = −1`, `b = −2` and the levels
`q^{−(2m+1)}` over any strict ordered field (`0` `Real.rpow`). -/
theorem levels_forced_by_stabilisation_zpow {q : K} (hq : 1 < q) {a b : ℤ}
    (hpos : (1 + q ^ 2) * q ^ (a + b) * (q ^ 3 / (q ^ 2 + 1)) = 1)
    (hneg : (1 + q ^ 2) * q ^ (a - b) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = 1) :
    a = -1 ∧ b = -2 ∧ ∀ m : ℕ, q ^ (a + b * (m : ℤ)) = q ^ (-(2 * (m : ℤ) + 1)) := by
  have hq0 : 0 < q := by linarith
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hd1 : (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1)) = q ^ 3 := by field_simp; ring
  have hd2 : (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q⁻¹ := by field_simp; ring
  have e1 : q ^ (a + b) * q ^ (3 : ℤ) = 1 := by
    rw [show q ^ (3 : ℤ) = q ^ (3 : ℕ) from zpow_natCast q 3, ← hd1]
    linear_combination hpos
  have e2 : q ^ (a - b) * q ^ (-1 : ℤ) = 1 := by
    rw [zpow_neg_one, ← hd2]
    linear_combination hneg
  have f1 : q ^ (a + b + 3) = q ^ (0 : ℤ) := by
    rw [zpow_add₀ hq0.ne', e1, zpow_zero]
  have f2 : q ^ (a - b + (-1)) = q ^ (0 : ℤ) := by
    rw [zpow_add₀ hq0.ne', e2, zpow_zero]
  have g1 := zpow_inj_of_one_lt hq f1
  have g2 := zpow_inj_of_one_lt hq f2
  have ha : a = -1 := by omega
  have hb : b = -2 := by omega
  refine ⟨ha, hb, fun m => ?_⟩
  rw [ha, hb]
  congr 1
  omega

end OrderedField

end QOU.MTower.SlotOrigin
