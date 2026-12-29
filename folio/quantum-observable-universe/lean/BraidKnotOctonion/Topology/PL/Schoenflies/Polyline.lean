/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.AffineSimplex

set_option autoImplicit false

/-!
# Embedded polygonal arcs are 1-balls

* `pathEdges l` — the consecutive pairs of a list of points; `polyline 𝕜 l` — the union of their
  segments.
* `Embedded 𝕜 C` — two segments of the edge set `C` meet only in the hull of their common ends.
* `isBallPair_polyline` — if the vertices are distinct and the edges are embedded, then the polyline is
  a `1`-ball with boundary its two ends.
* `IsCycle C` — for each edge `(b, a)` of `C`, the other edges form a path from `a` to `b` with distinct
  vertices, at least three. It is enough to know this for one edge (`IsCycle.of_path`).
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

section Paths

variable {V : Type*}

/-- The consecutive pairs of a list. -/
def pathEdges : List V → List (V × V)
  | a :: b :: l => (a, b) :: pathEdges (b :: l)
  | _ => []

@[simp] lemma pathEdges_cons_cons (a b : V) (l : List V) :
    pathEdges (a :: b :: l) = (a, b) :: pathEdges (b :: l) := rfl

@[simp] lemma pathEdges_singleton (a : V) : pathEdges [a] = [] := rfl

lemma pathEdges_append (p : List V) (u v : V) (q : List V) :
    pathEdges (p ++ u :: v :: q) = pathEdges (p ++ [u]) ++ (u, v) :: pathEdges (v :: q) := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    rcases p with _ | ⟨b, p⟩
    · rfl
    · simp only [List.cons_append, pathEdges_cons_cons] at ih ⊢
      rw [ih]

/-- An edge of a path splits the path. -/
lemma exists_split_of_mem {l : List V} {u v : V} (h : (u, v) ∈ pathEdges l) :
    ∃ p q, l = p ++ u :: v :: q := by
  induction l with
  | nil => simp [pathEdges] at h
  | cons a l ih =>
    rcases l with _ | ⟨b, l⟩
    · simp at h
    · rw [pathEdges_cons_cons, List.mem_cons] at h
      rcases h with h | h
      · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp h
        exact ⟨[], l, rfl⟩
      · obtain ⟨p, q, hpq⟩ := ih h
        exact ⟨a :: p, q, by rw [hpq]; rfl⟩

lemma mem_of_mem_pathEdges {l : List V} {u v : V} (h : (u, v) ∈ pathEdges l) : u ∈ l ∧ v ∈ l := by
  obtain ⟨p, q, rfl⟩ := exists_split_of_mem h
  simp

variable [DecidableEq V]

/-- `C` is the edge set of a directed cycle through at least three distinct vertices, seen from each of
its edges. -/
def IsCycle (C : Finset (V × V)) : Prop :=
  ∀ a b, (b, a) ∈ C → ∃ m : List V, m ≠ [] ∧ (a :: (m ++ [b])).Nodup ∧
    C = insert (b, a) (pathEdges (a :: (m ++ [b]))).toFinset

/-- One path is enough. -/
lemma IsCycle.of_path {C : Finset (V × V)} {a b : V} {m : List V} (hm : m ≠ [])
    (hn : (a :: (m ++ [b])).Nodup) (hC : C = insert (b, a) (pathEdges (a :: (m ++ [b]))).toFinset) :
    IsCycle C := by
  intro x y hyx
  rw [hC, Finset.mem_insert, List.mem_toFinset] at hyx
  rcases hyx with h | h
  · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp h
    exact ⟨m, hm, hn, hC⟩
  · obtain ⟨p, q, hpq⟩ := exists_split_of_mem h
    -- the path from `x` through `b` and `a` to `y`
    have hperm : (x :: q ++ (p ++ [y])).Nodup := by
      have h1 : (p ++ [y] ++ x :: q).Nodup := by simpa [hpq] using hn
      exact List.nodup_append_comm.mp h1
    have hlen : 3 ≤ (p ++ y :: x :: q).length := by
      rw [← hpq]
      have := List.length_pos_iff.mpr hm
      simp only [List.length_cons, List.length_append, List.length_nil]
      omega
    refine ⟨q ++ p, fun h0 => ?_, by simpa using hperm, ?_⟩
    · obtain ⟨rfl, rfl⟩ := List.append_eq_nil_iff.mp h0
      simp at hlen
    · have hE : pathEdges (x :: (q ++ p ++ [y])) = pathEdges (x :: q) ++ (b, a) :: pathEdges (p ++ [y]) := by
        -- `x :: q` ends in `b`, and `p ++ [y]` begins with `a`
        obtain ⟨q', hq'⟩ : ∃ q', x :: q = q' ++ [b] := by
          refine ⟨(x :: q).dropLast, ?_⟩
          have h2 : (x :: q).getLast (by simp) = b := by
            have h3 : (a :: (m ++ [b])).getLast (by simp) = b := by simp
            rw [← h3]
            simp only [hpq]
            simp
          conv_lhs => rw [← List.dropLast_append_getLast (l := x :: q) (by simp), h2]
        obtain ⟨p', hp'⟩ : ∃ p', p ++ [y] = a :: p' := by
          rcases p with _ | ⟨a', p⟩
          · simp only [List.nil_append, List.cons.injEq] at hpq
            exact ⟨[], by rw [hpq.1]; rfl⟩
          · simp only [List.cons_append, List.cons.injEq] at hpq
            exact ⟨p ++ [y], by rw [hpq.1]; rfl⟩
        have e1 : x :: (q ++ p ++ [y]) = q' ++ b :: a :: p' := by
          rw [show x :: (q ++ p ++ [y]) = (x :: q) ++ (p ++ [y]) by simp, hq', hp']; simp
        rw [e1, pathEdges_append, ← hq', ← hp']
      rw [hC, hpq, pathEdges_append, hE]
      ext e
      simp only [Finset.mem_insert, List.toFinset_append, List.toFinset_cons, Finset.mem_union,
        List.mem_toFinset]
      tauto

end Paths

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

variable (𝕜) in
/-- The union of the segments of a path. -/
def polyline (l : List E) : Set E := ⋃ e ∈ pathEdges l, segment 𝕜 e.1 e.2

variable (𝕜) in
/-- Two segments of the edge set meet only in the hull of their common ends. -/
def Embedded (C : Set (E × E)) : Prop :=
  ∀ e ∈ C, ∀ e' ∈ C, segment 𝕜 e.1 e.2 ∩ segment 𝕜 e'.1 e'.2 ⊆
    convexHull 𝕜 (({e.1, e.2} : Set E) ∩ {e'.1, e'.2})

omit [IsStrictOrderedRing 𝕜] in
@[simp] lemma polyline_cons_cons (a b : E) (l : List E) :
    polyline 𝕜 (a :: b :: l) = segment 𝕜 a b ∪ polyline 𝕜 (b :: l) := by
  simp [polyline]

omit [IsStrictOrderedRing 𝕜] in
@[simp] lemma polyline_singleton (a : E) : polyline 𝕜 [a] = ∅ := by simp [polyline]

omit [IsStrictOrderedRing 𝕜] in
lemma mem_polyline {l : List E} {x : E} :
    x ∈ polyline 𝕜 l ↔ ∃ u v, (u, v) ∈ pathEdges l ∧ x ∈ segment 𝕜 u v := by
  simp [polyline]

omit [IsStrictOrderedRing 𝕜] in
/-- A segment that meets the edges of a path only in common ends, and has only the end `u` on the path,
meets the path only in `u`. -/
lemma segment_inter_polyline {u v : E} {l : List E} (hv : v ∉ l)
    (h : ∀ x y, (x, y) ∈ pathEdges l →
      segment 𝕜 u v ∩ segment 𝕜 x y ⊆ convexHull 𝕜 (({u, v} : Set E) ∩ {x, y})) :
    segment 𝕜 u v ∩ polyline 𝕜 l ⊆ {u} := by
  rintro z ⟨h1, h2⟩
  obtain ⟨x, y, hxy, hz⟩ := mem_polyline.mp h2
  obtain ⟨hx, hy⟩ := mem_of_mem_pathEdges hxy
  have h4 : (({u, v} : Set E) ∩ {x, y}) ⊆ {u} := by
    rintro w ⟨h5 | h5, h6⟩
    · exact h5
    · rw [mem_singleton_iff.mp h5] at h6
      rcases h6 with h6 | h6
      · exact absurd (h6 ▸ hx) hv
      · exact absurd ((mem_singleton_iff.mp h6) ▸ hy) hv
  have := convexHull_mono h4 (h x y hxy ⟨h1, hz⟩)
  rwa [convexHull_singleton] at this

/-- A segment between the two ends of a path meets the path only in these ends, if it meets the edges
only in common ends and the path has a vertex between its ends. -/
lemma closing_inter_polyline {a b : E} {m : List E} (hm : m ≠ []) (hn : (a :: (m ++ [b])).Nodup)
    (h : ∀ x y, (x, y) ∈ pathEdges (a :: (m ++ [b])) →
      segment 𝕜 a b ∩ segment 𝕜 x y ⊆ convexHull 𝕜 (({a, b} : Set E) ∩ {x, y})) :
    segment 𝕜 a b ∩ polyline 𝕜 (a :: (m ++ [b])) ⊆ {a, b} := by
  obtain ⟨c, m, rfl⟩ := List.exists_cons_of_ne_nil hm
  simp only [List.cons_append] at hn h ⊢
  have ha : a ∉ c :: (m ++ [b]) := (List.nodup_cons.mp hn).1
  have hcb : c ≠ b := fun h => (List.nodup_cons.mp (List.nodup_cons.mp hn).2).1 (by simp [h])
  have hac : a ≠ c := fun h => ha (by simp [h])
  rintro z ⟨h1, h2⟩
  rw [polyline_cons_cons] at h2
  rcases h2 with h2 | h2
  · have h3 := h a c (by simp) ⟨h1, h2⟩
    have h4 : (({a, b} : Set E) ∩ {a, c}) ⊆ {a} := by
      rintro w ⟨h5 | h5, h6⟩
      · exact h5
      · rw [mem_singleton_iff.mp h5] at h6
        rcases h6 with h6 | h6
        · exact h6 ▸ mem_singleton_iff.mp h5
        · exact absurd (mem_singleton_iff.mp h6).symm hcb
    have := convexHull_mono h4 h3
    rw [convexHull_singleton] at this
    exact Or.inl this
  · rw [segment_symm] at h1
    refine Or.inr (segment_inter_polyline ha (fun x y hxy => ?_) ⟨h1, h2⟩)
    rw [segment_symm, pair_comm]
    exact h x y (List.mem_cons_of_mem _ hxy)

/-- **An embedded polygonal arc is a `1`-ball** with boundary its two ends. -/
theorem isBallPair_polyline [FiniteDimensional 𝕜 E] {a b : E} {m : List E}
    (hn : (a :: (m ++ [b])).Nodup) (he : Embedded 𝕜 {e | e ∈ pathEdges (a :: (m ++ [b]))}) :
    IsBallPair 𝕜 1 (polyline 𝕜 (a :: (m ++ [b]))) {a, b} := by
  induction m generalizing a with
  | nil =>
    have hab : a ≠ b := by simpa using hn
    simpa using isBallPair_segment (𝕜 := 𝕜) hab
  | cons c m ih =>
    simp only [List.cons_append, polyline_cons_cons]
    have hn' : (c :: (m ++ [b])).Nodup := (List.nodup_cons.mp hn).2
    have ha : a ∉ c :: (m ++ [b]) := (List.nodup_cons.mp hn).1
    have hY := ih hn' fun e h e' h' => he e (List.mem_cons_of_mem _ h) e' (List.mem_cons_of_mem _ h')
    have hac : a ≠ c := fun h => ha (by simp [h])
    have hcb : c ≠ b := fun h => (List.nodup_cons.mp hn').1 (by simp [h])
    have hX := isBallPair_segment (𝕜 := 𝕜) hac
    have e1 : ({a, c} : Set E) = {c} ∪ {a} := by ext; simp [or_comm]
    have e2 : ({c, b} : Set E) = {c} ∪ {b} := insert_eq c {b}
    rw [e1] at hX
    rw [e2] at hY
    have h := hX.glue hY (isBallPair_point c) (isBallPair_point a) (isBallPair_point b)
      (by rintro x ⟨h1, h2⟩; exact hac ((mem_singleton_iff.mp h2).symm.trans (mem_singleton_iff.mp h1)))
      (by rintro x ⟨h1, h2⟩; exact hcb ((mem_singleton_iff.mp h1).symm.trans (mem_singleton_iff.mp h2)))
      (by
        rw [segment_symm]
        refine segment_inter_polyline ha fun x y hxy => ?_
        rw [segment_symm, pair_comm]
        exact he (a, c) (by simp) (x, y) (List.mem_cons_of_mem _ hxy))
    exact h

end QOU.MathlibExt.PL
