import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Setoid.Basic

/-!
# QOU.Core.Fan — a surface cut into strips along a family of curves

A surface `A` is covered by strips `E i u X`, `0 ≤ u, X ≤ 1`. For fixed `u` the strips are pieces of one curve. Each
strip `i` has a partner `b i`, glued to it along `X = 0`; together they are the part of the curve that is folded at
its middle point. Some points of `A`, those in `C`, are corners.

* `IsFan`: the axioms. A point of `A` that is no corner determines `u` and `X`.
* `IsFan.fold`: every strip is identified with its partner, and all ends `X = 1` of one curve with each other.
* `IsFan.collapse`: every curve is identified to one point.
* `IsFan.transport`: a bijection that keeps the corners moves the strips.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R] {A I : Type*}

/-- Two strips agree over `u`. -/
def SameStrip (E : I → R → R → A) (i i' : I) (u : R) : Prop := ∀ X, 0 ≤ X → X ≤ 1 → E i u X = E i' u X

/-- **A surface cut into strips.** In `dead i u` the strip `i` over `u` is one corner. -/
structure IsFan (C : A → Prop) (E : I → R → R → A) (b : I → I) (dead : I → R → Prop) : Prop where
  bb : ∀ i, b (b i) = i
  surj : ∀ z, ∃ i u X, 0 ≤ u ∧ u ≤ 1 ∧ 0 ≤ X ∧ X ≤ 1 ∧ E i u X = z
  zero : ∀ i u, 0 ≤ u → u ≤ 1 → E i u 0 = E (b i) u 0
  corner : ∀ i u X, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → (C (E i u X) ↔ dead i u ∨ ((u = 0 ∨ u = 1) ∧ X = 1))
  dead_end : ∀ i u, dead i u → u = 0 ∨ u = 1
  same : ∀ i i' u, 0 ≤ u → u ≤ 1 → SameStrip E i i' u → SameStrip E (b i) (b i') u
  eq : ∀ {i u X i' u' X'}, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → 0 ≤ u' → u' ≤ 1 → 0 ≤ X' → X' ≤ 1 →
    E i u X = E i' u' X' → ¬C (E i u X) →
      u = u' ∧ X = X' ∧ (X = 1 ∨ SameStrip E i i' u ∨ (X = 0 ∧ SameStrip E i (b i') u))

/-- **A bijection that keeps the corners moves the strips.** -/
theorem IsFan.transport {C : A → Prop} {E : I → R → R → A} {b : I → I} {dead : I → R → Prop} (h : IsFan C E b dead)
    {A' : Type*} {C' : A' → Prop} (T : A ≃ A') (hT : ∀ z, C' (T z) ↔ C z) :
    IsFan C' (fun i u X => T (E i u X)) b dead where
  bb := h.bb
  surj z := by
    obtain ⟨i, u, X, a, b, c, d, e⟩ := h.surj (T.symm z)
    exact ⟨i, u, X, a, b, c, d, by rw [e, T.apply_symm_apply]⟩
  zero i u a b := congrArg T (h.zero i u a b)
  corner i u X a b c d := (hT _).trans (h.corner i u X a b c d)
  dead_end := h.dead_end
  same i i' u a b s X c d := congrArg T (h.same i i' u a b (fun X c d => T.injective (s X c d)) X c d)
  eq a b c d a' b' c' d' e nc := by
    obtain ⟨h1, h2, h3⟩ := h.eq a b c d a' b' c' d' (T.injective e) fun hc => nc ((hT _).2 hc)
    exact ⟨h1, h2, h3.imp id (Or.imp (fun s X c d => congrArg T (s X c d)) (And.imp id
      fun s X c d => congrArg T (s X c d)))⟩

namespace IsFan

variable {C : A → Prop} {E : I → R → R → A} {b : I → I} {dead : I → R → Prop}

/-- The strips `i` and `i'` over `u` are folded together. -/
def Pair (E : I → R → R → A) (b : I → I) (i i' : I) (u : R) : Prop := SameStrip E i i' u ∨ SameStrip E (b i) i' u

theorem pair_symm (h : IsFan C E b dead) {i i' : I} {u : R} (h0 : 0 ≤ u) (h1 : u ≤ 1) (p : Pair E b i i' u) :
    Pair E b i' i u := by
  rcases p with p | p
  · exact .inl fun X a b => (p X a b).symm
  · have := h.same _ _ u h0 h1 p
    rw [h.bb] at this
    exact .inr fun X a b => (this X a b).symm

theorem pair_trans (h : IsFan C E b dead) {i i' j : I} {u : R} (h0 : 0 ≤ u) (h1 : u ≤ 1) (p : Pair E b i i' u)
    (p' : Pair E b i' j u) : Pair E b i j u := by
  rcases p with p | p <;> rcases p' with p' | p'
  · exact .inl fun X a b => (p X a b).trans (p' X a b)
  · exact .inr fun X a b => (h.same _ _ u h0 h1 p X a b).trans (p' X a b)
  · exact .inr fun X a b => (p X a b).trans (p' X a b)
  · have := h.same _ _ u h0 h1 p
    rw [h.bb] at this
    exact .inl fun X a b => (this X a b).trans (p' X a b)

variable [IsStrictOrderedRing R]

theorem dead_same (h : IsFan C E b dead) {i i' : I} {u : R} (h0 : 0 ≤ u) (h1 : u ≤ 1) (p : SameStrip E i i' u)
    (d : dead i u) : dead i' u := by
  have := (h.corner i u 0 h0 h1 le_rfl zero_le_one).2 (.inl d)
  rw [p 0 le_rfl zero_le_one] at this
  exact ((h.corner i' u 0 h0 h1 le_rfl zero_le_one).1 this).resolve_right fun e => zero_ne_one e.2

theorem dead_b (h : IsFan C E b dead) {i : I} {u : R} (h0 : 0 ≤ u) (h1 : u ≤ 1) (d : dead i u) : dead (b i) u := by
  have := (h.corner i u 0 h0 h1 le_rfl zero_le_one).2 (.inl d)
  rw [h.zero i u h0 h1] at this
  exact ((h.corner (b i) u 0 h0 h1 le_rfl zero_le_one).1 this).resolve_right fun e => zero_ne_one e.2

theorem dead_pair (h : IsFan C E b dead) {i i' : I} {u : R} (h0 : 0 ≤ u) (h1 : u ≤ 1) (p : Pair E b i i' u)
    (d : dead i u) : dead i' u :=
  p.elim (fun p => h.dead_same h0 h1 p d) fun p => h.dead_same h0 h1 p (h.dead_b h0 h1 d)

theorem corner_pair (h : IsFan C E b dead) {i i' : I} {u X : R} (h0 : 0 ≤ u) (h1 : u ≤ 1) (x0 : 0 ≤ X) (x1 : X ≤ 1)
    (p : X = 1 ∨ Pair E b i i' u) (c : C (E i u X)) : C (E i' u X) := by
  rw [h.corner _ _ _ h0 h1 x0 x1] at c ⊢
  rcases c with d | c
  · rcases p with p | p
    · exact .inr ⟨h.dead_end _ _ d, p⟩
    · exact .inl (h.dead_pair h0 h1 p d)
  · exact .inr c

/-- **Every strip is identified with its partner**, all ends of one curve with each other, and all corners. -/
def fold (h : IsFan C E b dead) : Setoid A where
  r z z' := (C z ∧ C z') ∨ ∃ i i' u X, 0 ≤ u ∧ u ≤ 1 ∧ 0 ≤ X ∧ X ≤ 1 ∧ E i u X = z ∧ E i' u X = z' ∧
    (X = 1 ∨ Pair E b i i' u)
  iseqv := by
    refine ⟨fun z => ?_, ?_, ?_⟩
    · obtain ⟨i, u, X, h0, h1, x0, x1, e⟩ := h.surj z
      exact .inr ⟨i, i, u, X, h0, h1, x0, x1, e, e, .inr (.inl fun _ _ _ => rfl)⟩
    · rintro z z' (⟨a, b⟩ | ⟨i, i', u, X, h0, h1, x0, x1, e, e', p⟩)
      · exact .inl ⟨b, a⟩
      · exact .inr ⟨i', i, u, X, h0, h1, x0, x1, e', e, p.imp id (h.pair_symm h0 h1)⟩
    · rintro z z' z'' (⟨a, b⟩ | ⟨i, i', u, X, h0, h1, x0, x1, e, e', p⟩)
        (⟨a', b'⟩ | ⟨j, j', v, Y, v0, v1, y0, y1, f, f', p'⟩)
      · exact .inl ⟨a, b'⟩
      · subst f f'
        exact .inl ⟨a, h.corner_pair v0 v1 y0 y1 p' b⟩
      · subst e e'
        exact .inl ⟨h.corner_pair h0 h1 x0 x1 (p.imp id (h.pair_symm h0 h1)) a', b'⟩
      · by_cases c : C z'
        · subst e e' f'
          refine .inl ⟨h.corner_pair h0 h1 x0 x1 (p.imp id (h.pair_symm h0 h1)) c, ?_⟩
          rw [← f] at c
          exact h.corner_pair v0 v1 y0 y1 p' c
        · rw [← e'] at c
          obtain ⟨rfl, rfl, q⟩ := h.eq h0 h1 x0 x1 v0 v1 y0 y1 (e'.trans f.symm) c
          refine .inr ⟨i, j', u, X, h0, h1, x0, x1, e, f', ?_⟩
          rcases p with p | p
          · exact .inl p
          rcases p' with p' | p'
          · exact .inl p'
          rcases q with q | q | ⟨-, q⟩
          · exact .inl q
          · exact .inr (h.pair_trans h0 h1 (h.pair_trans h0 h1 p (.inl q)) p')
          · refine .inr (h.pair_trans h0 h1 (h.pair_trans h0 h1 p (.inr ?_)) p')
            have := h.same _ _ u h0 h1 q
            rwa [h.bb] at this

/-- **Every curve is identified to a point**, and the two curves through the corners to one point. -/
def collapse (h : IsFan C E b dead) : Setoid A where
  r z z' := ∃ i i' u u' X X', 0 ≤ u ∧ u ≤ 1 ∧ 0 ≤ X ∧ X ≤ 1 ∧ 0 ≤ u' ∧ u' ≤ 1 ∧ 0 ≤ X' ∧ X' ≤ 1 ∧ E i u X = z ∧
    E i' u' X' = z' ∧ (u = u' ∨ ((u = 0 ∨ u = 1) ∧ (u' = 0 ∨ u' = 1)))
  iseqv := by
    refine ⟨fun z => ?_, ?_, ?_⟩
    · obtain ⟨i, u, X, h0, h1, x0, x1, e⟩ := h.surj z
      exact ⟨i, i, u, u, X, X, h0, h1, x0, x1, h0, h1, x0, x1, e, e, .inl rfl⟩
    · rintro z z' ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', e, e', p⟩
      exact ⟨i', i, u', u, X', X, a', b', c', d', a, b, c, d, e', e, p.imp Eq.symm And.symm⟩
    · rintro z z' z'' ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', e, e', p⟩
        ⟨j, j', v, v', Y, Y', k, l, m, n, k', l', m', n', f, f', p'⟩
      refine ⟨i, j', u, v', X, Y', a, b, c, d, k', l', m', n', e, f', ?_⟩
      have ends : ∀ {i u X}, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → C (E i u X) → u = 0 ∨ u = 1 := fun a b c d h' =>
        ((h.corner _ _ _ a b c d).1 h').elim (h.dead_end _ _) And.left
      have q : u' = v ∨ ((u' = 0 ∨ u' = 1) ∧ (v = 0 ∨ v = 1)) := by
        by_cases hc : C z'
        · exact .inr ⟨ends a' b' c' d' (e' ▸ hc), ends k l m n (f ▸ hc)⟩
        · exact .inl (h.eq a' b' c' d' k l m n (e'.trans f.symm) (e' ▸ hc)).1
      rcases p with rfl | ⟨p1, p2⟩ <;> rcases q with rfl | ⟨q1, q2⟩ <;> rcases p' with rfl | ⟨r1, r2⟩
      · exact .inl rfl
      · exact .inr ⟨r1, r2⟩
      · exact .inr ⟨q1, q2⟩
      · exact .inr ⟨q1, r2⟩
      · exact .inr ⟨p1, p2⟩
      · exact .inr ⟨p1, r2⟩
      · exact .inr ⟨p1, q2⟩
      · exact .inr ⟨p1, r2⟩

/-- The folding and the collapse move with the strips. -/
theorem transport_iff (h : IsFan C E b dead) {A' : Type*} {C' : A' → Prop} (T : A ≃ A') (hT : ∀ z, C' (T z) ↔ C z)
    (z z' : A) : ((h.transport T hT).fold (T z) (T z') ↔ h.fold z z') ∧
      ((h.transport T hT).collapse (T z) (T z') ↔ h.collapse z z') := by
  refine ⟨or_congr (and_congr (hT z) (hT z')) ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨i, i', u, X, h0, h1, x0, x1, e, e', p⟩
    exact ⟨i, i', u, X, h0, h1, x0, x1, T.injective e, T.injective e', p.imp id (Or.imp
      (fun s X c d => T.injective (s X c d)) fun s X c d => T.injective (s X c d))⟩
  · rintro ⟨i, i', u, X, h0, h1, x0, x1, e, e', p⟩
    exact ⟨i, i', u, X, h0, h1, x0, x1, congrArg T e, congrArg T e', p.imp id (Or.imp
      (fun s X c d => congrArg T (s X c d)) fun s X c d => congrArg T (s X c d))⟩
  · rintro ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', e, e', p⟩
    exact ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', T.injective e, T.injective e', p⟩
  · rintro ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', e, e', p⟩
    exact ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', congrArg T e, congrArg T e', p⟩

end IsFan

end QOU.Core.SimplexGluing
