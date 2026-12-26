/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Shelling
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Cutting the triangles at an edge

Take oriented triangles `tri : T → Fin 3 → V` and two vertices `x ≠ y`. Put a new vertex `none` on the edge `x y`: each triangle with
vertices `x`, `y`, `o` is replaced by two triangles, one with `y` replaced by the new vertex, and one with `x` replaced by it. The other
triangles stay (`Bisect.tri'`). This file is about the combinatorics:

* `dir_some_some`, `dir_none_some`, `dir_some_none` : the new directed edges,
* `tri'_injective`, `coherent'` : the new triangles are coherent,
* `fan'` : the triangles at a vertex still form one fan.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Bisect

variable {T V : Type} [DecidableEq V] (tri : T → Fin 3 → V) (x y : V)

/-- `v` is a vertex of `t`. -/
def Has (t : T) (v : V) : Prop := ∃ k, tri t k = v

instance (t : T) (v : V) : Decidable (Has tri t v) := inferInstanceAs (Decidable (∃ k, tri t k = v))

/-- `t` contains the edge `x y`. -/
def Both (t : T) : Prop := Has tri t x ∧ Has tri t y

instance (t : T) : Decidable (Both tri x y t) := inferInstanceAs (Decidable (_ ∧ _))

/-- The new triangles: `(t, false)` for the triangles that stay and for the half at `x`, `(t, true)` for the half at `y`. -/
def T' : Type := {p : T × Bool // p.2 = true → Both tri x y p.1}

instance [Fintype T] : Fintype (T' tri x y) := inferInstanceAs (Fintype {p : T × Bool // p.2 = true → Both tri x y p.1})

/-- The vertex that is replaced. -/
def rep (s : Bool) : V := if s then x else y

/-- The new triangles. -/
def tri' (p : T' tri x y) (k : Fin 3) : Option V :=
  if Both tri x y p.1.1 ∧ tri p.1.1 k = rep x y p.1.2 then none else some (tri p.1.1 k)

variable {tri x y}

omit [DecidableEq V] in
lemma rep_cases (s : Bool) : rep x y s = x ∨ rep x y s = y := by cases s <;> simp [rep]

lemma tri'_eq_none {p : T' tri x y} {k : Fin 3} : tri' tri x y p k = none ↔ Both tri x y p.1.1 ∧ tri p.1.1 k = rep x y p.1.2 := by
  unfold tri'; split_ifs with h <;> simp [h]

lemma tri'_eq_some {p : T' tri x y} {k : Fin 3} {v : V} :
    tri' tri x y p k = some v ↔ tri p.1.1 k = v ∧ ¬(Both tri x y p.1.1 ∧ v = rep x y p.1.2) := by
  unfold tri'
  split_ifs with h
  · refine ⟨fun e => by simp at e, ?_⟩
    rintro ⟨rfl, h'⟩; exact (h' h).elim
  · constructor
    · intro e; obtain rfl := Option.some.inj e; exact ⟨rfl, h⟩
    · rintro ⟨rfl, -⟩; rfl

section

variable (hinj : ∀ t, Function.Injective (tri t)) (hxy : x ≠ y)

include hinj

omit [DecidableEq V] hinj in
/-- A triangle has three vertices. -/
lemma Has.three {t : T} {a b c d : V} (ha : Has tri t a) (hb : Has tri t b) (hc : Has tri t c) (hd : Has tri t d)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : d = a ∨ d = b ∨ d = c := by
  obtain ⟨i, rfl⟩ := ha
  obtain ⟨j, rfl⟩ := hb
  obtain ⟨k, rfl⟩ := hc
  obtain ⟨l, rfl⟩ := hd
  have h1 : i ≠ j := fun e => hab (e ▸ rfl)
  have h2 : i ≠ k := fun e => hac (e ▸ rfl)
  have h3 : j ≠ k := fun e => hbc (e ▸ rfl)
  rcases (by decide : ∀ i j k l : Fin 3, i ≠ j → i ≠ k → j ≠ k → l = i ∨ l = j ∨ l = k) i j k l h1 h2 h3 with rfl | rfl | rfl
  exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)]

lemma tri'_injective (p : T' tri x y) : Function.Injective (tri' tri x y p) := by
  intro i j h
  rcases e : tri' tri x y p i with - | v
  · have h1 := tri'_eq_none.1 e
    have h2 := tri'_eq_none.1 (h.symm.trans e)
    exact hinj _ (h1.2.trans h2.2.symm)
  · have h1 := tri'_eq_some.1 e
    have h2 := tri'_eq_some.1 (h.symm.trans e)
    exact hinj _ (h1.1.trans h2.1.symm)

omit [DecidableEq V] in
lemma ne_succ (t : T) (k : Fin 3) : tri t k ≠ tri t (k + 1) := fun e =>
  (by decide : ∀ k : Fin 3, k ≠ k + 1) k (hinj t e)

omit hinj in
include hxy in
/-- The new directed edges between old vertices. -/
lemma dir_some_some {a b : V} : (∃ p : T' tri x y, ∃ k, tri' tri x y p k = some a ∧ tri' tri x y p (k + 1) = some b) ↔
    (∃ t k, tri t k = a ∧ tri t (k + 1) = b) ∧ ¬(a = x ∧ b = y) ∧ ¬(a = y ∧ b = x) := by
  constructor
  · rintro ⟨p, k, h1, h2⟩
    obtain ⟨rfl, h1⟩ := tri'_eq_some.1 h1
    obtain ⟨rfl, h2⟩ := tri'_eq_some.1 h2
    refine ⟨⟨_, _, rfl, rfl⟩, ?_, ?_⟩
    · rintro ⟨e1, e2⟩
      have hB : Both tri x y p.1.1 := ⟨⟨_, e1⟩, ⟨_, e2⟩⟩
      rcases rep_cases (x := x) (y := y) p.1.2 with e | e
      exacts [h1 ⟨hB, e1.trans e.symm⟩, h2 ⟨hB, e2.trans e.symm⟩]
    · rintro ⟨e1, e2⟩
      have hB : Both tri x y p.1.1 := ⟨⟨_, e2⟩, ⟨_, e1⟩⟩
      rcases rep_cases (x := x) (y := y) p.1.2 with e | e
      exacts [h2 ⟨hB, e2.trans e.symm⟩, h1 ⟨hB, e1.trans e.symm⟩]
  · rintro ⟨⟨t, k, rfl, rfl⟩, h1, h2⟩
    by_cases hB : Both tri x y t
    · obtain ⟨s, h3, h4⟩ : ∃ s, tri t k ≠ rep x y s ∧ tri t (k + 1) ≠ rep x y s := by
        by_contra hcon
        push_neg at hcon
        have e1 : tri t k ≠ x → tri t (k + 1) = x := hcon true
        have e2 : tri t k ≠ y → tri t (k + 1) = y := hcon false
        by_cases h : tri t k = x
        · exact h1 ⟨h, e2 fun e => hxy (h.symm.trans e)⟩
        · by_cases h' : tri t k = y
          · exact h2 ⟨h', e1 h⟩
          · exact hxy ((e1 h).symm.trans (e2 h'))
      exact ⟨⟨(t, s), fun _ => hB⟩, k, tri'_eq_some.2 ⟨rfl, fun h => h3 h.2⟩, tri'_eq_some.2 ⟨rfl, fun h => h4 h.2⟩⟩
    · exact ⟨⟨(t, false), fun h => by cases h⟩, k, tri'_eq_some.2 ⟨rfl, fun h => hB h.1⟩, tri'_eq_some.2 ⟨rfl, fun h => hB h.1⟩⟩

/-- The new directed edges from the new vertex. -/
lemma dir_none_some {b : V} : (∃ p : T' tri x y, ∃ k, tri' tri x y p k = none ∧ tri' tri x y p (k + 1) = some b) ↔
    ∃ t k, Both tri x y t ∧ (tri t k = x ∨ tri t k = y) ∧ tri t (k + 1) = b := by
  constructor
  · rintro ⟨p, k, h1, h2⟩
    obtain ⟨hB, h1⟩ := tri'_eq_none.1 h1
    exact ⟨_, k, hB, h1 ▸ rep_cases _, (tri'_eq_some.1 h2).1⟩
  · rintro ⟨t, k, hB, h, rfl⟩
    obtain ⟨s, hs⟩ : ∃ s, tri t k = rep x y s := by
      rcases h with h | h
      exacts [⟨true, h⟩, ⟨false, h⟩]
    exact ⟨⟨(t, s), fun _ => hB⟩, k, tri'_eq_none.2 ⟨hB, hs⟩, tri'_eq_some.2 ⟨rfl, fun h => ne_succ hinj t k (hs.trans h.2.symm)⟩⟩

/-- The new directed edges to the new vertex. -/
lemma dir_some_none {a : V} : (∃ p : T' tri x y, ∃ k, tri' tri x y p k = some a ∧ tri' tri x y p (k + 1) = none) ↔
    ∃ t k, Both tri x y t ∧ tri t k = a ∧ (tri t (k + 1) = x ∨ tri t (k + 1) = y) := by
  constructor
  · rintro ⟨p, k, h1, h2⟩
    obtain ⟨hB, h2⟩ := tri'_eq_none.1 h2
    exact ⟨_, k, hB, (tri'_eq_some.1 h1).1, h2 ▸ rep_cases _⟩
  · rintro ⟨t, k, hB, rfl, h⟩
    obtain ⟨s, hs⟩ : ∃ s, tri t (k + 1) = rep x y s := by
      rcases h with h | h
      exacts [⟨true, h⟩, ⟨false, h⟩]
    exact ⟨⟨(t, s), fun _ => hB⟩, k, tri'_eq_some.2 ⟨rfl, fun h => ne_succ hinj t k (h.2.trans hs.symm)⟩, tri'_eq_none.2 ⟨hB, hs⟩⟩

include hxy in
/-- The new triangles are coherent. -/
theorem coherent' (hcoh : Function.Injective fun p : T × Fin 3 => (tri p.1 p.2, tri p.1 (p.2 + 1)))
    (hs : ∀ t u, (∀ v, Has tri t v ↔ Has tri u v) → t = u) :
    Function.Injective fun q : T' tri x y × Fin 3 => (tri' tri x y q.1 q.2, tri' tri x y q.1 (q.2 + 1)) := by
  -- two triangles with the edge `x y` and one more common vertex
  have key : ∀ {t u : T} {b : V}, Both tri x y t → Both tri x y u → Has tri t b → Has tri u b → b ≠ x → b ≠ y → t = u :=
    fun {t u b} h1 h2 h3 h4 h5 h6 => hs t u fun v => ⟨fun h => by
      rcases h1.1.three h1.2 h3 h hxy h5.symm h6.symm with rfl | rfl | rfl
      exacts [h2.1, h2.2, h4], fun h => by
      rcases h2.1.three h2.2 h4 h hxy h5.symm h6.symm with rfl | rfl | rfl
      exacts [h1.1, h1.2, h3]⟩
  -- the same, with the new vertex
  have key2 : ∀ {p q : T' tri x y} {k l i j : Fin 3} {b : V}, tri' tri x y p k = none → tri' tri x y q l = none →
      tri' tri x y p i = some b → tri' tri x y q j = some b → p.1.2 ≠ q.1.2 → p.1.1 = q.1.1 ∧ b ≠ x ∧ b ≠ y := by
    intro p q k l i j b h1 h2 h3 h4 hne
    obtain ⟨hB, h1⟩ := tri'_eq_none.1 h1
    obtain ⟨hB', h2⟩ := tri'_eq_none.1 h2
    obtain ⟨h3, h3'⟩ := tri'_eq_some.1 h3
    obtain ⟨h4, h4'⟩ := tri'_eq_some.1 h4
    have h5 : b ≠ x ∧ b ≠ y := by
      rcases e : p.1.2 with - | - <;> rcases e' : q.1.2 with - | -
      · exact (hne (e.trans e'.symm)).elim
      · rw [e] at h3'; rw [e'] at h4'
        exact ⟨fun h => h4' ⟨hB', h⟩, fun h => h3' ⟨hB, h⟩⟩
      · rw [e] at h3'; rw [e'] at h4'
        exact ⟨fun h => h3' ⟨hB, h⟩, fun h => h4' ⟨hB', h⟩⟩
      · exact (hne (e.trans e'.symm)).elim
    exact ⟨key hB hB' ⟨_, h3⟩ ⟨_, h4⟩ h5.1 h5.2, h5⟩
  have fin : ∀ {p q : T' tri x y} {k l : Fin 3}, p.1.1 = q.1.1 → p.1.2 = q.1.2 → k = l → (p, k) = (q, l) := by
    rintro ⟨⟨t, s⟩, h⟩ ⟨⟨u, r⟩, h'⟩ k l h1 h2 h3
    simp only at h1 h2
    subst h1 h2 h3; rfl
  rintro ⟨p, k⟩ ⟨q, l⟩ h
  simp only [Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  rcases e1 : tri' tri x y p k with - | a
  · rcases e2 : tri' tri x y p (k + 1) with - | b
    · exact absurd (tri'_injective hinj p (e1.trans e2.symm)) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
    · have e3 := h1.symm.trans e1
      have e4 := h2.symm.trans e2
      have f1 := tri'_eq_none.1 e1
      have f2 := tri'_eq_some.1 e2
      have f3 := tri'_eq_none.1 e3
      have f4 := tri'_eq_some.1 e4
      by_cases hr : p.1.2 = q.1.2
      · have := @hcoh (p.1.1, k) (q.1.1, l) (Prod.ext (by dsimp only; rw [f1.2, f3.2, hr]) (f2.1.trans f4.1.symm))
        exact fin (Prod.ext_iff.1 this).1 hr (Prod.ext_iff.1 this).2
      · obtain ⟨h5, -⟩ := key2 e1 e3 e2 e4 hr
        have h6 : k + 1 = l + 1 := hinj p.1.1 (f2.1.trans (f4.1.symm.trans (by rw [h5])))
        obtain rfl := add_right_cancel h6
        have h7 : rep x y p.1.2 = rep x y q.1.2 := by rw [← f1.2, ← f3.2, h5]
        exact (hr (by revert h7; cases p.1.2 <;> cases q.1.2 <;> simp [rep, hxy, hxy.symm])).elim
  · rcases e2 : tri' tri x y p (k + 1) with - | b
    · have e3 := h1.symm.trans e1
      have e4 := h2.symm.trans e2
      have f1 := tri'_eq_some.1 e1
      have f2 := tri'_eq_none.1 e2
      have f3 := tri'_eq_some.1 e3
      have f4 := tri'_eq_none.1 e4
      by_cases hr : p.1.2 = q.1.2
      · have := @hcoh (p.1.1, k) (q.1.1, l) (Prod.ext (f1.1.trans f3.1.symm) (by dsimp only; rw [f2.2, f4.2, hr]))
        exact fin (Prod.ext_iff.1 this).1 hr (Prod.ext_iff.1 this).2
      · obtain ⟨h5, -⟩ := key2 e2 e4 e1 e3 hr
        obtain rfl : k = l := hinj p.1.1 (f1.1.trans (f3.1.symm.trans (by rw [h5])))
        have h7 : rep x y p.1.2 = rep x y q.1.2 := by rw [← f2.2, ← f4.2, h5]
        exact (hr (by revert h7; cases p.1.2 <;> cases q.1.2 <;> simp [rep, hxy, hxy.symm])).elim
    · have f1 := tri'_eq_some.1 e1
      have f2 := tri'_eq_some.1 e2
      have f3 := tri'_eq_some.1 (h1.symm.trans e1)
      have f4 := tri'_eq_some.1 (h2.symm.trans e2)
      have := @hcoh (p.1.1, k) (q.1.1, l) (Prod.ext (f1.1.trans f3.1.symm) (f2.1.trans f4.1.symm))
      have h5 : p.1.1 = q.1.1 := (Prod.ext_iff.1 this).1
      refine fin h5 ?_ (Prod.ext_iff.1 this).2
      by_contra hr
      have hB : Both tri x y p.1.1 := by
        rcases e : p.1.2 with - | -
        · rw [h5]; exact q.2 (by rcases e' : q.1.2 with - | -; exacts [(hr (e.trans e'.symm)).elim, rfl])
        · exact p.2 e
      have hab : a ≠ b := fun e => ne_succ hinj p.1.1 k (f1.1.trans (e.trans f2.1.symm))
      have h6 : ∀ c, ¬(Both tri x y p.1.1 ∧ c = rep x y p.1.2) → ¬(Both tri x y q.1.1 ∧ c = rep x y q.1.2) → c ≠ x ∧ c ≠ y := by
        intro c g1 g2
        rw [← h5] at g2
        rcases e : p.1.2 with - | - <;> rcases e' : q.1.2 with - | -
        · exact (hr (e.trans e'.symm)).elim
        · rw [e] at g1; rw [e'] at g2; exact ⟨fun h => g2 ⟨hB, h⟩, fun h => g1 ⟨hB, h⟩⟩
        · rw [e] at g1; rw [e'] at g2; exact ⟨fun h => g1 ⟨hB, h⟩, fun h => g2 ⟨hB, h⟩⟩
        · exact (hr (e.trans e'.symm)).elim
      have ha := h6 a f1.2 f3.2
      have hb := h6 b f2.2 f4.2
      rcases hB.1.three hB.2 ⟨_, f1.1⟩ ⟨_, f2.1⟩ hxy ha.1.symm ha.2.symm with h | h | h
      exacts [hb.1 h, hb.2 h, hab h.symm]

/-- Two triangles share the vertices `v` and `w`. -/
def Next {T V : Type} (tri : T → Fin 3 → V) (v : V) (i j : T) : Prop :=
  ∃ w, w ≠ v ∧ (∃ k, tri i k = v) ∧ (∃ k, tri i k = w) ∧ (∃ k, tri j k = v) ∧ ∃ k, tri j k = w

omit hinj in
lemma has_some {p : T' tri x y} {v : V} : (∃ k, tri' tri x y p k = some v) ↔ Has tri p.1.1 v ∧ ¬(Both tri x y p.1.1 ∧ v = rep x y p.1.2) := by
  constructor
  · rintro ⟨k, h⟩; obtain ⟨h1, h2⟩ := tri'_eq_some.1 h; exact ⟨⟨k, h1⟩, h2⟩
  · rintro ⟨⟨k, h1⟩, h2⟩; exact ⟨k, tri'_eq_some.2 ⟨h1, h2⟩⟩

omit hinj in
lemma has_none {p : T' tri x y} : (∃ k, tri' tri x y p k = none) ↔ Both tri x y p.1.1 := by
  constructor
  · rintro ⟨k, h⟩; exact (tri'_eq_none.1 h).1
  · intro h
    obtain ⟨k, hk⟩ : Has tri p.1.1 (rep x y p.1.2) := by rcases rep_cases (x := x) (y := y) p.1.2 with e | e <;> rw [e]; exacts [h.1, h.2]
    exact ⟨k, tri'_eq_none.2 ⟨h, hk⟩⟩

include hxy in
/-- **The new triangles at a vertex form one fan.** -/
theorem fan' (hfan : ∀ v i j, (∃ k, tri i k = v) → (∃ k, tri j k = v) → Relation.ReflTransGen (Next tri v) i j)
    (v : Option V) (p q : T' tri x y) (hp : ∃ k, tri' tri x y p k = v) (hq : ∃ k, tri' tri x y q k = v) :
    Relation.ReflTransGen (Next (tri' tri x y) v) p q := by
  -- the third vertex
  have third : ∀ t, Both tri x y t → ∃ o, Has tri t o ∧ o ≠ x ∧ o ≠ y := by
    rintro t ⟨⟨i, rfl⟩, ⟨j, rfl⟩⟩
    obtain ⟨l, h1, h2⟩ := (by decide : ∀ i j : Fin 3, ∃ l, l ≠ i ∧ l ≠ j) i j
    exact ⟨_, ⟨l, rfl⟩, fun e => h1 (hinj t e), fun e => h2 (hinj t e)⟩
  have rn : ∀ s (o : V), o ≠ x → o ≠ y → o ≠ rep x y s := fun s o h1 h2 => by
    rcases rep_cases (x := x) (y := y) s with e | e <;> rw [e] <;> assumption
  rcases v with - | v
  · have hB := has_none.1 hp
    have hB' := has_none.1 hq
    -- the two halves of a triangle
    have h1 : ∀ p q : T' tri x y, Both tri x y p.1.1 → p.1.1 = q.1.1 → Relation.ReflTransGen (Next (tri' tri x y) none) p q := by
      intro p q hB h
      obtain ⟨o, h1, h2, h3⟩ := third _ hB
      exact .single ⟨some o, by simp, has_none.2 hB, has_some.2 ⟨h1, fun h => rn _ o h2 h3 h.2⟩, has_none.2 (h ▸ hB),
        has_some.2 ⟨h ▸ h1, fun h => rn _ o h2 h3 h.2⟩⟩
    refine (h1 p ⟨(p.1.1, false), fun h => by cases h⟩ hB rfl).trans (.trans (.single ?_) (h1 ⟨(q.1.1, false), fun h => by cases h⟩ q hB' rfl))
    exact ⟨some x, by simp, has_none.2 hB, has_some.2 ⟨hB.1, fun h => hxy h.2⟩, has_none.2 hB', has_some.2 ⟨hB'.1, fun h => hxy h.2⟩⟩
  · -- two parts of the same triangle
    have h1 : ∀ p q : T' tri x y, (∃ k, tri' tri x y p k = some v) → (∃ k, tri' tri x y q k = some v) → p.1.1 = q.1.1 →
        Relation.ReflTransGen (Next (tri' tri x y) (some v)) p q := by
      intro p q hp hq h
      by_cases hB : Both tri x y p.1.1
      · exact .single ⟨none, by simp, hp, has_none.2 hB, hq, has_none.2 (h ▸ hB)⟩
      · obtain rfl : p = q := by
          obtain ⟨⟨t, s⟩, h1⟩ := p
          obtain ⟨⟨u, r⟩, h2⟩ := q
          simp only at h hB
          subst h
          have e1 : s = false := by cases s; exacts [rfl, (hB (h1 rfl)).elim]
          have e2 : r = false := by cases r; exacts [rfl, (hB (h2 rfl)).elim]
          subst e1 e2; rfl
        exact .refl
    -- a part with two given vertices
    have h2 : ∀ t w, w ≠ v → Has tri t v → Has tri t w → ¬(v = x ∧ w = y) → ¬(v = y ∧ w = x) →
        ∃ p : T' tri x y, p.1.1 = t ∧ (∃ k, tri' tri x y p k = some v) ∧ ∃ k, tri' tri x y p k = some w := by
      intro t w hwv hv hw n1 n2
      by_cases hB : Both tri x y t
      · obtain ⟨s, h3, h4⟩ : ∃ s, v ≠ rep x y s ∧ w ≠ rep x y s := by
          by_contra hcon
          push_neg at hcon
          have e1 : v ≠ x → w = x := hcon true
          have e2 : v ≠ y → w = y := hcon false
          by_cases h : v = x
          · exact n1 ⟨h, e2 fun e => hxy (h.symm.trans e)⟩
          · by_cases h' : v = y
            · exact n2 ⟨h', e1 h⟩
            · exact hxy ((e1 h).symm.trans (e2 h'))
        exact ⟨⟨(t, s), fun _ => hB⟩, rfl, has_some.2 ⟨hv, fun h => h3 h.2⟩, has_some.2 ⟨hw, fun h => h4 h.2⟩⟩
      · exact ⟨⟨(t, false), fun h => by cases h⟩, rfl, has_some.2 ⟨hv, fun h => hB h.1⟩, has_some.2 ⟨hw, fun h => hB h.1⟩⟩
    -- every triangle at `v` has a part at `v`
    have h3 : ∀ t, Has tri t v → ∃ p : T' tri x y, p.1.1 = t ∧ ∃ k, tri' tri x y p k = some v := by
      intro t hv
      by_cases h : v = x
      · exact ⟨⟨(t, false), fun h => by cases h⟩, rfl, has_some.2 ⟨hv, fun h' => hxy (h.symm.trans h'.2)⟩⟩
      · by_cases hB : Both tri x y t
        · exact ⟨⟨(t, true), fun _ => hB⟩, rfl, has_some.2 ⟨hv, fun h' => h h'.2⟩⟩
        · exact ⟨⟨(t, false), fun h => by cases h⟩, rfl, has_some.2 ⟨hv, fun h' => hB h'.1⟩⟩
    have h4 : ∀ j, Relation.ReflTransGen (Next tri v) p.1.1 j → ∀ q : T' tri x y, q.1.1 = j → (∃ k, tri' tri x y q k = some v) →
        Relation.ReflTransGen (Next (tri' tri x y) (some v)) p q := by
      intro j hj
      induction hj with
      | refl => exact fun q e hq => h1 p q hp hq e.symm
      | tail _ hij ih =>
        rename_i i j _
        intro q e hq
        obtain ⟨w, hw, a1, a2, a3, a4⟩ := hij
        by_cases n : (v = x ∧ w = y) ∨ (v = y ∧ w = x)
        · have B1 : Both tri x y i := by rcases n with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩; exacts [⟨a1, a2⟩, ⟨a2, a1⟩]
          have B2 : Both tri x y j := by rcases n with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩; exacts [⟨a3, a4⟩, ⟨a4, a3⟩]
          obtain ⟨r, e', hr⟩ := h3 i a1
          exact (ih r e' hr).tail ⟨none, by simp, hr, has_none.2 (e' ▸ B1), hq, has_none.2 (e ▸ B2)⟩
        · push_neg at n
          obtain ⟨r, e1, r1, r2⟩ := h2 i w hw a1 a2 (fun h => n.1 h.1 h.2) (fun h => n.2 h.1 h.2)
          obtain ⟨u, e2, u1, u2⟩ := h2 j w hw a3 a4 (fun h => n.1 h.1 h.2) (fun h => n.2 h.1 h.2)
          exact ((ih r e1 r1).tail ⟨some w, by simpa using hw, r1, r2, u1, u2⟩).trans (h1 u q u1 hq (e2.trans e.symm))
    exact h4 _ (hfan v _ _ (has_some.1 hp).1 (has_some.1 hq).1) q rfl hq

end

end QOU.MathlibExt.PL.Bisect
