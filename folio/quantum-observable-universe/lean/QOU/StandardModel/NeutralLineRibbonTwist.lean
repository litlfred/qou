import Mathlib.Tactic
import QOU.StandardModel.HyperchargeScaleNotAnomalyFixed

/-!
# The neutral line of `V` as a trivial electromagnetic ribbon twist on one strand

Claims P3 and P4 of `docs/audits/2026-12-14-neutral-line-braid-pullback.md`.

On an irreducible block the ribbon twist acts by `q` raised to the Casimir. For the abelian charge
`Q` that exponent is `κ Q²`. We write it in integers as `κ (6Q)²`, with `6Q = 3t − 3w` on the `V` line
of `T₃ = t/2` at winding `w` (`HyperchargeScaleNotAnomalyFixed.sixQV`). Here `q` is any element of
a group, so the statement is ring-free.

## Results

* `emTwist_trivial_iff` (P3): if `q` has infinite order (`q ^ n = 1 → n = 0`) and `κ ≠ 0`, the
  twist on a `V` line is trivial iff the line is neutral.
* `neutral_iff_trivial_twist` (P3): some `V` strand has trivial twist iff `w = ±1`.
* `root_of_unity_twist_at_five` (P4): if `q ^ 144 = 1`, the twist on the `t = 1` line at winding 5
  (`6Q = −12`) is trivial although the line is charged. A root-of-unity twist cannot separate the
  windings.

The twist sees `Q²`, so it is blind to the sign of `Q`. The neutral line becomes the braid-level
statement "one `V` strand carries trivial electromagnetic twist", but that statement is a
restatement of the premise, not a derivation of it. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NeutralLineRibbonTwist

open QOU.StandardModel.HyperchargeScaleNotAnomalyFixed

variable {G : Type*} [Group G]

/-- **P3.** At infinite order and `κ ≠ 0`, the twist `q^{κ (6Q)²}` is trivial iff `6Q = 0`. -/
theorem emTwist_trivial_iff (q : G) (hq : ∀ n : ℤ, q ^ n = 1 → n = 0) {κ : ℤ} (hκ : κ ≠ 0)
    (t w : ℤ) : q ^ (κ * sixQV t w ^ 2) = 1 ↔ sixQV t w = 0 := by
  constructor
  · intro h
    have h0 := hq _ h
    rcases mul_eq_zero.mp h0 with h1 | h1
    · exact absurd h1 hκ
    · exact pow_eq_zero_iff (two_ne_zero) |>.mp h1
  · intro h
    rw [h]; simp

/-- **P3.** Some `V` strand has trivial electromagnetic twist iff the winding is `±1`. -/
theorem neutral_iff_trivial_twist (q : G) (hq : ∀ n : ℤ, q ^ n = 1 → n = 0) {κ : ℤ}
    (hκ : κ ≠ 0) (w : ℤ) :
    (q ^ (κ * sixQV 1 w ^ 2) = 1 ∨ q ^ (κ * sixQV (-1) w ^ 2) = 1) ↔ (w = 1 ∨ w = -1) := by
  rw [emTwist_trivial_iff q hq hκ, emTwist_trivial_iff q hq hκ, neutral_iff]

/-- **P4.** At a 144th root of unity the twist on the charged `t = 1` line at winding 5 is
trivial. -/
theorem root_of_unity_twist_at_five (q : G) (h : q ^ (144 : ℤ) = 1) :
    q ^ (sixQV 1 5 ^ 2) = 1 ∧ sixQV 1 5 ≠ 0 := by
  have h5 : sixQV 1 5 = -12 := by unfold sixQV; norm_num
  rw [h5]
  exact ⟨by norm_num; exact_mod_cast h, by norm_num⟩

end QOU.StandardModel.NeutralLineRibbonTwist
