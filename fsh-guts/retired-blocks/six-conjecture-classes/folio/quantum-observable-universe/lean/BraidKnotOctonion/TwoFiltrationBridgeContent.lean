import BraidKnotOctonion.TwoFiltrationBridge
import Mathlib.Algebra.Group.Idempotent

/-!
# What the class `TwoFiltrationBridge` says

Content block:
[`conj:two-filtration-bridge`](../../../quantum-observable-universe/mass-theory/two-filtration-bridge.md).

The conjecture attaches to every partition `λ` a depth: `2` if `λ` is self-conjugate and `3`
otherwise. It says that the central idempotent `e_λ` has a lift among the group-like elements of
that depth.

* `nonempty_twoFiltrationBridge`: the Lean class has an instance, the function that the block
  defines by cases. So the class does not mention the lift, and it carries no content.
* `twoFiltrationBridge_dII`: when the chiral pairs are the partitions that are not self-conjugate,
  as in the block, the class determines the depth. So it is a definition.
* `eq_one_of_isIdempotentElem_of_isUnit`: the idempotent itself is not group-like. Group-like
  elements of a Hopf algebra are invertible, and an invertible idempotent is `1`. So the lift
  cannot be `e_λ`, and the conjecture has to say which map it is lifted along.
-/

namespace QOU.BraidKnot

open YoungDiagram

/-- Self-conjugacy of a partition is decidable. -/
instance instDecidableTransposeEq (μ : YoungDiagram) : Decidable (μ.transpose = μ) :=
  decidable_of_iff (μ.transpose.cells = μ.cells) YoungDiagram.ext_iff.symm

/-- The depth that the block defines by cases gives an instance of the class. -/
theorem nonempty_twoFiltrationBridge : Nonempty TwoFiltrationBridge :=
  ⟨{ dII := fun μ => if μ.transpose = μ then 2 else 3
     isChiralPair := fun μ => μ.transpose ≠ μ
     bridge := fun _ => ⟨fun h => if_pos h, fun h => if_neg h, fun h h' => absurd h h'⟩ }⟩

/-- If the chiral pairs are the partitions that are not self-conjugate, the class determines the
depth. -/
theorem twoFiltrationBridge_dII (c : TwoFiltrationBridge)
    (hc : ∀ μ, c.isChiralPair μ ↔ μ.transpose ≠ μ) (μ : YoungDiagram) :
    c.dII μ = if μ.transpose = μ then 2 else 3 := by
  split_ifs with h
  · exact (c.bridge μ).1 h
  · exact (c.bridge μ).2.1 ((hc μ).mpr h)

/-- An invertible idempotent is `1`. -/
theorem eq_one_of_isIdempotentElem_of_isUnit {M : Type*} [Monoid M] {e : M}
    (he : IsIdempotentElem e) (hu : IsUnit e) : e = 1 :=
  hu.mul_left_cancel (he.trans (mul_one e).symm)

end QOU.BraidKnot
