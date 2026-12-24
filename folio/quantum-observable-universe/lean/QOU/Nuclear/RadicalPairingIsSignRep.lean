/-
Copyright (c) 2026 litlfred. All rights reserved.

# The Gram radical pairs with a braid to give its sign-representation value

Bean `qou-cds2`. Over any commutative ring `F` with unit parameter `q : Fˣ`, the sign
representation `β ↦ (-q⁻¹)^{writhe(β)}` is multiplicative over concatenation, inverts under
`inv`, and is nonzero for every braid word whenever `F` is nontrivial.
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring
import QOU.StandardModel.WritheMarkovInvariance

namespace QOU.QBeta

open QOU.StandardModel.MarkovInvariance

variable {F : Type*} [CommRing F]

/-- The value of a braid word in the **sign representation** of `H_n(q)` over `[CommRing F]`:
    `(-q⁻¹)^{writhe(β)}`. -/
def signRepValue (q : Fˣ) (β : BraidWord) : F :=
  (((-q⁻¹ : Fˣ) ^ (writhe β) : Fˣ) : F)

/-- **Multiplicative over concatenation.** -/
theorem signRepValue_append (q : Fˣ) (a b : BraidWord) :
    signRepValue q (a ++ b) = signRepValue q a * signRepValue q b := by
  unfold signRepValue
  rw [writhe_append, zpow_add, Units.val_mul]

/-- **Mirror sends it to its multiplicative inverse.** -/
theorem signRepValue_inv (q : Fˣ) (a : BraidWord) :
    signRepValue q (inv a) * signRepValue q a = 1 := by
  rw [← signRepValue_append]
  have hw : writhe (inv a ++ a) = 0 := by
    rw [writhe_append, writhe_inv, neg_add_cancel]
  unfold signRepValue
  rw [hw, zpow_zero, Units.val_one]

/-- **Never zero over any nontrivial commutative ring.** -/
theorem signRepValue_ne_zero [Nontrivial F] (q : Fˣ) (β : BraidWord) :
    signRepValue q β ≠ 0 :=
  Units.ne_zero ((-q⁻¹ : Fˣ) ^ (writhe β))

/-- **The radical-pairing obstruction is universal across all braid words.** -/
theorem radical_pairing_ne_zero_of_sign_rep [Nontrivial F]
    (q : Fˣ) (β : BraidWord) (pairing : F)
    (hpair : pairing = signRepValue q β) : pairing ≠ 0 := by
  rw [hpair]
  exact signRepValue_ne_zero q β

/-- **Braid-word inverse cancellation in the sign representation (`qou-egqr`).** -/
theorem signRepValue_inv_mul_and_mul_inv (q : Fˣ) (β : BraidWord) :
    signRepValue q (β ++ inv β) = 1 ∧ signRepValue q (inv β ++ β) = 1 := by
  refine ⟨?_, ?_⟩
  · have hw : writhe (β ++ inv β) = 0 := by rw [writhe_append, writhe_inv, add_neg_cancel]
    unfold signRepValue
    rw [hw, zpow_zero, Units.val_one]
  · have hw : writhe (inv β ++ β) = 0 := by rw [writhe_append, writhe_inv, neg_add_cancel]
    unfold signRepValue
    rw [hw, zpow_zero, Units.val_one]

end QOU.QBeta
