import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Abel

/-!
# Bar-parity split: the identity-readout case, and why the bare existence claim is empty

The reading `rem:bar-parity-split-reading` asks for one element `F` whose bar-even part gives the
binding trace and whose bar-odd part gives the `Q_β` residue. Two exact facts
bound what that can mean.

* `parity_split_identity_readout_iff` (`prop:bar-parity-split`) — with both readouts the identity, such
  an `F` exists if and only if the first target is fixed by the involution and
  the second is negated by it. Parts are un-normalised (`x + σx`, `x − σx`), so
  the targets appear doubled and no division by two is used; the group is
  assumed to have no element of order two.
* `parity_split_arbitrary_readout` — with unconstrained readouts an `F` exists
  for every pair of targets and every `F`. So the existence claim has content
  only once the readout maps are fixed.

Neither statement says anything about the binding trace or the `Q_β` residue.
-/

namespace QOU.Foundations.BarParitySplit

variable {V : Type*} [AddCommGroup V]

/-- Identity readouts: a common `F` exists exactly when `a` is even and `b` is odd. -/
theorem parity_split_identity_readout_iff (σ : V →+ V) (hσ : ∀ y, σ (σ y) = y)
    (h2 : ∀ x : V, x + x = 0 → x = 0) (a b : V) :
    (∃ F : V, F + σ F = a + a ∧ F - σ F = b + b) ↔ (σ a = a ∧ σ b = -b) := by
  constructor
  · rintro ⟨F, he, ho⟩
    have ha : σ (a + a) = a + a := by
      rw [← he, map_add, hσ]; abel
    have hb : σ (b + b) = -(b + b) := by
      rw [← ho, map_sub, hσ]; abel
    rw [map_add] at ha hb
    refine ⟨?_, ?_⟩
    · have : (σ a - a) + (σ a - a) = 0 := by
        have h : (σ a - a) + (σ a - a) = (σ a + σ a) - (a + a) := by abel
        rw [h, ha]; abel
      exact sub_eq_zero.mp (h2 _ this)
    · have : (σ b + b) + (σ b + b) = 0 := by
        have h : (σ b + b) + (σ b + b) = (σ b + σ b) + (b + b) := by abel
        rw [h, hb]; abel
      exact eq_neg_of_add_eq_zero_left (h2 _ this)
  · rintro ⟨ha, hb⟩
    refine ⟨a + b, ?_, ?_⟩
    · rw [map_add, ha, hb]; abel
    · rw [map_add, ha, hb]; abel

/-- Unconstrained readouts: every `F` serves, for every pair of targets. -/
theorem parity_split_arbitrary_readout (σ : V → V) (F a b : V) :
    ∃ re ro : V → V, re (F + σ F) = a ∧ ro (F - σ F) = b :=
  ⟨fun _ => a, fun _ => b, rfl, rfl⟩

end QOU.Foundations.BarParitySplit
