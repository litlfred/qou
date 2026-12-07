import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Group.Even
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Tactic.Ring

/-!
# QOU.Core.QThetaPairing — the sign-pairing of q-theta summands at `w = −P^{2k}`

Algebraic part of `QOU.Transcendental.Nuclear.C1ConnectionPoles` (per-theorem
transcendental strangler, milestone qou-tnz0). The summand of the q-theta series
`θ_P(w) = ∑ₙ P^{-n(n+1)} wⁿ` at `w = −P^{2k}` changes sign under the involution
`n ↦ 2k − 1 − n`: the power of `P` is invariant and `(−1)ⁿ` flips because `n` and
`2k − 1 − n` have opposite parity.

Nothing here uses a limit or an order. The statement lives in any commutative group
with a distributive negation, so it holds in the units `Rˣ` of every commutative
ring; the real file reads it through `Units.mk0`.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.Core.QThetaPairing

/-- `(−a)^m = −aᵐ` for odd `m`, in a group with distributive negation (Mathlib's
`Odd.neg_zpow` asks for a division ring). -/
theorem odd_neg_zpow {G : Type*} [Group G] [HasDistribNeg G] {m : ℤ} (h : Odd m) (a : G) :
    (-a) ^ m = -a ^ m := by
  obtain ⟨t, rfl⟩ := h
  rw [zpow_add_one, zpow_add_one, (even_two_mul t).neg_zpow, mul_neg]

/-- One q-theta summand `P^{-n(n+1)} wⁿ` in a commutative group with negation. -/
def thetaTerm {G : Type*} [CommGroup G] [HasDistribNeg G] (P w : G) (n : ℤ) : G :=
  P ^ (-(n * (n + 1))) * w ^ n

/-- **Sign pairing.** At `w = −P^{2k}` the summand at `2k − 1 − n` is minus the
summand at `n`. -/
theorem thetaTerm_pairing {G : Type*} [CommGroup G] [HasDistribNeg G] (P : G) (k n : ℤ) :
    thetaTerm P (-(P ^ (2 * k))) (2 * k - 1 - n) = -thetaTerm P (-(P ^ (2 * k))) n := by
  unfold thetaTerm
  have hexp : -((2 * k - 1 - n) * (2 * k - 1 - n + 1)) + 2 * k * (2 * k - 1 - n)
      = -(n * (n + 1)) + 2 * k * n := by ring
  rcases Int.even_or_odd n with he | ho
  · have hodd : Odd (2 * k - 1 - n) := by
      obtain ⟨t, ht⟩ := he; exact ⟨k - t - 1, by omega⟩
    rw [odd_neg_zpow hodd, he.neg_zpow, mul_neg, ← zpow_mul, ← zpow_mul, ← zpow_add,
      ← zpow_add, hexp]
  · have heven : Even (2 * k - 1 - n) := by
      obtain ⟨t, ht⟩ := ho; exact ⟨k - t - 1, by omega⟩
    rw [heven.neg_zpow, odd_neg_zpow ho, mul_neg, neg_neg, ← zpow_mul, ← zpow_mul, ← zpow_add,
      ← zpow_add, hexp]

end QOU.Core.QThetaPairing
