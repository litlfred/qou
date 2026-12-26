/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Angles on a triangulated oriented surface

A finite semi-simplicial triangulation of an oriented surface, possibly with boundary, is a set `F` of
faces with an involution `glue` on the set `F × ZMod 3` of sides. The side `(f, i)` of the face `f` is
the one opposite the corner `(f, i)`, and it runs from the corner `i + 1` to the corner `i + 2` in the
orientation of `f`. The sides `s` and `glue s` are the two sides of one edge of the surface; `glue s = s`
means that the edge is on the boundary. The identification reverses the orientation of the edge.

For angles `a : F × ZMod 3 → R` with sum `P` in every face (`P = π` in the geometric case), the dihedral
angle of an edge is the sum of the angles opposite to it (one angle on the boundary, two inside).

* `coneAngle_eq` and `boundaryAngle_eq` (Rivin 2003, Lemma 1.2): the cone angle at an interior vertex is
  the sum of the exterior dihedral angles `P - δ` of the edges at the vertex. At a boundary vertex the
  same sum exceeds the boundary angle by `P`.
* `exists_potential`: a function on the sides whose sum over every closed gallery of faces is zero is a
  difference of values of a function on the faces.
-/

set_option autoImplicit false

namespace MathlibExt.AngleStructure

open Finset

/-- A triangulated oriented surface: a set `F` of faces and an involution on the sides. -/
structure Triangulation (F : Type*) where
  /-- The other side of the same edge; a side of a boundary edge is fixed. -/
  glue : F × ZMod 3 → F × ZMod 3
  glue_glue : ∀ s, glue (glue s) = s

namespace Triangulation

variable {F : Type*} (T : Triangulation F)

/-- A side of a boundary edge. -/
def IsBoundary (s : F × ZMod 3) : Prop := T.glue s = s

/-- The corner that follows `c = (f, i)` around its vertex, across the side `(f, i + 1)`. -/
def next (c : F × ZMod 3) : F × ZMod 3 :=
  ((T.glue (c.1, c.2 + 1)).1, (T.glue (c.1, c.2 + 1)).2 + 1)

variable {R : Type*} [AddCommGroup R]

/-- `δ` is the dihedral angle function of the angles `a`: on a boundary edge the opposite angle, and on
an interior edge the sum of the two opposite angles. -/
structure IsDihedral (a δ : F × ZMod 3 → R) : Prop where
  boundary : ∀ s, T.IsBoundary s → δ s = a s
  interior : ∀ s, ¬ T.IsBoundary s → δ s = a s + a (T.glue s)

omit [AddCommGroup R] in
theorem sum_face [AddCommMonoid R] (a : F × ZMod 3 → R) (f : F) (i : ZMod 3) :
    a (f, i) + a (f, i + 1) + a (f, i + 2) = ∑ j, a (f, j) := by
  rw [show ∑ j : ZMod 3, a (f, j) = a (f, 0) + a (f, 1) + a (f, 2) from Fin.sum_univ_three _]
  have h : ∀ i : ZMod 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
  rcases h i with rfl | rfl | rfl
  · rw [zero_add, zero_add]
  · rw [show (1 + 1 : ZMod 3) = 2 from rfl, show (1 + 2 : ZMod 3) = 0 from rfl]; abel
  · rw [show (2 + 1 : ZMod 3) = 0 from rfl, show (2 + 2 : ZMod 3) = 1 from rfl]; abel

/-- The exterior dihedral angle of the edge between two consecutive corners at a vertex. -/
theorem exterior_eq {a δ : F × ZMod 3 → R} (h : T.IsDihedral a δ) (P : R) (c : F × ZMod 3)
    (hc : ¬ T.IsBoundary (c.1, c.2 + 1)) :
    P - δ (c.1, c.2 + 1) = P - a (c.1, c.2 + 1) - a ((T.next c).1, (T.next c).2 + 2) := by
  have h1 : ((T.next c).1, (T.next c).2 + 2) = T.glue (c.1, c.2 + 1) := by
    refine Prod.ext rfl ?_
    change (T.glue (c.1, c.2 + 1)).2 + 1 + 2 = (T.glue (c.1, c.2 + 1)).2
    rw [add_assoc, show (1 + 2 : ZMod 3) = 0 from rfl, add_zero]
  rw [h1, h.interior _ hc]
  abel

/-- **Rivin 2003, Lemma 1.2, for an interior vertex.** Let `c 0, …, c (n - 1)` be the corners at an
interior vertex in cyclic order. The cone angle `∑ a (c k)` is the sum of the exterior dihedral angles
`P - δ` over the edges at the vertex (an edge with both ends at the vertex occurs twice). -/
theorem coneAngle_eq {a δ : F × ZMod 3 → R} (h : T.IsDihedral a δ) {P : R}
    (hP : ∀ f, ∑ j, a (f, j) = P) {n : ℕ} (c : ℕ → F × ZMod 3)
    (hnext : ∀ k < n, c (k + 1) = T.next (c k))
    (hint : ∀ k < n, ¬ T.IsBoundary ((c k).1, (c k).2 + 1)) (hclosed : c n = c 0) :
    ∑ k ∈ range n, a (c k) = ∑ k ∈ range n, (P - δ ((c k).1, (c k).2 + 1)) := by
  have h1 : ∀ k ∈ range n, P - δ ((c k).1, (c k).2 + 1)
      = a (c k) + (a ((c k).1, (c k).2 + 2) - a ((c (k + 1)).1, (c (k + 1)).2 + 2)) := fun k hk => by
    have hk' := mem_range.mp hk
    rw [T.exterior_eq h P _ (hint k hk'), hnext k hk', ← hP (c k).1, ← sum_face a (c k).1 (c k).2]
    abel
  rw [sum_congr rfl h1, sum_add_distrib, sum_range_sub' (fun k => a ((c k).1, (c k).2 + 2)) n,
    hclosed, sub_self, add_zero]

/-- **Rivin 2003, Lemma 1.2, for a boundary vertex.** Let `c 0, …, c n` be the corners at a boundary
vertex, from one boundary edge to the other. The boundary angle `∑ a (c k)` is the sum of the exterior
dihedral angles of the `n + 2` edges at the vertex, less `P`. -/
theorem boundaryAngle_eq {a δ : F × ZMod 3 → R} (h : T.IsDihedral a δ) {P : R}
    (hP : ∀ f, ∑ j, a (f, j) = P) {n : ℕ} (c : ℕ → F × ZMod 3)
    (hnext : ∀ k < n, c (k + 1) = T.next (c k))
    (hint : ∀ k < n, ¬ T.IsBoundary ((c k).1, (c k).2 + 1))
    (hfirst : T.IsBoundary ((c 0).1, (c 0).2 + 2)) (hlast : T.IsBoundary ((c n).1, (c n).2 + 1)) :
    ∑ k ∈ range (n + 1), a (c k) = (P - δ ((c 0).1, (c 0).2 + 2))
      + ∑ k ∈ range (n + 1), (P - δ ((c k).1, (c k).2 + 1)) - P := by
  have h1 : ∀ k ∈ range n, P - δ ((c k).1, (c k).2 + 1)
      = a (c k) + (a ((c k).1, (c k).2 + 2) - a ((c (k + 1)).1, (c (k + 1)).2 + 2)) := fun k hk => by
    have hk' := mem_range.mp hk
    rw [T.exterior_eq h P _ (hint k hk'), hnext k hk', ← hP (c k).1, ← sum_face a (c k).1 (c k).2]
    abel
  rw [sum_range_succ, sum_range_succ, sum_congr rfl h1, sum_add_distrib,
    sum_range_sub' (fun k => a ((c k).1, (c k).2 + 2)) n, h.boundary _ hfirst, h.boundary _ hlast,
    ← hP (c n).1, ← sum_face a (c n).1 (c n).2]
  abel

/-- **Rivin 2003, Lemma 1.2.** The cone angle at an interior vertex is the sum of the exterior dihedral
angles at the edges incident to the vertex; at a boundary vertex the boundary angle is the sum of the
exterior dihedral angles, less `P`, where `P = π` for the angles of Euclidean triangles.

Cited result: arxiv-math-9907032v1#lemma:1.2 -/
theorem rivin_lemma_1_2 {a δ : F × ZMod 3 → R} (h : T.IsDihedral a δ) {P : R}
    (hP : ∀ f, ∑ j, a (f, j) = P) {n : ℕ} (c : ℕ → F × ZMod 3)
    (hnext : ∀ k < n, c (k + 1) = T.next (c k))
    (hint : ∀ k < n, ¬ T.IsBoundary ((c k).1, (c k).2 + 1)) :
    (c n = c 0 →
      ∑ k ∈ range n, a (c k) = ∑ k ∈ range n, (P - δ ((c k).1, (c k).2 + 1))) ∧
    (T.IsBoundary ((c 0).1, (c 0).2 + 2) → T.IsBoundary ((c n).1, (c n).2 + 1) →
      ∑ k ∈ range (n + 1), a (c k) = (P - δ ((c 0).1, (c 0).2 + 2))
        + ∑ k ∈ range (n + 1), (P - δ ((c k).1, (c k).2 + 1)) - P) :=
  ⟨T.coneAngle_eq h hP c hnext hint, T.boundaryAngle_eq h hP c hnext hint⟩

/-! ## Galleries -/

/-- `l` is a gallery from the face `f` to the face `g`: the sides through which the path leaves the
successive faces. -/
def IsGallery : F → List (F × ZMod 3) → F → Prop
  | f, [], g => f = g
  | f, s :: l, g => s.1 = f ∧ IsGallery (T.glue s).1 l g

theorem IsGallery.append {T : Triangulation F} {f g k : F} {l m : List (F × ZMod 3)}
    (h1 : T.IsGallery f l g) (h2 : T.IsGallery g m k) : T.IsGallery f (l ++ m) k := by
  induction l generalizing f with
  | nil => cases h1; exact h2
  | cons s l ih => exact ⟨h1.1, ih h1.2⟩

theorem IsGallery.reverse {T : Triangulation F} {f g : F} {l : List (F × ZMod 3)}
    (h : T.IsGallery f l g) : T.IsGallery g (l.reverse.map T.glue) f := by
  induction l generalizing f with
  | nil => exact h.symm
  | cons s l ih =>
    rw [List.reverse_cons, List.map_append]
    refine (ih h.2).append ⟨rfl, ?_⟩
    rw [T.glue_glue]
    exact h.1

/-- Two faces are connected when there is a gallery between them. -/
def Connected (f g : F) : Prop := ∃ l, T.IsGallery f l g

/-- The surface is connected. -/
def IsConnected : Prop := ∀ f g, T.Connected f g

/-- The sum of `u s - u (glue s)` along a gallery. -/
def along (u : F × ZMod 3 → R) (l : List (F × ZMod 3)) : R := (l.map fun s => u s - u (T.glue s)).sum

theorem along_append (u : F × ZMod 3 → R) (l m : List (F × ZMod 3)) :
    T.along u (l ++ m) = T.along u l + T.along u m := by
  simp [along]

theorem along_reverse (u : F × ZMod 3 → R) (l : List (F × ZMod 3)) :
    T.along u (l.reverse.map T.glue) = -T.along u l := by
  induction l with
  | nil => simp [along]
  | cons s l ih =>
    rw [List.reverse_cons, List.map_append, along_append, ih]
    simp only [along, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, T.glue_glue]
    abel

/-- If the sum of `u s - u (glue s)` over every closed gallery is zero, then after adding a constant on
every face `u` has the same value on the two sides of every edge. -/
theorem exists_potential {u : F × ZMod 3 → R}
    (h : ∀ f l, T.IsGallery f l f → T.along u l = 0) :
    ∃ p : F → R, ∀ s, u s + p s.1 = u (T.glue s) + p (T.glue s).1 := by
  let S : Setoid F := ⟨T.Connected, fun f => ⟨[], rfl⟩, fun ⟨l, hl⟩ => ⟨_, hl.reverse⟩,
    fun ⟨l, hl⟩ ⟨m, hm⟩ => ⟨_, hl.append hm⟩⟩
  choose rep hrep using fun q : Quotient S => q.exists_rep
  have hconn : ∀ f, T.Connected (rep (Quotient.mk S f)) f := fun f => Quotient.exact (hrep _)
  choose l hl using hconn
  refine ⟨fun f => T.along u (l f), fun s => ?_⟩
  have hq : Quotient.mk S s.1 = Quotient.mk S (T.glue s).1 := Quotient.sound ⟨[s], rfl, rfl⟩
  have h1 : T.IsGallery (rep (Quotient.mk S s.1)) (l s.1 ++ ([s] ++
      (l (T.glue s).1).reverse.map T.glue)) (rep (Quotient.mk S s.1)) := by
    refine (hl s.1).append (IsGallery.append (g := (T.glue s).1) ⟨rfl, rfl⟩ ?_)
    rw [hq]
    exact (hl (T.glue s).1).reverse
  have h2 := h _ _ h1
  rw [along_append, along_append, along_reverse] at h2
  simp only [along, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at h2 ⊢
  rw [← sub_eq_zero, ← h2]
  abel

end Triangulation

end MathlibExt.AngleStructure
