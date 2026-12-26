import QOU.Core.FoldedProduct
import Mathlib.Data.Setoid.Basic

/-!
# QOU.Core.StrandRelation — the ends of a product, with the strands over some points in one class

* `OnStrand C B D x`: a point `x` of `A × [0, 1]` lies over a point of `C`, or is a point of the bottom identified by
  `B` with a point over `C`, or a point of the top identified by `D` with a point over `C`.
* `strandSetoid C B D`: the points of the bottom are identified by `B`, those of the top by `D`, and all points on the
  strands over `C` are put in one class.
* `onStrand_of_rel`: the points on the strands form a union of classes.
* `strandSetoid_congr`: identifications that differ only for points identified with a point over `C` give the same.
* `OffStrand C B D`: the quotient without the strands.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R] {A : Type*}

/-- The points on the strands over `C`. -/
def OnStrand (C : A → Prop) (B D : Setoid A) (x : Under fun _ : A => (1 : R)) : Prop :=
  C x.1.1 ∨ (x.1.2 = 0 ∧ ∃ k, C k ∧ B k x.1.1) ∨ (x.1.2 = 1 ∧ ∃ k, C k ∧ D k x.1.1)

/-- **The two ends identified, and the strands in one class.** -/
def strandSetoid [IsStrictOrderedRing R] (C : A → Prop) (B D : Setoid A) : Setoid (Under fun _ : A => (1 : R)) where
  r x y := x = y ∨ (B x.1.1 y.1.1 ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨ (D x.1.1 y.1.1 ∧ x.1.2 = 1 ∧ y.1.2 = 1) ∨
    (OnStrand C B D x ∧ OnStrand C B D y)
  iseqv := by
    have h01 : ∀ {s : R}, s = 0 → s ≠ 1 := fun h h' => zero_ne_one (h.symm.trans h')
    have b0 : ∀ {x y : Under fun _ : A => (1 : R)}, B x.1.1 y.1.1 → x.1.2 = 0 → y.1.2 = 0 → OnStrand C B D x →
        OnStrand C B D y := by
      rintro x y h hx hy (c | ⟨-, k, c, e⟩ | ⟨h1, -⟩)
      · exact .inr (.inl ⟨hy, _, c, h⟩)
      · exact .inr (.inl ⟨hy, k, c, B.trans' e h⟩)
      · exact absurd h1 (h01 hx)
    have b1 : ∀ {x y : Under fun _ : A => (1 : R)}, D x.1.1 y.1.1 → x.1.2 = 1 → y.1.2 = 1 → OnStrand C B D x →
        OnStrand C B D y := by
      rintro x y h hx hy (c | ⟨h1, -⟩ | ⟨-, k, c, e⟩)
      · exact .inr (.inr ⟨hy, _, c, h⟩)
      · exact absurd hx (h01 h1)
      · exact .inr (.inr ⟨hy, k, c, D.trans' e h⟩)
    refine ⟨fun x => .inl rfl, ?_, ?_⟩
    · rintro x y (h | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨a, b⟩)
      · exact .inl h.symm
      · exact .inr (.inl ⟨B.symm' h, b, a⟩)
      · exact .inr (.inr (.inl ⟨D.symm' h, b, a⟩))
      · exact .inr (.inr (.inr ⟨b, a⟩))
    · rintro x y z (rfl | h) (rfl | h')
      · exact .inl rfl
      · exact .inr h'
      · exact .inr h
      · right
        rcases h with ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨a, b⟩ <;> rcases h' with ⟨h', a', b'⟩ | ⟨h', a', b'⟩ | ⟨a', b'⟩
        · exact .inl ⟨B.trans' h h', a, b'⟩
        · exact absurd a' (h01 b)
        · exact .inr (.inr ⟨b0 (B.symm' h) b a a', b'⟩)
        · exact absurd b (h01 a')
        · exact .inr (.inl ⟨D.trans' h h', a, b'⟩)
        · exact .inr (.inr ⟨b1 (D.symm' h) b a a', b'⟩)
        · exact .inr (.inr ⟨a, b0 h' a' b' b⟩)
        · exact .inr (.inr ⟨a, b1 h' a' b' b⟩)
        · exact .inr (.inr ⟨a, b'⟩)

/-- The points on the strands form a union of classes. -/
theorem onStrand_of_rel [IsStrictOrderedRing R] {C : A → Prop} {B D : Setoid A} {x y : Under fun _ : A => (1 : R)}
    (h : strandSetoid C B D x y) (hx : OnStrand C B D x) : OnStrand C B D y := by
  rcases h with rfl | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨-, h⟩
  · exact hx
  · rcases hx with c | ⟨-, k, c, e⟩ | ⟨h1, -⟩
    · exact .inr (.inl ⟨b, _, c, h⟩)
    · exact .inr (.inl ⟨b, k, c, B.trans' e h⟩)
    · exact absurd (a.symm.trans h1) zero_ne_one
  · rcases hx with c | ⟨h1, -⟩ | ⟨-, k, c, e⟩
    · exact .inr (.inr ⟨b, _, c, h⟩)
    · exact absurd (h1.symm.trans a) zero_ne_one
    · exact .inr (.inr ⟨b, k, c, D.trans' e h⟩)
  · exact h

/-- `B'` identifies less than `B`, but only among the points that `B'` identifies with a point over `C`. -/
def AgreeOff (C : A → Prop) (B B' : Setoid A) : Prop := (∀ z z', B' z z' → B z z') ∧
  ∀ z z', B z z' → B' z z' ∨ ((∃ k, C k ∧ B' k z) ∧ ∃ k, C k ∧ B' k z')

/-- **Identifications that agree off the strands give the same quotient.** -/
theorem strandSetoid_congr [IsStrictOrderedRing R] {C : A → Prop} {B B' D D' : Setoid A} (hB : AgreeOff C B B')
    (hD : AgreeOff C D D') : (OnStrand (R := R) C B D = OnStrand C B' D') ∧
      strandSetoid (R := R) C B D = strandSetoid C B' D' := by
  have one : ∀ {B B' : Setoid A}, AgreeOff C B B' → ∀ z, (∃ k, C k ∧ B k z) ↔ ∃ k, C k ∧ B' k z := by
    rintro B B' h z
    constructor
    · rintro ⟨k, c, e⟩
      rcases h.2 _ _ e with e | ⟨-, e⟩
      · exact ⟨k, c, e⟩
      · exact e
    · rintro ⟨k, c, e⟩
      exact ⟨k, c, h.1 _ _ e⟩
  have on : OnStrand (R := R) C B D = OnStrand C B' D' := funext fun x => propext
    (or_congr Iff.rfl (or_congr (and_congr Iff.rfl (one hB _)) (and_congr Iff.rfl (one hD _))))
  refine ⟨on, Setoid.ext fun x y => ?_⟩
  constructor
  · rintro (h | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨a, b⟩)
    · exact .inl h
    · rcases hB.2 _ _ h with h | ⟨h, h'⟩
      · exact .inr (.inl ⟨h, a, b⟩)
      · exact .inr (.inr (.inr ⟨.inr (.inl ⟨a, h⟩), .inr (.inl ⟨b, h'⟩)⟩))
    · rcases hD.2 _ _ h with h | ⟨h, h'⟩
      · exact .inr (.inr (.inl ⟨h, a, b⟩))
      · exact .inr (.inr (.inr ⟨.inr (.inr ⟨a, h⟩), .inr (.inr ⟨b, h'⟩)⟩))
    · exact .inr (.inr (.inr ⟨on ▸ a, on ▸ b⟩))
  · rintro (h | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨a, b⟩)
    · exact .inl h
    · exact .inr (.inl ⟨hB.1 _ _ h, a, b⟩)
    · exact .inr (.inr (.inl ⟨hD.1 _ _ h, a, b⟩))
    · exact .inr (.inr (.inr ⟨on ▸ a, on ▸ b⟩))

/-- **The quotient without the strands.** -/
abbrev OffStrand (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (C : A → Prop) (B D : Setoid A) :
    Type _ :=
  {q : Quotient (strandSetoid (R := R) C B D) // ∃ x, ¬OnStrand C B D x ∧ Quotient.mk _ x = q}

end QOU.Core.SimplexGluing
