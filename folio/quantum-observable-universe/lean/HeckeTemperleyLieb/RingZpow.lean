import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Algebra.Ring.Units

/-!
# Integer powers through the ring inverse

`ringZpow q k` is `q^k` for `k ≥ 0` and `(Ring.inverse q)^{−k}` for `k < 0`. It needs only a
monoid with zero, so it makes sense over any commutative ring: at a unit `q` it is the group
power, and in a group with zero (a field) it is `zpow` (`ringZpow_eq_zpow`, no hypothesis).

Shared by the canonical quantum integer `qIntBalZ` (`QIntegerCanonical`) and the Wenzl weight
`schurPrincipal` (`WenzlWeightVanishing`), both restated over a commutative ring with unit
hypotheses (owner card 2026-12-04, "Restate with unit hypotheses"; base-ring strangler §7c).
-/

namespace QOU.QInteger

/-- Integer powers of `q` through the ring inverse: `q^k` for `k ≥ 0` and `(q⁻¹)^{−k}` for
`k < 0`, with `q⁻¹ = Ring.inverse q`. -/
noncomputable def ringZpow {R : Type*} [MonoidWithZero R] (q : R) (k : ℤ) : R :=
  if 0 ≤ k then q ^ k.toNat else Ring.inverse q ^ (-k).toNat

@[simp] theorem ringZpow_zero {R : Type*} [MonoidWithZero R] (q : R) : ringZpow q 0 = 1 := by
  simp [ringZpow]

/-- In a group with zero (in particular over a field) `ringZpow` is `zpow`, with no hypothesis
on `q`. -/
theorem ringZpow_eq_zpow {G₀ : Type*} [GroupWithZero G₀] (q : G₀) (k : ℤ) :
    ringZpow q k = q ^ k := by
  unfold ringZpow
  split_ifs with h
  · rw [← zpow_natCast, Int.toNat_of_nonneg h]
  · rw [Ring.inverse_eq_inv', inv_pow, ← zpow_natCast, Int.toNat_of_nonneg (by omega), ← zpow_neg,
      neg_neg]

@[simp] theorem ringZpow_natCast {R : Type*} [MonoidWithZero R] (q : R) (n : ℕ) :
    ringZpow q (n : ℤ) = q ^ n := by
  simp [ringZpow]

/-! ## `Ring.inverse` over a commutative monoid with zero

`Ring.inverse` is multiplicative over any commutative monoid with zero (a product is a unit iff
each factor is), so it commutes with finite products and powers with no hypothesis. -/

theorem inverse_prod {R ι : Type*} [CommMonoidWithZero R] (s : Finset ι) (f : ι → R) :
    Ring.inverse (∏ i ∈ s, f i) = ∏ i ∈ s, Ring.inverse (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
      rw [Finset.prod_insert ha, Finset.prod_insert ha, Ring.mul_inverse_rev, ih, mul_comm]

theorem inverse_pow {R : Type*} [CommMonoidWithZero R] (a : R) (n : ℕ) :
    Ring.inverse (a ^ n) = Ring.inverse a ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, pow_succ, Ring.mul_inverse_rev, ih, mul_comm]

theorem inverse_neg {R : Type*} [Ring R] (a : R) : Ring.inverse (-a) = -Ring.inverse a := by
  by_cases h : IsUnit a
  · obtain ⟨u, rfl⟩ := h
    rw [← Units.val_neg, Ring.inverse_unit, Ring.inverse_unit, ← Units.val_neg, inv_neg]
  · rw [Ring.inverse_non_unit _ h, Ring.inverse_non_unit _ (fun h' => h (by simpa using h'.neg)),
      neg_zero]

end QOU.QInteger
