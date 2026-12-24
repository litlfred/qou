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

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem zpow_inj_of_one_lt {q : Kˣ} (hq : 1 < (q : K)) {x y : ℤ} (h : q ^ x = q ^ y) :
    x = y := by
  have hpow : ∀ n : ℕ, q ^ ((n : ℤ) + 1) ≠ 1 := fun n hn => by
    have h1 : ((q ^ ((n : ℤ) + 1) : Kˣ) : K) = (q : K) ^ (n + 1) := by
      rw [show ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
        Units.val_pow_eq_pow_val]
    have h2 : (1 : K) < (q : K) ^ (n + 1) := one_lt_pow₀ hq (Nat.succ_ne_zero n)
    rw [← h1, hn, Units.val_one] at h2
    exact lt_irrefl _ h2
  have hd : q ^ (x - y) = 1 := by rw [zpow_sub, h, mul_inv_cancel]
  rcases Int.eq_nat_or_neg (x - y) with ⟨n, hn | hn⟩
  · rcases n with _ | n
    · omega
    · exact absurd (by rw [← hd, hn]; push_cast; rfl) (hpow n)
  · rcases n with _ | n
    · omega
    · refine absurd ?_ (hpow n)
      rw [hn] at hd
      have := congrArg (·⁻¹) hd
      simp only [zpow_neg, inv_inv, inv_one] at this
      rw [← this]; push_cast; rfl

/-- **S1 (`zpow`, ordered commutative ring).** Stabilisation at `z_D` forces `a = −1`, `b = −2`
and the levels `q^{−(2m+1)}` for an invertible `q > 1` with `q² + 1` a unit, over any strict
ordered commutative ring (`0` `Real.rpow`). Here `z_D = q³ · (q² + 1)⁻¹`. -/
theorem levels_forced_by_stabilisation_zpow {q : Kˣ} (hq : 1 < (q : K)) {a b : ℤ}
    (hu : IsUnit ((q : K) ^ 2 + 1))
    (hpos : (1 + (q : K) ^ 2) * ((q ^ (a + b) : Kˣ) : K) *
      ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)) = 1)
    (hneg : (1 + (q : K) ^ 2) * ((q ^ (a - b) : Kˣ) : K) *
      ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) - ((q : K) - ↑q⁻¹)) = 1) :
    a = -1 ∧ b = -2 ∧ ∀ m : ℕ, q ^ (a + b * (m : ℤ)) = q ^ (-(2 * (m : ℤ) + 1)) := by
  have e := Ring.mul_inverse_cancel _ hu
  have hqi : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have e1 : q ^ (a + b + 3) = 1 := by
    rw [zpow_add, show ((3 : ℤ)) = ((3 : ℕ) : ℤ) by rfl, zpow_natCast]
    ext
    rw [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_one]
    linear_combination hpos - ((q ^ (a + b) : Kˣ) : K) * (q : K) ^ 3 * e
  have e2 : q ^ (a - b + (-1)) = 1 := by
    rw [zpow_add, zpow_neg_one]
    ext
    rw [Units.val_mul, Units.val_one]
    generalize ((q ^ (a - b) : Kˣ) : K) = Q at hneg ⊢
    linear_combination hneg - Q * (q : K) ^ 3 * e - Q * (q : K) * hqi
  have g1 := zpow_inj_of_one_lt hq (e1.trans (zpow_zero q).symm)
  have g2 := zpow_inj_of_one_lt hq (e2.trans (zpow_zero q).symm)
  have ha : a = -1 := by omega
  have hb : b = -2 := by omega
  refine ⟨ha, hb, fun m => ?_⟩
  rw [ha, hb]
  congr 1
  omega

end OrderedField

end QOU.MTower.SlotOrigin
