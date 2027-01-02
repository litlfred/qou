import Mathlib.CategoryTheory.Iso
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Nuclear.AetherSecondLabel

/-!
# Which braid words the categorical action sees, and when its degree counts crossings

The categorical action is the trace of an endomorphism of the aether.

* `retract`: if the strands `X` are a retract of the aether, each endomorphism `w` of `X` gives an
  endomorphism of the aether with the same trace, and the trace does not depend on the retraction.
* `central_of_seen`, `seen_of_central`: moving the first label alone by `w` is well defined on the aether exactly when `w`
  commutes with every map of strands on `X`.
* `span`: the degree of a Laurent polynomial times its mirror image is its span.
* `state_le`, `span_le`: the bound on the span of a state sum of cups and caps.
* `least_of_lex`, `orders_differ`: the degree with active pairs against "crossings first".

Audit: `docs/audits/2027-01-02-q-ilp-from-the-action.md`.
-/

open CategoryTheory

namespace QOU.Nuclear.ActionSeesWords

universe v u w

section Category

variable {C : Type u} [Category.{v} C]

/-- A trace: one value for each endomorphism, with the two orders of a product equal. -/
def Cyclic {R : Type w} (tr : ∀ X : C, (X ⟶ X) → R) : Prop :=
  ∀ (X Y : C) (f : X ⟶ Y) (g : Y ⟶ X), tr X (f ≫ g) = tr Y (g ≫ f)

/-- The word `w` on the strands `X`, put into the aether `A` by a retraction, keeps its trace. -/
theorem retract {R : Type w} {tr : ∀ X : C, (X ⟶ X) → R} (h : Cyclic tr) {X A : C}
    (i : X ⟶ A) (p : A ⟶ X) (hip : i ≫ p = 𝟙 X) (f : X ⟶ X) :
    tr A (p ≫ f ≫ i) = tr X f := by
  rw [h A X p (f ≫ i), Category.assoc, hip, Category.comp_id]

variable {I J X : C} {A : Type w} {S : (X ⟶ X) → Prop} {π : (X ⟶ J) → (I ⟶ X) → A}

/-- If moving the first label by `f` gives a map of the aether, `f` commutes with every map of strands `g`
on `X`, that is, every `g` in `S`. States and functionals are assumed to separate maps. -/
theorem central_of_seen (h : AetherSecondLabel.Moves S π) (ε : A → (I ⟶ J))
    (hε : ∀ φ x, ε (π φ x) = x ≫ φ)
    (sep : ∀ f g : X ⟶ X, (∀ (x : I ⟶ X) (φ : X ⟶ J), x ≫ f ≫ φ = x ≫ g ≫ φ) → f = g)
    (f : X ⟶ X) (T : A → A) (hT : ∀ φ x, T (π φ x) = π (f ≫ φ) x) (g : X ⟶ X)
    (hg : S g) : f ≫ g = g ≫ f := by
  refine sep _ _ fun x φ => ?_
  have h1 : π (f ≫ g ≫ φ) x = π (g ≫ f ≫ φ) x := by
    rw [← hT, h φ g x hg, hT, ← h (f ≫ φ) g x hg]
  have h2 := congrArg ε h1
  rw [hε, hε] at h2
  simpa using h2

/-- The converse: a map that commutes with every map of strands acts on the first label alone.
`univ` is the universal property of the aether: a function of two labels that respects the relation
is a function on the aether. -/
theorem seen_of_central (h : AetherSecondLabel.Moves S π)
    (univ : ∀ b : (X ⟶ J) → (I ⟶ X) → A, AetherSecondLabel.Moves S b →
      ∃ T : A → A, ∀ φ x, T (π φ x) = b φ x)
    (f : X ⟶ X) (hf : ∀ g : X ⟶ X, S g → f ≫ g = g ≫ f) :
    ∃ T : A → A, ∀ φ x, T (π φ x) = π (f ≫ φ) x := by
  refine univ _ fun φ g x hg => ?_
  rw [← Category.assoc, hf g hg, Category.assoc, h (f ≫ φ) g x hg]

end Category

section Degree

open Polynomial

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Write a Laurent polynomial as `q ^ (-N) * P`. Its mirror image has the degree
`N - natTrailingDegree P`, and the degree of the product of the two is the span of `P`. -/
theorem span (P : R[X]) (hP : P ≠ 0) (N : ℤ) :
    ((P * P.reverse).natDegree : ℤ) - N + (N - P.natDegree)
      = P.natDegree - P.natTrailingDegree := by
  have hr : P.reverse ≠ 0 := by simpa using hP
  have h := P.natTrailingDegree_le_natDegree
  rw [natDegree_mul hP hr, reverse_natDegree]
  push_cast [Nat.cast_sub h]
  ring

end Degree

section States

variable {K : Type*} [DecidableEq K]

/-- A state cuts the crossings in `s` and passes the others. If one more cut changes the number of
loops by at most one, the power `c - 2 |s| + 2 L s` is greatest when nothing is cut. -/
theorem state_le (L : Finset K → ℤ) (hL : ∀ s k, k ∉ s → L (insert k s) ≤ L s + 1) (c : ℤ)
    (s : Finset K) : c - 2 * s.card + 2 * L s ≤ c + 2 * L ∅ := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert k s hk ih =>
    have := hL s k hk
    rw [Finset.card_insert_of_notMem hk]
    push_cast
    linarith

/-- Twice the top power is at most `c + 2 a`, twice the bottom power at least `-c - 2 b`, and the
loops of the two extreme states satisfy `a + b ≤ c + 2 k` for a diagram in `k` pieces. Then the
span is at most `2 c + 2 k`. -/
theorem span_le {c k a b top bot : ℤ} (ht : 2 * top ≤ c + 2 * a) (hb : -c - 2 * b ≤ 2 * bot)
    (hab : a + b ≤ c + 2 * k) : top - bot ≤ 2 * c + 2 * k := by
  linarith

end States

section Order

/-- For the cost `2 n + 8 a` of `n` crossings and `a` active pairs, a state with the fewest crossings
and no active pair has the least cost. -/
theorem least_of_lex {n n' a' : ℕ} (h : n ≤ n') : 2 * n + 8 * 0 ≤ 2 * n' + 8 * a' := by omega

/-- With one active pair and up to three more crossings on the other side the two orders differ. -/
theorem orders_differ {n m : ℕ} (h : n < m) (h' : m < n + 4) :
    n < m ∧ 2 * m + 8 * 0 < 2 * n + 8 * 1 := by omega

end Order

end QOU.Nuclear.ActionSeesWords
