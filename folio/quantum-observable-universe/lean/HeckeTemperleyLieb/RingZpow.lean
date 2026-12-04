import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Group.Int.Defs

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

end QOU.QInteger
