/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import MathlibExt.Rado.Cutting

/-!
# Paths and cycles of arcs in the plane

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S6 (chains).

An edge system is a family of parametrised arcs `p e : [0, 1] → Plane` such that two different
edges meet only at ends. A directed edge is an edge with a direction. A path is a list of directed
edges, each starting where the last ended, that never comes back to a point it has left; a cycle
is a directed edge followed by a path back to its start. The union of a path is an arc, and the
union of a cycle is a Jordan curve. A path can be glued to another, reversed, or split; a cycle
can be rotated.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

/-- An edge system: each edge an arc, and two edges meet only at ends. -/
structure Sys : Prop where
  cont : ∀ e, ContinuousOn (p e) I
  inj : ∀ e, InjOn (p e) I
  meet : ∀ e e', e ≠ e' → ∀ z ∈ p e '' I, z ∈ p e' '' I → z = p e 0 ∨ z = p e 1

/-- The start of a directed edge. -/
def src (d : E × Bool) : Plane := if d.2 then p d.1 0 else p d.1 1

/-- The end of a directed edge. -/
def tgt (d : E × Bool) : Plane := if d.2 then p d.1 1 else p d.1 0

/-- The points of a directed edge. -/
def dset (d : E × Bool) : Set Plane := p d.1 '' I

/-- The points of a list of directed edges. -/
def pset : List (E × Bool) → Set Plane
  | [] => ∅
  | d :: r => dset p d ∪ pset r

/-- A path from `a` to `b`. -/
def IsPath : List (E × Bool) → Plane → Plane → Prop
  | [], _, _ => False
  | [d], a, b => src p d = a ∧ tgt p d = b
  | d :: d' :: r, a, b => src p d = a ∧ IsPath (d' :: r) (tgt p d) b ∧
      a ∉ pset p (d' :: r) ∧ d.1 ∉ (d' :: r).map Prod.fst

/-- A cycle: a directed edge followed by a path back to its start. -/
def IsCycle : List (E × Bool) → Prop
  | [] => False
  | d :: r => IsPath p r (tgt p d) (src p d) ∧ d.1 ∉ r.map Prod.fst

/-- The reversed direction. -/
def flip (d : E × Bool) : E × Bool := (d.1, !d.2)

/-- The reversed list. -/
def rev (ds : List (E × Bool)) : List (E × Bool) := (ds.map flip).reverse

variable {p}

@[simp] theorem pset_nil : pset p [] = ∅ := rfl

@[simp] theorem pset_cons (d : E × Bool) (r : List (E × Bool)) :
    pset p (d :: r) = dset p d ∪ pset p r := rfl

theorem pset_append (ds es : List (E × Bool)) :
    pset p (ds ++ es) = pset p ds ∪ pset p es := by
  induction ds with
  | nil => simp
  | cons d r ih => simp [ih, union_assoc]

theorem mem_pset {ds : List (E × Bool)} {z : Plane} :
    z ∈ pset p ds ↔ ∃ d ∈ ds, z ∈ dset p d := by
  induction ds with
  | nil => simp
  | cons d r ih => simp [ih]

@[simp] theorem dset_flip (d : E × Bool) : dset p (flip d) = dset p d := rfl

@[simp] theorem src_flip (d : E × Bool) : src p (flip d) = tgt p d := by
  cases d with | mk e b => cases b <;> rfl

@[simp] theorem tgt_flip (d : E × Bool) : tgt p (flip d) = src p d := by
  cases d with | mk e b => cases b <;> rfl

@[simp] theorem fst_flip (d : E × Bool) : (flip d).1 = d.1 := rfl

theorem pset_rev (ds : List (E × Bool)) : pset p (rev ds) = pset p ds := by
  induction ds with
  | nil => rfl
  | cons d r ih =>
    simp only [rev, List.map_cons, List.reverse_cons, pset_append, pset_cons] at ih ⊢
    rw [ih]; simp [union_comm]

theorem map_fst_rev (ds : List (E × Bool)) : (rev ds).map Prod.fst = (ds.map Prod.fst).reverse := by
  simp [rev, List.map_reverse, Function.comp_def]

variable (hs : Sys p)
include hs

theorem dset_arc (d : E × Bool) : IsArcBetween (dset p d) (src p d) (tgt p d) := by
  obtain ⟨e, b⟩ := d
  have h : IsArcBetween (p e '' I) (p e 0) (p e 1) := ⟨p e, hs.cont e, hs.inj e, rfl, rfl, rfl⟩
  cases b
  · exact h.reverse
  · exact h

theorem src_mem (d : E × Bool) : src p d ∈ dset p d := (dset_arc hs d).left_mem

theorem tgt_mem (d : E × Bool) : tgt p d ∈ dset p d := (dset_arc hs d).right_mem

theorem meet_d {d d' : E × Bool} (h : d.1 ≠ d'.1) {z : Plane} (hz : z ∈ dset p d)
    (hz' : z ∈ dset p d') : z = src p d ∨ z = tgt p d := by
  obtain ⟨e, b⟩ := d
  rcases hs.meet e d'.1 h z hz hz' with h0 | h0 <;> cases b <;> simp [src, tgt, h0]

theorem src_ne_tgt (d : E × Bool) : src p d ≠ tgt p d := (dset_arc hs d).ne

theorem IsPath.ne_nil : ∀ {ds : List (E × Bool)} {a b : Plane}, IsPath p ds a b → ds ≠ []
  | [], _, _, h => h.elim
  | _ :: _, _, _, _ => List.cons_ne_nil _ _

theorem IsPath.arc : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    IsArcBetween (pset p ds) a b
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => by
    rw [pset_cons, pset_nil, union_empty, ← ha, ← hb]; exact dset_arc hs d
  | d :: d' :: r, a, b, ⟨ha, hr, hna, hnd⟩ => by
    rw [pset_cons]
    have h1 := dset_arc hs d
    rw [ha] at h1
    refine h1.concatenate (IsPath.arc (d' :: r) _ _ hr) fun z hz hz' => ?_
    obtain ⟨e, he, hze⟩ := mem_pset.1 hz'
    have hne : d.1 ≠ e.1 := fun h => hnd (h ▸ List.mem_map_of_mem he)
    rcases meet_d hs hne hz hze with h | h
    · exact absurd (by rw [← ha, ← h]; exact hz') hna
    · exact h

theorem IsPath.left_mem {ds : List (E × Bool)} {a b : Plane} (h : IsPath p ds a b) :
    a ∈ pset p ds := (h.arc hs).left_mem

theorem IsPath.right_mem {ds : List (E × Bool)} {a b : Plane} (h : IsPath p ds a b) :
    b ∈ pset p ds := (h.arc hs).right_mem

theorem IsPath.ne {ds : List (E × Bool)} {a b : Plane} (h : IsPath p ds a b) : a ≠ b :=
  (h.arc hs).ne

/-- Gluing two paths that meet only at the joint. -/
theorem IsPath.append : ∀ (ds es : List (E × Bool)) (a b c : Plane), IsPath p ds a b →
    IsPath p es b c → (∀ z ∈ pset p ds, z ∈ pset p es → z = b) →
    (∀ e ∈ ds.map Prod.fst, e ∉ es.map Prod.fst) → IsPath p (ds ++ es) a c
  | [], _, _, _, _, h, _, _, _ => h.elim
  | [d], es, a, b, c, ⟨ha, hb⟩, hes, hmeet, hdisj => by
    obtain ⟨e, es', rfl⟩ := List.exists_cons_of_ne_nil (hes.ne_nil hs)
    refine ⟨ha, hb ▸ hes, fun hmem => ?_, hdisj _ (by simp)⟩
    have := hmeet a (by rw [← ha]; simp [src_mem hs]) hmem
    exact (IsPath.ne hs (show IsPath p [d] a b from ⟨ha, hb⟩)) this
  | d :: d' :: r, es, a, b, c, ⟨ha, hr, hna, hnd⟩, hes, hmeet, hdisj => by
    have ih := IsPath.append (d' :: r) es _ b c hr hes
      (fun z hz hz' => hmeet z (Or.inr hz) hz') fun e he => hdisj e (List.mem_cons_of_mem _ he)
    refine ⟨ha, ih, fun hmem => ?_, ?_⟩
    · have hmem' : a ∈ pset p (d' :: r) ∪ pset p es := by rw [← pset_append]; exact hmem
      rcases hmem' with h | h
      · exact hna h
      · have := hmeet a (by rw [← ha]; exact Or.inl (src_mem hs d)) h
        exact IsPath.ne hs (show IsPath p (d :: d' :: r) a b from ⟨ha, hr, hna, hnd⟩) this
    · have : d.1 ∉ ((d' :: r) ++ es).map Prod.fst := by
        rw [List.map_append]; simp only [List.mem_append, not_or]
        exact ⟨hnd, hdisj _ (by simp)⟩
      exact this

/-- Reversing a path. -/
theorem IsPath.rev : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    IsPath p (Chain.rev ds) b a
  | [], _, _, h => h.elim
  | [d], a, b, ⟨ha, hb⟩ => ⟨by simp [hb], by simp [ha]⟩
  | d :: d' :: r, a, b, ⟨ha, hr, hna, hnd⟩ => by
    have ih := IsPath.rev (d' :: r) _ _ hr
    have h1 : Chain.rev (d :: d' :: r) = Chain.rev (d' :: r) ++ [flip d] := by
      simp [Chain.rev]
    rw [h1]
    refine IsPath.append hs _ _ b (tgt p d) a ih ⟨by simp, by simp [ha]⟩ ?_ ?_
    · intro z hz hz'
      rw [pset_rev] at hz
      simp only [pset_cons, dset_flip, pset_nil, union_empty] at hz'
      obtain ⟨e, he, hze⟩ := mem_pset.1 hz
      have hne : d.1 ≠ e.1 := fun h => hnd (h ▸ List.mem_map_of_mem he)
      rcases meet_d hs hne hz' hze with h | h
      · exact absurd (by rw [← ha, ← h]; exact hz) hna
      · exact h
    · intro e he he'
      rw [map_fst_rev, List.mem_reverse] at he
      simp only [List.map_cons, List.map_nil, fst_flip, List.mem_singleton] at he'
      exact hnd (he' ▸ he)

/-- Splitting a path. -/
theorem IsPath.split : ∀ (ds es : List (E × Bool)) (a c : Plane), ds ≠ [] → es ≠ [] →
    IsPath p (ds ++ es) a c → ∃ b, IsPath p ds a b ∧ IsPath p es b c ∧
      (∀ z ∈ pset p ds, z ∈ pset p es → z = b) ∧ (∀ e ∈ ds.map Prod.fst, e ∉ es.map Prod.fst)
  | [], _, _, _, h, _, _ => absurd rfl h
  | [d], es, a, c, _, hes, h => by
    obtain ⟨e, es', rfl⟩ := List.exists_cons_of_ne_nil hes
    obtain ⟨ha, hr, hna, hnd⟩ := h
    refine ⟨tgt p d, ⟨ha, rfl⟩, hr, fun z hz hz' => ?_, by simpa using hnd⟩
    simp only [pset_cons, pset_nil, union_empty] at hz
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
    have hne : d.1 ≠ f.1 := fun h => hnd (h ▸ List.mem_map_of_mem hf)
    rcases meet_d hs hne hz hzf with h | h
    · exact absurd (by rw [← ha, ← h]; exact hz') hna
    · exact h
  | d :: d' :: r, es, a, c, _, hes, h => by
    obtain ⟨ha, hr, hna, hnd⟩ := h
    obtain ⟨b, h1, h2, hm, hd⟩ := IsPath.split (d' :: r) es _ c (List.cons_ne_nil _ _) hes hr
    have hna' : a ∉ pset p (d' :: r) ∪ pset p es := by rw [← pset_append]; exact hna
    have hnd' : d.1 ∉ (d' :: r).map Prod.fst ++ es.map Prod.fst := by
      rw [← List.map_append]; exact hnd
    simp only [mem_union, List.mem_append, not_or] at hna' hnd'
    refine ⟨b, ⟨ha, h1, hna'.1, hnd'.1⟩, h2, fun z hz hz' => ?_, ?_⟩
    · rcases hz with hz | hz
      · obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
        have hne : d.1 ≠ f.1 := fun h => hnd'.2 (by rw [h]; exact List.mem_map_of_mem hf)
        rcases meet_d hs hne hz hzf with h | h
        · exact absurd (by rw [← ha, ← h]; exact hz') hna'.2
        · exact hm z (h ▸ h1.left_mem hs) hz'
      · exact hm z hz hz'
    · intro e he
      rcases List.mem_cons.1 he with rfl | he
      · exact hnd'.2
      · exact hd e he

/-- The union of a cycle is a Jordan curve. -/
theorem IsCycle.jordan {ds : List (E × Bool)} (h : IsCycle p ds) : IsJordanCurve (pset p ds) := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    obtain ⟨hr, hd⟩ := h
    rw [pset_cons]
    refine isJordanCurve_union (dset_arc hs d) (hr.arc hs).reverse fun z hz hz' => ?_
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
    exact meet_d hs (fun h => hd (by rw [h]; exact List.mem_map_of_mem hf)) hz hzf

/-- Rotating a cycle by one. -/
theorem IsCycle.rotate_one {d : E × Bool} {r : List (E × Bool)} (h : IsCycle p (d :: r)) :
    IsCycle p (r ++ [d]) := by
  obtain ⟨hr, hd⟩ := h
  obtain ⟨d', r', rfl⟩ := List.exists_cons_of_ne_nil (hr.ne_nil hs)
  have hd1 : d.1 ≠ d'.1 := fun h => hd (by rw [List.map_cons, h]; exact List.mem_cons_self)
  have hd2 : d.1 ∉ r'.map Prod.fst := fun h => hd (by
    rw [List.map_cons]; exact List.mem_cons_of_mem _ h)
  rcases r' with _ | ⟨d'', r''⟩
  · obtain ⟨h1, h2⟩ := hr
    refine ⟨⟨h2.symm, h1.symm⟩, ?_⟩
    simpa [eq_comm] using hd1
  · obtain ⟨h1, h2, h3, h4⟩ := hr
    refine ⟨?_, ?_⟩
    · refine IsPath.append hs (d'' :: r'') [d] _ (src p d) _ h2 ⟨rfl, h1.symm⟩ ?_ ?_
      · intro z hz hz'
        simp only [pset_cons, pset_nil, union_empty] at hz'
        obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz
        have hne : d.1 ≠ f.1 := fun h => hd2 (h ▸ List.mem_map_of_mem hf)
        rcases meet_d hs hne hz' hzf with h | h
        · exact h
        · exact absurd (by rw [← h]; exact hz) h3
      · intro e he he'
        simp only [List.map_cons, List.map_nil, List.mem_singleton] at he'
        exact hd2 (he' ▸ he)
    · intro h
      have h' : d'.1 ∈ ((d'' :: r'') ++ [d]).map Prod.fst := h
      rw [List.map_append, List.mem_append] at h'
      rcases h' with h' | h'
      · exact h4 h'
      · simp only [List.map_cons, List.map_nil, List.mem_singleton] at h'; exact hd1 h'.symm

end Chain

end MathlibExt.Rado
