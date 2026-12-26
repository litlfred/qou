/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Analysis.Convex.Combination
import MathlibExt.LinkDiagram.CycleParity
import MathlibExt.LinkDiagram.PlaneParity

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Shadows: closed polygons in the plane with isolated crossings

A `Shadow` is a finite set of vertices with positions `r` in the plane, a successor map `σ`, and crossings `x`,
each of an edge from `a x` to `σ (a x)` with an edge from `c x` to `σ (c x)`. The other edges meet the convex hull of the four
ends of a crossing only in these ends.

For a finite set `A` of crossings, `next A` is the successor map of the diagram in which the crossings outside of
`A` are smoothed: there `a x` is followed by `σ (c x)`, and `c x` by `σ (a x)`.

* `Shadow.meet_next`: two edges of the smoothed diagram meet only in a common vertex, or at a crossing in `A`.
* `Shadow.smoothing`, `Shadow.evenCrossings`: the two hypotheses of the counting theorems in
  `MathlibExt.LinkDiagram.CycleParity`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram

/-! ## Sides of a line -/

lemma side_add_smul (p q x y : ℝ × ℝ) {s t : ℝ} (h : s + t = 1) :
    side p q (s • x + t • y) = s * side p q x + t * side p q y := by
  obtain rfl : s = 1 - t := by linarith
  simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

lemma side_self_left (p q : ℝ × ℝ) : side p q p = 0 := by unfold side; ring

lemma side_self_right (p q : ℝ × ℝ) : side p q q = 0 := by unfold side; ring

lemma side_of_mem {p q z : ℝ × ℝ} (h : z ∈ segment ℝ p q) : side p q z = 0 := by
  obtain ⟨s, t, _, _, h, rfl⟩ := h
  rw [side_add_smul _ _ _ _ h, side_self_left, side_self_right]; ring

lemma side_nonneg {p q x y z : ℝ × ℝ} (hx : 0 ≤ side p q x) (hy : 0 ≤ side p q y) (h : z ∈ segment ℝ x y) :
    0 ≤ side p q z := by
  obtain ⟨s, t, hs, ht, h, rfl⟩ := h
  rw [side_add_smul _ _ _ _ h]; exact add_nonneg (mul_nonneg hs hx) (mul_nonneg ht hy)

lemma side_nonpos {p q x y z : ℝ × ℝ} (hx : side p q x ≤ 0) (hy : side p q y ≤ 0) (h : z ∈ segment ℝ x y) :
    side p q z ≤ 0 := by
  obtain ⟨s, t, hs, ht, h, rfl⟩ := h
  rw [side_add_smul _ _ _ _ h]
  exact add_nonpos (mul_nonpos_of_nonneg_of_nonpos hs hx) (mul_nonpos_of_nonneg_of_nonpos ht hy)

lemma eq_of_side_zero {p q x y z : ℝ × ℝ} (hx : side p q x ≠ 0) (hy : side p q y = 0) (h : z ∈ segment ℝ x y)
    (hz : side p q z = 0) : z = y := by
  obtain ⟨s, t, hs, ht, h, rfl⟩ := h
  rw [side_add_smul _ _ _ _ h, hy, mul_zero, add_zero] at hz
  obtain rfl := (mul_eq_zero.1 hz).resolve_right hx
  obtain rfl : t = 1 := by linarith
  simp

/-- **The edges `a b` and `c d` cross, and `c d` runs to the left as seen from `a b`.** -/
structure PlaneCrosses (a b c d : ℝ × ℝ) : Prop where
  hb : side c d b < 0
  ha : 0 < side c d a
  hd : 0 < side a b d
  hc : side a b c < 0

namespace PlaneCrosses

variable {a b c d z : ℝ × ℝ}

lemma toCross (h : PlaneCrosses a b c d) : Cross a b c d := Or.inr ⟨h.hb, h.ha, h.hd, h.hc⟩

lemma disjoint (h : PlaneCrosses a b c d) (h1 : z ∈ segment ℝ a d) (h2 : z ∈ segment ℝ c b) : False := by
  have k1 := side_nonneg h.ha.le (side_self_right c d).ge h1
  have k2 := side_nonpos (side_self_left c d).le h.hb.le h2
  have e := eq_of_side_zero h.ha.ne' (side_self_right c d) h1 (le_antisymm k2 k1)
  have k3 := side_nonpos h.hc.le (side_self_right a b).le h2
  exact absurd (e ▸ h.hd) (not_lt.2 k3)

lemma b_not_mem (h : PlaneCrosses a b c d) : b ∉ segment ℝ a d := fun h1 =>
  absurd h.hb (not_lt.2 (side_nonneg h.ha.le (side_self_right c d).ge h1))

lemma c_not_mem (h : PlaneCrosses a b c d) : c ∉ segment ℝ a d := fun h1 =>
  absurd h.hc (not_lt.2 (side_nonneg (side_self_left a b).ge h.hd.le h1))

lemma d_not_mem (h : PlaneCrosses a b c d) : d ∉ segment ℝ c b := fun h1 =>
  absurd h.hd (not_lt.2 (side_nonpos h.hc.le (side_self_right a b).le h1))

lemma a_not_mem (h : PlaneCrosses a b c d) : a ∉ segment ℝ c b := fun h1 =>
  absurd h.ha (not_lt.2 (side_nonpos (side_self_left c d).le h.hb.le h1))

lemma ad (h : PlaneCrosses a b c d) : a ≠ d := fun e => by
  have := h.ha; rw [e, side_self_right] at this; exact lt_irrefl _ this

lemma cb (h : PlaneCrosses a b c d) : c ≠ b := fun e => by
  have := h.hb; rw [← e, side_self_left] at this; exact lt_irrefl _ this

end PlaneCrosses

/-! ## Shadows -/

/-- **A shadow**: closed polygons in the plane with isolated crossings. -/
structure Shadow (V X : Type*) where
  /-- The positions of the vertices. -/
  r : V → ℝ × ℝ
  /-- The successor map. -/
  σ : Perm V
  /-- The first strand of the crossing `x` runs from `a x` to `σ (a x)`. -/
  a : X → V
  /-- The second strand of the crossing `x` runs from `c x` to `σ (c x)`. -/
  c : X → V
  ne : ∀ v, r v ≠ r (σ v)
  cross : ∀ x, PlaneCrosses (r (a x)) (r (σ (a x))) (r (c x)) (r (σ (c x)))
  meet : ∀ v w, v ≠ w → (∀ x, ¬ (v = a x ∧ w = c x) ∧ ¬ (v = c x ∧ w = a x)) →
    ∀ z ∈ segment ℝ (r v) (r (σ v)), z ∈ segment ℝ (r w) (r (σ w)) → (w = σ v ∧ z = r w) ∨ (v = σ w ∧ z = r v)
  clean : ∀ x v, v ≠ a x → v ≠ c x → ∀ z ∈ convexHull ℝ {r (a x), r (σ (a x)), r (c x), r (σ (c x))},
    z ∈ segment ℝ (r v) (r (σ v)) → z = r (a x) ∨ z = r (σ (a x)) ∨ z = r (c x) ∨ z = r (σ (c x))
  apart : ∀ x y, x ≠ y → Disjoint (convexHull ℝ {r (a x), r (σ (a x)), r (c x), r (σ (c x))})
    (convexHull ℝ {r (a y), r (σ (a y)), r (c y), r (σ (c y))})

namespace Shadow

variable {V X : Type*} (D : Shadow V X)

/-- The convex hull of the four ends of a crossing. -/
def hull (x : X) : Set (ℝ × ℝ) := convexHull ℝ {D.r (D.a x), D.r (D.σ (D.a x)), D.r (D.c x), D.r (D.σ (D.c x))}

lemma a_mem (x : X) : D.r (D.a x) ∈ D.hull x := subset_convexHull ℝ _ (by simp)
lemma b_mem (x : X) : D.r (D.σ (D.a x)) ∈ D.hull x := subset_convexHull ℝ _ (by simp)
lemma c_mem (x : X) : D.r (D.c x) ∈ D.hull x := subset_convexHull ℝ _ (by simp)
lemma d_mem (x : X) : D.r (D.σ (D.c x)) ∈ D.hull x := subset_convexHull ℝ _ (by simp)

lemma seg_hull {x : X} {p q : ℝ × ℝ} (hp : p ∈ D.hull x) (hq : q ∈ D.hull x) : segment ℝ p q ⊆ D.hull x :=
  (convex_convexHull ℝ _).segment_subset hp hq

lemma eq_of_hull {x y : X} {p : ℝ × ℝ} (hx : p ∈ D.hull x) (hy : p ∈ D.hull y) : x = y := by
  by_contra h
  exact Set.disjoint_left.1 (D.apart x y h) hx hy

lemma ac_ne (x : X) : D.a x ≠ D.c x := fun h => by
  have := (D.cross x).ha; rw [h, side_self_left] at this; exact lt_irrefl _ this

lemma ac_ne' (x y : X) : D.a x ≠ D.c y := fun h => by
  obtain rfl := D.eq_of_hull (D.a_mem x) (h ▸ D.c_mem y)
  exact D.ac_ne x h

lemma a_injective : Function.Injective D.a := fun x y h => D.eq_of_hull (D.a_mem x) (h ▸ D.a_mem y)
lemma c_injective : Function.Injective D.c := fun x y h => D.eq_of_hull (D.c_mem x) (h ▸ D.c_mem y)

/-- The two strands of the crossing, or two other edges. -/
lemma pair_cases (v w : V) : (∀ x, ¬ (v = D.a x ∧ w = D.c x) ∧ ¬ (v = D.c x ∧ w = D.a x)) ∨
    ∃ x, (v = D.a x ∧ w = D.c x) ∨ (v = D.c x ∧ w = D.a x) := by
  by_cases h : ∃ x, (v = D.a x ∧ w = D.c x) ∨ (v = D.c x ∧ w = D.a x)
  · exact Or.inr h
  · push_neg at h
    exact Or.inl fun x => ⟨fun h' => (h x).1 h'.1 h'.2, fun h' => (h x).2 h'.1 h'.2⟩

/-- A vertex lies only on the edges of which it is an end. -/
lemma vertex_mem {u w : V} (h : D.r u ∈ segment ℝ (D.r w) (D.r (D.σ w))) : w = u ∨ D.σ w = u := by
  by_cases huw : u = w
  · exact Or.inl huw.symm
  rcases D.pair_cases u w with hp | ⟨x, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
  · rcases D.meet u w huw hp _ (left_mem_segment ℝ _ _) h with ⟨h1, h2⟩ | ⟨h1, -⟩
    · exact absurd (h1 ▸ h2) (D.ne u)
    · exact Or.inr h1.symm
  · exact absurd (side_of_mem h) (D.cross x).ha.ne'
  · exact absurd (side_of_mem h) (D.cross x).hc.ne

lemma r_injective : Function.Injective D.r := fun u w h => by
  rcases D.vertex_mem (u := u) (w := w) (h ▸ left_mem_segment ℝ _ _) with h1 | h1
  · exact h1.symm
  · exact absurd (h ▸ h1 ▸ rfl) (D.ne w)

/-! ## Smoothing -/

variable [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X]

/-- The first ends of the strands of the crossings. -/
def tails : X × Bool ↪ V where
  toFun p := if p.2 then D.a p.1 else D.c p.1
  inj' := by
    rintro ⟨x, i⟩ ⟨y, j⟩ h
    cases i <;> cases j <;> simp only [if_true, Bool.false_eq_true, if_false] at h
    · rw [D.c_injective h]
    · exact absurd h.symm (D.ac_ne' y x)
    · exact absurd h (D.ac_ne' x y)
    · rw [D.a_injective h]

/-- Exchange `a x` and `c x` for the crossings outside of `A`. -/
def exchange (A : Finset X) : Perm V :=
  Equiv.Perm.viaFintypeEmbedding
    ((Equiv.refl X).prodShear fun x => if x ∈ A then Equiv.refl Bool else ⟨not, not, Bool.not_not, Bool.not_not⟩) D.tails

/-- **The successor map of the diagram in which the crossings outside of `A` are smoothed.** -/
def next (A : Finset X) : Perm V := D.σ * D.exchange A

variable {D} {A : Finset X} {x : X}

lemma exchange_tails (p : X × Bool) :
    D.exchange A (D.tails p) = D.tails (p.1, if p.1 ∈ A then p.2 else !p.2) := by
  unfold exchange
  rw [Equiv.Perm.viaFintypeEmbedding_apply_image]
  congr 1
  obtain ⟨x, i⟩ := p
  by_cases h : x ∈ A <;> simp [h]

lemma next_a (h : x ∈ A) : D.next A (D.a x) = D.σ (D.a x) := by
  have := exchange_tails (D := D) (A := A) (x, true)
  simp only [tails, Function.Embedding.coeFn_mk, h, if_true] at this
  rw [next, Perm.mul_apply]
  exact congrArg D.σ this

lemma next_c (h : x ∈ A) : D.next A (D.c x) = D.σ (D.c x) := by
  have := exchange_tails (D := D) (A := A) (x, false)
  simp only [tails, Function.Embedding.coeFn_mk, h, if_true, Bool.false_eq_true, if_false] at this
  rw [next, Perm.mul_apply]
  exact congrArg D.σ this

lemma next_a' (h : x ∉ A) : D.next A (D.a x) = D.σ (D.c x) := by
  have := exchange_tails (D := D) (A := A) (x, true)
  simp only [tails, Function.Embedding.coeFn_mk, h, if_true, if_false, Bool.not_true, Bool.false_eq_true] at this
  rw [next, Perm.mul_apply]
  exact congrArg D.σ this

lemma next_c' (h : x ∉ A) : D.next A (D.c x) = D.σ (D.a x) := by
  have := exchange_tails (D := D) (A := A) (x, false)
  simp only [tails, Function.Embedding.coeFn_mk, h, if_true, if_false, Bool.not_false, Bool.false_eq_true] at this
  rw [next, Perm.mul_apply]
  exact congrArg D.σ this

lemma next_other {v : V} (h : ∀ x, v ≠ D.a x ∧ v ≠ D.c x) : D.next A v = D.σ v := by
  rw [next, Perm.mul_apply, exchange, Equiv.Perm.viaFintypeEmbedding_apply_notMem_range]
  rintro ⟨⟨x, i⟩, hx⟩
  cases i <;> simp only [tails, Function.Embedding.coeFn_mk, if_true, Bool.false_eq_true, if_false] at hx
  · exact (h x).2 hx.symm
  · exact (h x).1 hx.symm

variable (D) in
/-- A vertex is the first end of a strand that is smoothed, or its edge is an edge of the shadow. -/
lemma next_cases (A : Finset X) (v : V) : D.next A v = D.σ v ∧ (∀ x ∉ A, v ≠ D.a x ∧ v ≠ D.c x) ∨
    ∃ x ∉ A, (v = D.a x ∧ D.next A v = D.σ (D.c x)) ∨ (v = D.c x ∧ D.next A v = D.σ (D.a x)) := by
  by_cases h : ∃ x, v = D.a x ∨ v = D.c x
  · obtain ⟨x, h⟩ := h
    by_cases hx : x ∈ A
    · refine Or.inl ⟨?_, fun y hy => ?_⟩
      · rcases h with rfl | rfl
        exacts [next_a hx, next_c hx]
      · rcases h with rfl | rfl
        · exact ⟨fun e => hy (D.a_injective e ▸ hx), D.ac_ne' x y⟩
        · exact ⟨fun e => D.ac_ne' y x e.symm, fun e => hy (D.c_injective e ▸ hx)⟩
    · refine Or.inr ⟨x, hx, ?_⟩
      rcases h with rfl | rfl
      exacts [Or.inl ⟨rfl, next_a' hx⟩, Or.inr ⟨rfl, next_c' hx⟩]
  · push_neg at h
    exact Or.inl ⟨next_other h, fun x _ => h x⟩

variable (D)

/-- Smoothing one more crossing multiplies by a transposition. -/
theorem smoothing : Smoothing D.next D.a D.c where
  ne := D.ac_ne
  smooth A x hx := by
    ext v
    rw [Perm.mul_apply]
    by_cases h1 : v = D.a x
    · subst h1; rw [swap_apply_left, next_a' hx, next_c (Finset.mem_insert_self _ _)]
    by_cases h2 : v = D.c x
    · subst h2; rw [swap_apply_right, next_c' hx, next_a (Finset.mem_insert_self _ _)]
    rw [swap_apply_of_ne_of_ne h1 h2]
    by_cases h : ∃ y, v = D.a y ∨ v = D.c y
    · obtain ⟨y, h⟩ := h
      have hyx : y ≠ x := by rintro rfl; exact h.elim h1 h2
      by_cases hy : y ∈ A
      · have hy' := Finset.mem_insert_of_mem (b := x) hy
        rcases h with rfl | rfl
        · rw [next_a hy, next_a hy']
        · rw [next_c hy, next_c hy']
      · have hy' : y ∉ insert x A := fun h => (Finset.mem_insert.1 h).elim hyx hy
        rcases h with rfl | rfl
        · rw [next_a' hy, next_a' hy']
        · rw [next_c' hy, next_c' hy']
    · push_neg at h
      rw [next_other h, next_other h]

/-- The edge of `v` in the smoothed diagram. -/
def edge (A : Finset X) (v : V) : Set (ℝ × ℝ) := segment ℝ (D.r v) (D.r (D.next A v))

variable {D}

lemma edge_ne (v : V) : D.r v ≠ D.r (D.next A v) := by
  rcases D.next_cases A v with ⟨h, -⟩ | ⟨x, -, ⟨rfl, h⟩ | ⟨rfl, h⟩⟩ <;> rw [h]
  exacts [D.ne v, (D.cross x).ad, (D.cross x).cb]

/-- A smoothed strand meets a strand that is not smoothed only in a common vertex. -/
lemma meet_smooth {v w : V} (hx : x ∉ A) (hv : (v = D.a x ∧ D.next A v = D.σ (D.c x)) ∨
      (v = D.c x ∧ D.next A v = D.σ (D.a x))) (hw : D.next A w = D.σ w) (hw' : ∀ x ∉ A, w ≠ D.a x ∧ w ≠ D.c x)
    {z : ℝ × ℝ} (h1 : z ∈ D.edge A v) (h2 : z ∈ D.edge A w) :
    (w = D.next A v ∧ z = D.r w) ∨ (v = D.next A w ∧ z = D.r v) := by
  unfold edge at h1 h2
  rw [hw] at h2 ⊢
  have hz : z ∈ D.hull x := by
    rcases hv with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rw [h] at h1
    exacts [D.seg_hull (D.a_mem x) (D.d_mem x) h1, D.seg_hull (D.c_mem x) (D.b_mem x) h1]
  have hc := D.cross x
  rcases D.clean x w (hw' x hx).1 (hw' x hx).2 z hz h2 with rfl | rfl | rfl | rfl
  · have e := (D.vertex_mem h2).resolve_left (hw' x hx).1
    rcases hv with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rw [h] at h1
    · exact Or.inr ⟨e.symm, rfl⟩
    · exact absurd h1 hc.a_not_mem
  · have e := (D.vertex_mem h2).resolve_right fun e => (hw' x hx).1 (D.σ.injective e)
    rcases hv with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rw [h] at h1
    · exact absurd h1 hc.b_not_mem
    · exact Or.inl ⟨e.trans h.symm, by rw [e]⟩
  · have e := (D.vertex_mem h2).resolve_left (hw' x hx).2
    rcases hv with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rw [h] at h1
    · exact absurd h1 hc.c_not_mem
    · exact Or.inr ⟨e.symm, rfl⟩
  · have e := (D.vertex_mem h2).resolve_right fun e => (hw' x hx).2 (D.σ.injective e)
    rcases hv with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rw [h] at h1
    · exact Or.inl ⟨e.trans h.symm, by rw [e]⟩
    · exact absurd h1 hc.d_not_mem

/-- **Two edges of the smoothed diagram meet only in a common vertex, or at a crossing that is kept.** -/
theorem meet_next {v w : V} (hvw : v ≠ w)
    (hp : ∀ x ∈ A, ¬ (v = D.a x ∧ w = D.c x) ∧ ¬ (v = D.c x ∧ w = D.a x)) {z : ℝ × ℝ}
    (h1 : z ∈ D.edge A v) (h2 : z ∈ D.edge A w) :
    (w = D.next A v ∧ z = D.r w) ∨ (v = D.next A w ∧ z = D.r v) := by
  rcases D.next_cases A v with ⟨hv, hv'⟩ | ⟨x, hx, hv⟩ <;> rcases D.next_cases A w with ⟨hw, hw'⟩ | ⟨y, hy, hw⟩
  · unfold edge at h1 h2
    rw [hv] at h1 ⊢; rw [hw] at h2 ⊢
    refine D.meet v w hvw (fun x => ?_) z h1 h2
    by_cases hx : x ∈ A
    · exact hp x hx
    · exact ⟨fun h => (hv' x hx).1 h.1, fun h => (hv' x hx).2 h.1⟩
  · exact (meet_smooth hy hw hv hv' h2 h1).symm
  · exact meet_smooth hx hv hw hw' h1 h2
  · exfalso
    unfold edge at h1 h2
    have m1 : z ∈ D.hull x := by
      rcases hv with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rw [h] at h1
      exacts [D.seg_hull (D.a_mem x) (D.d_mem x) h1, D.seg_hull (D.c_mem x) (D.b_mem x) h1]
    have m2 : z ∈ D.hull y := by
      rcases hw with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rw [h] at h2
      exacts [D.seg_hull (D.a_mem y) (D.d_mem y) h2, D.seg_hull (D.c_mem y) (D.b_mem y) h2]
    obtain rfl := D.eq_of_hull m1 m2
    rcases hv with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rcases hw with ⟨rfl, h'⟩ | ⟨rfl, h'⟩ <;> rw [h] at h1 <;> rw [h'] at h2
    · exact hvw rfl
    · exact (D.cross x).disjoint h1 h2
    · exact (D.cross x).disjoint h2 h1
    · exact hvw rfl

lemma meet_imp {p q a b : ℝ × ℝ} (h : Meet p q a b) : ∃ z, z ∈ segment ℝ p q ∧ z ∈ segment ℝ a b := by
  obtain ⟨s, t, s', t', h1, h2, h3, h4, h5, h6, h7⟩ := h
  refine ⟨(s + t)⁻¹ • (s • p + t • q), ⟨(s + t)⁻¹ * s, (s + t)⁻¹ * t, by positivity, by positivity, ?_, ?_⟩,
    ⟨(s + t)⁻¹ * s', (s + t)⁻¹ * t', by positivity, by positivity, ?_, ?_⟩⟩
  · rw [← mul_add, inv_mul_cancel₀ h6.ne']
  · module
  · rw [← mul_add, ← h5, inv_mul_cancel₀ h6.ne']
  · rw [h7]; module

/-- **Different components of a diagram cross an even number of times.** -/
theorem evenCrossings : EvenCrossings D.next D.a D.c := by
  intro A x hx hs
  by_contra hne
  push_neg at hne
  set C : Finset V := Finset.univ.filter fun v => (D.next A).SameCycle (D.a x) v
  set E : Finset V := Finset.univ.filter fun v => (D.next A).SameCycle (D.c x) v
  have hC : ∀ v, D.next A v ∈ C ↔ v ∈ C := fun v => by simp [C]
  have hE : ∀ v, D.next A v ∈ E ↔ v ∈ E := fun v => by simp [E]
  have h0 := sum_bit D.r (D.next A) C E hC hE
  have hd : ∀ {v}, v ∈ C → v ∈ E → False := fun {v} h1 h2 => by
    simp only [C, E, Finset.mem_filter, Finset.mem_univ, true_and] at h1 h2
    exact hs (h1.trans h2.symm)
  have key : ∀ u ∈ C, ∀ w ∈ E, bit (D.r u) (D.r (D.next A u)) (D.r w) (D.r (D.next A w)) =
      if u = D.a x ∧ w = D.c x then 1 else 0 := by
    intro u hu w hw
    by_cases h : ∃ y ∈ A, (u = D.a y ∧ w = D.c y) ∨ (u = D.c y ∧ w = D.a y)
    · obtain ⟨y, hy, h⟩ := h
      simp only [C, E, Finset.mem_filter, Finset.mem_univ, true_and] at hu hw
      have hyx : y = x := by
        by_contra hyx
        have := hne y hy hyx
        rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        exacts [this.1 hu hw, this.2 hu hw]
      subst hyx
      rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rw [if_pos ⟨rfl, rfl⟩, next_a hy, next_c hy]
        exact bit_of_cross (D.cross y).toCross
      · exact absurd hu hs
    · push_neg at h
      rw [if_neg fun h' => (h x hx).1 h'.1 h'.2]
      refine bit_of_not_meet fun hm => ?_
      obtain ⟨z, h1, h2⟩ := meet_imp hm
      rcases meet_next (A := A) (v := u) (w := w) (fun e => hd hu (e ▸ hw))
        (fun y hy => ⟨fun h' => (h y hy).1 h'.1 h'.2, fun h' => (h y hy).2 h'.1 h'.2⟩) h1 h2 with ⟨e, -⟩ | ⟨e, -⟩
      · exact hd ((hC u).2 hu) (e ▸ hw)
      · exact hd hu (by rw [e]; exact (hE w).2 hw)
  rw [Finset.sum_congr rfl fun u hu => Finset.sum_congr rfl fun w hw => key u hu w hw,
    Finset.sum_eq_single (D.a x), Finset.sum_eq_single (D.c x)] at h0
  · simp at h0
  · intro w _ hw; rw [if_neg fun h => hw h.2]
  · intro h; exact absurd (Finset.mem_filter.2 ⟨Finset.mem_univ _, Equiv.Perm.SameCycle.refl _ _⟩) h
  · intro u _ hu; exact Finset.sum_eq_zero fun w _ => by rw [if_neg fun h => hu h.1]
  · intro h; exact absurd (Finset.mem_filter.2 ⟨Finset.mem_univ _, Equiv.Perm.SameCycle.refl _ _⟩) h

end Shadow

end QOU.MathlibExt.PL
