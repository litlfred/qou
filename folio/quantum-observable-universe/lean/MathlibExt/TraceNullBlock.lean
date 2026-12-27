import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.NoncommRing

/-!
# Readouts that differ only on a trace-null block are indistinguishable (N69)

Setting: a ring `A`, an additive readout `τ : A →+ R`, and a central idempotent `p` whose block is
null for `τ`: `τ (p * y) = 0` for every `y`. (For the Jones / `sl₂` Markov trace on `H₃(q)`, the
antisymmetric block `(1,1,1)` is such a block: its idempotent has trace `0`, since `Λ³` of a
two-dimensional fundamental vanishes.)

* `readout_eq_of_eq_off_block`: two maps `P, P'` that agree off the block, `(1 - p) * P x =
  (1 - p) * P' x`, give the same readout against every probe: `τ (P x * y) = τ (P' x * y)`.

So the ambiguity of the centre readout `E_Z` on the `(1,1,1)` block is not observable through the
cited trace: every trace-observable built from `E_Z` is fixed.
-/

namespace TraceNullBlock

variable {A R : Type*} [Ring A] [AddCommGroup R]

theorem readout_eq_of_eq_off_block (τ : A →+ R) (p : A)
    (hnull : ∀ y, τ (p * y) = 0) (P P' : A → A) (x : A)
    (hoff : (1 - p) * P x = (1 - p) * P' x) (y : A) :
    τ (P x * y) = τ (P' x * y) := by
  have split : ∀ z : A, z = (1 - p) * z + p * z := fun z => by noncomm_ring
  have e1 : τ (P x * y) = τ ((1 - p) * P x * y) := by
    conv_lhs => rw [split (P x * y)]
    rw [map_add, hnull, add_zero, mul_assoc]
  have e2 : τ (P' x * y) = τ ((1 - p) * P' x * y) := by
    conv_lhs => rw [split (P' x * y)]
    rw [map_add, hnull, add_zero, mul_assoc]
  rw [e1, e2, hoff]

end TraceNullBlock
