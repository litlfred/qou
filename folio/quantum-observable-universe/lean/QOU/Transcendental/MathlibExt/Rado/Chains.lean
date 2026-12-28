/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cutting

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

theorem IsPath.src_head {x : E × Bool} {r : List (E × Bool)} {a b : Plane}
    (h : IsPath p (x :: r) a b) : src p x = a := by
  cases r with
  | nil => exact h.1
  | cons _ _ => exact h.1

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

theorem IsCycle.rotate (ds : List (E × Bool)) (h : IsCycle p ds) : ∀ n, IsCycle p (ds.rotate n)
  | 0 => by simpa using h
  | n + 1 => by
    have ih := IsCycle.rotate ds h n
    rw [← List.rotate_rotate]
    cases hds : ds.rotate n with
    | nil => rw [hds] at ih; exact ih.elim
    | cons d r =>
      rw [hds] at ih
      rw [List.rotate_cons_succ, List.rotate_zero]
      exact ih.rotate_one hs

theorem pset_rotate (ds : List (E × Bool)) (n : ℕ) : pset p (ds.rotate n) = pset p ds := by
  ext z; simp [mem_pset, List.mem_rotate]

/-- A cycle can be rotated to start at any of its vertices. -/
theorem IsCycle.exists_rotate {ds : List (E × Bool)} (h : IsCycle p ds) {v : Plane}
    (hv : v ∈ ds.map (src p)) : ∃ d r, IsCycle p (d :: r) ∧ src p d = v ∧
      pset p (d :: r) = pset p ds ∧ ∀ e, e ∈ (d :: r).map Prod.fst ↔ e ∈ ds.map Prod.fst := by
  obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hv
  rw [List.length_map] at hi
  have hc := h.rotate hs ds i
  have hlen : 0 < (ds.rotate i).length := by rw [List.length_rotate]; omega
  obtain ⟨d, r, hdr⟩ := List.exists_cons_of_ne_nil (List.ne_nil_of_length_pos hlen)
  have hd : d = ds[i] := by
    have := List.getElem_rotate ds i 0 hlen
    simp only [hdr, List.getElem_cons_zero, zero_add, Nat.mod_eq_of_lt hi] at this
    exact this
  refine ⟨d, r, hdr ▸ hc, by simp [hd], by rw [← hdr, pset_rotate hs], fun e => ?_⟩
  rw [← hdr, List.map_rotate, List.mem_rotate]

/-- In a path every end of an edge is a vertex of the path or its final end. -/
theorem IsPath.tgt_mem : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    ∀ x ∈ ds, tgt p x ∈ ds.map (src p) ∨ tgt p x = b
  | [], _, _, h => h.elim
  | [d], a, b, ⟨_, hb⟩ => by simp [hb]
  | d :: d' :: r, a, b, ⟨_, hr, _, _⟩ => by
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hx
    · left; rw [List.map_cons, List.map_cons]
      exact List.mem_cons_of_mem _ (by rw [hr.src_head]; exact List.mem_cons_self)
    · rcases IsPath.tgt_mem (d' :: r) _ b hr x hx with h | h
      · left; exact List.mem_cons_of_mem _ h
      · right; exact h

theorem IsCycle.tgt_mem {ds : List (E × Bool)} (h : IsCycle p ds) :
    ∀ x ∈ ds, tgt p x ∈ ds.map (src p) := by
  cases ds with
  | nil => exact h.elim
  | cons d r =>
    obtain ⟨hr, -⟩ := h
    intro x hx
    rcases List.mem_cons.1 hx with rfl | hx
    · obtain ⟨y, r', rfl⟩ := List.exists_cons_of_ne_nil (hr.ne_nil hs)
      rw [List.map_cons, List.map_cons]
      exact List.mem_cons_of_mem _ (by rw [hr.src_head]; exact List.mem_cons_self)
    · rcases hr.tgt_mem hs r _ _ x hx with h | h
      · exact List.mem_cons_of_mem _ h
      · simp [h]

/-- A point that ends some edge and lies on a cycle is a vertex of the cycle. -/
theorem IsCycle.mem_src {ds : List (E × Bool)} (h : IsCycle p ds) {v : Plane}
    (hv : ∃ e, v = p e 0 ∨ v = p e 1) (hvC : v ∈ pset p ds) : v ∈ ds.map (src p) := by
  obtain ⟨x, hx, hvx⟩ := mem_pset.1 hvC
  obtain ⟨e, he⟩ := hv
  have hend : v = src p x ∨ v = tgt p x := by
    by_cases hex : x.1 = e
    · obtain ⟨e', b⟩ := x
      simp only at hex; subst hex
      rcases he with rfl | rfl <;> cases b <;> simp [src, tgt]
    · have hv' : v ∈ dset p (e, true) := by
        rcases he with rfl | rfl
        · exact ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩
        · exact ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩
      exact meet_d hs hex hvx hv'
  rcases hend with rfl | rfl
  · exact List.mem_map_of_mem hx
  · exact h.tgt_mem hs x hx

theorem dset_infinite (d : E × Bool) : (dset p d).Infinite :=
  (Set.Icc_infinite (zero_lt_one' ℝ)).image (hs.inj d.1)

/-- **Cutting a cycle at two vertices.** The two paths between them form a cut pair. -/
theorem IsCycle.cutPair {d : E × Bool} {r : List (E × Bool)} (h : IsCycle p (d :: r)) {b : Plane}
    (hb : b ∈ (d :: r).map (src p)) (hab : b ≠ src p d) :
    ∃ P₁ P₂, IsPath p P₁ (src p d) b ∧ IsPath p P₂ b (src p d) ∧
      IsCutPair (pset p (d :: r)) (src p d) b (pset p P₁) (pset p P₂) ∧
      (∀ e ∈ P₁.map Prod.fst, e ∈ (d :: r).map Prod.fst) ∧
      (∀ e ∈ P₂.map Prod.fst, e ∈ (d :: r).map Prod.fst) := by
  obtain ⟨hr, hd⟩ := h
  have hb' : b ∈ r.map (src p) := by
    rcases List.mem_cons.1 hb with h | h
    · exact absurd h hab
    · exact h
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hb'
  obtain ⟨r₁, r₂, rfl⟩ := List.append_of_mem hx
  have hmeetd : ∀ z ∈ dset p d, z ∈ pset p (r₁ ++ x :: r₂) → z = src p d ∨ z = tgt p d := by
    intro z hz hz'
    obtain ⟨f, hf, hzf⟩ := mem_pset.1 hz'
    exact meet_d hs (fun h => hd (by rw [h]; exact List.mem_map_of_mem hf)) hz hzf
  have hsub : ∀ l : List (E × Bool), (∀ e ∈ l.map Prod.fst, e ∈ (r₁ ++ x :: r₂).map Prod.fst) →
      ∀ e ∈ l.map Prod.fst, e ∈ (d :: (r₁ ++ x :: r₂)).map Prod.fst :=
    fun l hl e he => List.mem_cons_of_mem _ (hl e he)
  rcases r₁ with _ | ⟨y, r₁'⟩
  · -- the first piece is the single edge `d`
    simp only [List.nil_append] at hr hmeetd hd ⊢
    have hxt := hr.src_head
    refine ⟨[d], x :: r₂, ⟨rfl, hxt.symm⟩, by rw [hxt]; exact hr, ?_, by simp, ?_⟩
    · have h1 : IsArcBetween (pset p [d]) (src p d) (src p x) := by
        rw [hxt]; simpa using dset_arc hs d
      refine ⟨h1, by rw [hxt]; exact (hr.arc hs).reverse, ?_, ?_⟩
      · simp
      · ext z
        simp only [pset_cons, pset_nil, union_empty, mem_inter_iff, mem_insert_iff,
          mem_singleton_iff]
        constructor
        · rintro ⟨hz, hz'⟩
          rcases hmeetd z hz (by simpa using hz') with h | h
          · exact Or.inl h
          · exact Or.inr (h.trans hxt.symm)
        · rintro (rfl | rfl)
          · exact ⟨src_mem hs d, by simpa using (hr.arc hs).right_mem⟩
          · exact ⟨by rw [hxt]; exact Chain.tgt_mem hs d, Or.inl (src_mem hs x)⟩
    · intro e he; exact List.mem_cons_of_mem _ (by simpa using he)
  · obtain ⟨c, h₁, h₂, hm, hdisj⟩ := IsPath.split hs (y :: r₁') (x :: r₂) _ _
      (List.cons_ne_nil _ _) (List.cons_ne_nil _ _) hr
    have hc := h₂.src_head
    subst hc
    have hdm : d.1 ∉ (y :: r₁').map Prod.fst := fun h => hd (by
      rw [List.map_append, List.mem_append]; exact Or.inl h)
    have hsd : src p d ∉ pset p (y :: r₁') := fun h =>
      hab (hm _ h (h₂.right_mem hs)).symm
    have hP₁ : IsPath p (d :: y :: r₁') (src p d) (src p x) := ⟨rfl, h₁, hsd, hdm⟩
    refine ⟨d :: y :: r₁', x :: r₂, hP₁, h₂, ⟨hP₁.arc hs, (h₂.arc hs).reverse, ?_, ?_⟩, ?_, ?_⟩
    · simp only [List.cons_append, pset_cons, pset_append, union_assoc]
    · ext z
      simp only [mem_inter_iff, mem_insert_iff, mem_singleton_iff, pset_cons]
      constructor
      · rintro ⟨hz | hz, hz'⟩
        · rcases hmeetd z hz (by rw [pset_append]; exact Or.inr hz') with h | h
          · exact Or.inl h
          · exact Or.inr (hm z (h ▸ h₁.left_mem hs) hz')
        · exact Or.inr (hm z hz hz')
      · rintro (rfl | rfl)
        · exact ⟨Or.inl (src_mem hs d), h₂.right_mem hs⟩
        · exact ⟨Or.inr (h₁.right_mem hs), h₂.left_mem hs⟩
    · intro e he
      rcases List.mem_cons.1 he with rfl | he
      · exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ (by rw [List.map_append, List.mem_append]; exact Or.inl he)
    · intro e he
      exact List.mem_cons_of_mem _ (by rw [List.map_append, List.mem_append]; exact Or.inr he)

end Chain

end MathlibExt.Rado
