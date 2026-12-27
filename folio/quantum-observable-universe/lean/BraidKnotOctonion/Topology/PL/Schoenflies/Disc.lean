/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Polyline
import BraidKnotOctonion.Topology.PL.Seifert.Shelling

set_option autoImplicit false

/-!
# A shellable triangulated surface is a disc

`tri : T → Fin 3 → E` is a family of oriented triangles in a finite-dimensional space, which meet only
in common faces and use each directed edge at most once.

`Shell.isBallPair`: a finite set `X` of triangles that is built from one triangle by adding ears and
filling corners (`Shelling.Shell`) is a `2`-ball, and its boundary is the union of the segments of its
boundary edges. By `Shelling.eul_le_two` every connected set of triangles with a boundary and Euler
characteristic one is of this form.

Each step glues one triangle along an arc: one side for an ear, two sides for a corner
(`IsBallPair.glue`). The boundary edges stay a cycle with distinct vertices, so the arc and the rest of
the boundary are polygonal arcs, which are `1`-balls.
-/

namespace QOU.MathlibExt.PL

open Set Shelling

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [DecidableEq E]
variable {T : Type*} [DecidableEq T]

variable (𝕜) in
/-- Oriented triangles that meet only in common faces, with each directed edge used at most once. -/
structure IsTriangulated (tri : T → Fin 3 → E) : Prop where
  indep : ∀ t, AffineIndependent 𝕜 (tri t)
  meet : ∀ t u, convexHull 𝕜 (range (tri t)) ∩ convexHull 𝕜 (range (tri u)) ⊆
    convexHull 𝕜 (range (tri t) ∩ range (tri u))
  coh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))

variable (𝕜) in
/-- The union of the triangles of a set. -/
def area (tri : T → Fin 3 → E) (X : Finset T) : Set E := ⋃ t ∈ X, convexHull 𝕜 (range (tri t))

variable (𝕜) in
/-- The union of the segments of a set of edges. -/
def edgeUnion (C : Finset (E × E)) : Set E := ⋃ e ∈ C, segment 𝕜 e.1 e.2

omit [IsStrictOrderedRing 𝕜] in
lemma edgeUnion_insert (e : E × E) (C : Finset (E × E)) :
    edgeUnion 𝕜 (insert e C) = segment 𝕜 e.1 e.2 ∪ edgeUnion 𝕜 C := by
  simp only [edgeUnion, Finset.set_biUnion_insert]

omit [IsStrictOrderedRing 𝕜] in
lemma edgeUnion_pathEdges (l : List E) : edgeUnion 𝕜 (pathEdges l).toFinset = polyline 𝕜 l := by
  simp [edgeUnion, polyline]

omit [IsStrictOrderedRing 𝕜] [DecidableEq E] in
lemma area_insert (tri : T → Fin 3 → E) (t : T) (X : Finset T) :
    area 𝕜 tri (insert t X) = area 𝕜 tri X ∪ convexHull 𝕜 (range (tri t)) := by
  simp only [area, Finset.set_biUnion_insert, union_comm]

section Is

variable {V : Type*} [DecidableEq V] {tri : T → Fin 3 → V} {t : T} {a b c : V}

omit [DecidableEq T] [DecidableEq V] in
lemma Shelling.Is.range_eq (h : Is tri t a b c) : range (tri t) = {a, b, c} := by
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  ext x
  simp only [mem_range, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨l, rfl⟩
    have key : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 2 := by decide
    rcases key k l with rfl | rfl | rfl <;> simp
  · rintro (rfl | rfl | rfl) <;> exact ⟨_, rfl⟩

/-- Two different vertices of a triangle are joined by an edge in one of the two directions. -/
lemma edge_of_mem {X : Finset T} {u : T} (hu : u ∈ X) {x y : V} (hx : x ∈ range (tri u))
    (hy : y ∈ range (tri u)) (hxy : x ≠ y) : (∃ k, (tri u k, tri u (k + 1)) = (x, y)) ∨
      (y, x) ∈ dirs tri X := by
  obtain ⟨k, rfl⟩ := hx
  obtain ⟨l, rfl⟩ := hy
  have key : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ k = l + 1 := by decide
  have := key k l
  rcases this with rfl | rfl | rfl
  · exact absurd rfl hxy
  · exact Or.inl ⟨k, rfl⟩
  · exact Or.inr (mem_dirs.2 ⟨u, hu, l, rfl⟩)

end Is

variable {tri : T → Fin 3 → E}

variable (𝕜) in
/-- `P ∪ Q` with boundary `D` arises from `P` with boundary `C` and `Q` with boundary `C'` by joining them along an arc: the
arcs `m`, `l` and `n` have the same two ends, `C = m ∪ l`, `C' = m ∪ n` and `D = l ∪ n`. -/
def Joins (P Q C C' D : Set E) : Prop :=
  ∃ (m l n : Set E) (a c : E), a ≠ c ∧ C = m ∪ l ∧ C' = m ∪ n ∧ D = l ∪ n ∧ IsBallPair 𝕜 1 m {a, c} ∧
    IsBallPair 𝕜 1 l {a, c} ∧ IsBallPair 𝕜 1 n {a, c} ∧ m ∩ l ⊆ {a, c} ∧ m ∩ n ⊆ {a, c} ∧ P ∩ Q ⊆ m

omit [DecidableEq E] in
/-- Two discs joined along an arc form a disc. -/
lemma Joins.isBallPair {P Q C C' D : Set E} (h : Joins 𝕜 P Q C C' D) (hP : IsBallPair 𝕜 2 P C)
    (hQ : IsBallPair 𝕜 2 Q C') : IsBallPair 𝕜 2 (P ∪ Q) D := by
  obtain ⟨m, l, n, a, c, -, rfl, rfl, rfl, hm, hl, hn, h1, h2, h3⟩ := h
  exact hP.glue hQ hm hl hn h1 h2 h3

namespace IsTriangulated

omit [DecidableEq T] in
/-- Faces of one triangle meet in the hull of the common vertices. -/
lemma hull_inter (h : IsTriangulated 𝕜 tri) (t : T) {A B : Set E} (hA : A ⊆ range (tri t))
    (hB : B ⊆ range (tri t)) : convexHull 𝕜 A ∩ convexHull 𝕜 B ⊆ convexHull 𝕜 (A ∩ B) := by
  have hf := finite_range (tri t)
  lift A to Finset E using hf.subset hA
  lift B to Finset E using hf.subset hB
  have hi : AffineIndependent 𝕜 ((↑) : (Finset.univ.image (tri t) : Finset E) → E) := by
    have h1 := (h.indep t).range
    have e : ((Finset.univ.image (tri t) : Finset E) : Set E) = range (tri t) := by simp
    exact h1.comp_embedding (Set.embeddingOfSubset _ _ e.subset)
  rw [hi.convexHull_inter (t₁ := A) (t₂ := B)]
  · intro x hx; simpa using hA hx
  · intro x hx; simpa using hB hx

omit [DecidableEq T] in
/-- Segments between vertices of triangles meet in the hull of the common ends. -/
lemma segment_inter (h : IsTriangulated 𝕜 tri) {t u : T} {x y x' y' : E} (hx : x ∈ range (tri t))
    (hy : y ∈ range (tri t)) (hx' : x' ∈ range (tri u)) (hy' : y' ∈ range (tri u)) :
    segment 𝕜 x y ∩ segment 𝕜 x' y' ⊆ convexHull 𝕜 (({x, y} : Set E) ∩ {x', y'}) := by
  rw [← convexHull_pair, ← convexHull_pair]
  have s1 : ({x, y} : Set E) ⊆ range (tri t) := by rintro _ (rfl | rfl) <;> assumption
  have s2 : ({x', y'} : Set E) ⊆ range (tri u) := by rintro _ (rfl | rfl) <;> assumption
  rintro z ⟨h1, h2⟩
  have h3 := h.meet t u ⟨convexHull_mono s1 h1, convexHull_mono s2 h2⟩
  have h4 : z ∈ convexHull 𝕜 (({x, y} : Set E) ∩ (range (tri t) ∩ range (tri u))) :=
    h.hull_inter t s1 inter_subset_left (And.intro h1 h3)
  have s3 : ({x, y} : Set E) ∩ (range (tri t) ∩ range (tri u)) ⊆ range (tri u) := fun _ hw => hw.2.2
  have h5 := h.hull_inter u s3 s2 (And.intro h4 h2)
  have s4 : (({x, y} : Set E) ∩ (range (tri t) ∩ range (tri u))) ∩ {x', y'} ⊆ {x, y} ∩ {x', y'} :=
    fun _ hw => ⟨hw.1.1, hw.2⟩
  exact convexHull_mono s4 h5

omit [DecidableEq T] [IsStrictOrderedRing 𝕜] [DecidableEq E] in
lemma indep_of_is (h : IsTriangulated 𝕜 tri) {t : T} {a b c : E} (ht : Is tri t a b c) :
    AffineIndependent 𝕜 ![a, b, c] := by
  obtain ⟨k, rfl, rfl, rfl⟩ := ht
  convert (h.indep t).comp_embedding (Equiv.addLeft k).toEmbedding using 1
  ext i
  fin_cases i <;> simp

end IsTriangulated

omit [AddCommGroup E] in
/-- The ends of a directed edge are vertices of a triangle of the set. -/
lemma exists_of_mem_dirs {X : Finset T} {x y : E} (h : (x, y) ∈ dirs tri X) :
    ∃ t ∈ X, x ∈ range (tri t) ∧ y ∈ range (tri t) := by
  obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 h
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp hk
  exact ⟨t, ht, mem_range_self _, mem_range_self _⟩

/-- A vertex of a path with at least two vertices is an end of an edge. -/
lemma exists_edge_of_mem {V : Type*} {a b : V} {m : List V} {v : V} (hv : v ∈ a :: (m ++ [b])) :
    ∃ w, (v, w) ∈ pathEdges (a :: (m ++ [b])) ∨ (w, v) ∈ pathEdges (a :: (m ++ [b])) := by
  induction m generalizing a with
  | nil =>
    simp only [List.nil_append, List.mem_cons, List.not_mem_nil, or_false] at hv
    rcases hv with rfl | rfl
    · exact ⟨b, Or.inl (by simp)⟩
    · exact ⟨a, Or.inr (by simp)⟩
  | cons c m ih =>
    simp only [List.cons_append, pathEdges_cons_cons] at hv ⊢
    rcases List.mem_cons.mp hv with rfl | hv
    · exact ⟨c, Or.inl (by simp)⟩
    · obtain ⟨w, hw⟩ := ih hv
      exact ⟨w, hw.imp (List.mem_cons_of_mem _) (List.mem_cons_of_mem _)⟩

namespace IsTriangulated

variable {t : T} {a b c : E}

omit [IsStrictOrderedRing 𝕜] [DecidableEq T] [DecidableEq E] in
/-- The vertices of a triangle are different. -/
lemma ne (h : IsTriangulated 𝕜 tri) (ht : Is tri t a b c) : a ≠ b ∧ b ≠ c ∧ c ≠ a := by
  have hi := (h.indep_of_is ht).injective
  refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩
  · exact absurd (hi (show ![a, b, c] 0 = ![a, b, c] 1 from e)) (by decide)
  · exact absurd (hi (show ![a, b, c] 1 = ![a, b, c] 2 from e)) (by decide)
  · exact absurd (hi (show ![a, b, c] 2 = ![a, b, c] 0 from e)) (by decide)

/-- A side of a triangle and the edges of a path meet in common ends. -/
lemma seg (h : IsTriangulated 𝕜 tri) {Y : Finset T} {x y : E} {l : List E}
    (hx : x ∈ range (tri t)) (hy : y ∈ range (tri t)) (hl : ∀ e ∈ pathEdges l, e ∈ dirs tri Y) :
    ∀ x' y', (x', y') ∈ pathEdges l →
      segment 𝕜 x y ∩ segment 𝕜 x' y' ⊆ convexHull 𝕜 (({x, y} : Set E) ∩ {x', y'}) := by
  intro x' y' he
  obtain ⟨u, -, h1, h2⟩ := exists_of_mem_dirs (hl _ he)
  exact h.segment_inter hx hy h1 h2

lemma embedded (h : IsTriangulated 𝕜 tri) {Y : Finset T} {l : List E}
    (hl : ∀ e ∈ pathEdges l, e ∈ dirs tri Y) : Embedded 𝕜 {e | e ∈ pathEdges l} := by
  intro e he e' he'
  obtain ⟨t, -, h1, h2⟩ := exists_of_mem_dirs (hl _ he)
  obtain ⟨u, -, h3, h4⟩ := exists_of_mem_dirs (hl _ he')
  exact h.segment_inter h1 h2 h3 h4

omit [DecidableEq T] [DecidableEq E] in
lemma ball [FiniteDimensional 𝕜 E] (h : IsTriangulated 𝕜 tri) (ht : Is tri t a b c) :
    IsBallPair 𝕜 2 (convexHull 𝕜 (range (tri t)))
      (segment 𝕜 a b ∪ (segment 𝕜 b c ∪ segment 𝕜 c a)) := by
  rw [ht.range_eq]
  exact isBallPair_triangle (h.indep_of_is ht)

end IsTriangulated

omit [DecidableEq T] [DecidableEq E] [AddCommGroup E] in
/-- The three corners are vertices of the triangle. -/
lemma mem_of_is {t : T} {a b c : E} (ht : Is tri t a b c) :
    a ∈ range (tri t) ∧ b ∈ range (tri t) ∧ c ∈ range (tri t) := by
  rw [ht.range_eq]; simp

variable [FiniteDimensional 𝕜 E]

omit [FiniteDimensional 𝕜 E] in
/-- The boundary of one triangle. -/
lemma bd_one (h : IsTriangulated 𝕜 tri) {t : T} {a b c : E} (ht : Is tri t a b c) :
    bd tri {t} = insert (c, a) (pathEdges [a, b, c]).toFinset := by
  obtain ⟨hab, hbc, hca⟩ := h.ne ht
  have hd : dirs tri {t} = {(a, b), (b, c), (c, a)} := by
    have := dirs_insert (X := ∅) ht
    rw [insert_empty_eq] at this
    rw [this]
    simp [dirs]
  ext ⟨x, y⟩
  rw [mem_bd, hd]
  simp only [pathEdges_cons_cons, pathEdges_singleton, List.toFinset_cons, List.toFinset_nil,
    Finset.mem_insert, Finset.mem_singleton, Prod.swap_prod_mk, Prod.mk.injEq, insert_empty_eq]
  constructor
  · rintro ⟨h1, -⟩; tauto
  · intro h1
    refine ⟨by tauto, ?_⟩
    have h1' : (x = a ∧ y = b) ∨ (x = b ∧ y = c) ∨ (x = c ∧ y = a) := by tauto
    rcases h1' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
      rintro (⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩) <;>
      first
      | exact hab h2 | exact hab h2.symm | exact hbc h2 | exact hbc h2.symm
      | exact hca h2 | exact hca h2.symm | exact hab h3 | exact hab h3.symm
      | exact hbc h3 | exact hbc h3.symm | exact hca h3 | exact hca h3.symm

omit [FiniteDimensional 𝕜 E] in
lemma edgeUnion_one (h : IsTriangulated 𝕜 tri) {t : T} {a b c : E} (ht : Is tri t a b c) :
    edgeUnion 𝕜 (bd tri {t}) = segment 𝕜 a b ∪ (segment 𝕜 b c ∪ segment 𝕜 c a) := by
  rw [bd_one h ht, edgeUnion_insert, edgeUnion_pathEdges]
  simp only [polyline_cons_cons, polyline_singleton, union_empty]
  rw [union_comm, union_assoc]

/-- One triangle is a disc. -/
lemma disc_one (h : IsTriangulated 𝕜 tri) (t : T) : IsCycle (bd tri {t}) ∧
      IsBallPair 𝕜 2 (area 𝕜 tri {t}) (edgeUnion 𝕜 (bd tri {t})) := by
  obtain ⟨a, b, c, ht⟩ : ∃ a b c, Is tri t a b c := ⟨_, _, _, 0, rfl, rfl, rfl⟩
  obtain ⟨hab, hbc, hca⟩ := h.ne ht
  refine ⟨IsCycle.of_path (m := [b]) (by simp) (by simp [hab, hbc, Ne.symm hca]) (bd_one h ht), ?_⟩
  have e1 : area 𝕜 tri {t} = convexHull 𝕜 (range (tri t)) := by simp [area]
  rw [e1, edgeUnion_one h ht]
  exact h.ball ht

/-- Adding an ear to a disc gives a disc. -/
lemma disc_ear
    (h : IsTriangulated 𝕜 tri) {X : Finset T} {t : T} {a b c : E}
    (hcyc : IsCycle (bd tri X))
    (ht : Is tri t a b c) (hba : (b, a) ∈ bd tri X)
    (hc : c ∉ verts tri X)
    (hbd : bd tri (insert t X) = insert (b, c) (insert (c, a) ((bd tri X).erase (b, a)))) :
    IsCycle (bd tri (insert t X)) ∧
      Joins 𝕜 (area 𝕜 tri X) (convexHull 𝕜 (range (tri t))) (edgeUnion 𝕜 (bd tri X))
        (segment 𝕜 a b ∪ (segment 𝕜 b c ∪ segment 𝕜 c a)) (edgeUnion 𝕜 (bd tri (insert t X))) := by
  obtain ⟨hab, hbc, hca⟩ := h.ne ht
  obtain ⟨ma, mb, mc⟩ := mem_of_is ht
  obtain ⟨m, hm, hn, hC⟩ := hcyc a b hba
  set l := a :: (m ++ [b]) with hl
  have hld : ∀ e ∈ pathEdges l, e ∈ dirs tri X := fun e he =>
    (mem_bd.1 (hC ▸ Finset.mem_insert_of_mem (List.mem_toFinset.mpr he))).1
  have hcl : c ∉ l := fun hcl => by
    obtain ⟨w, hw⟩ := exists_edge_of_mem hcl
    refine hc (mem_verts.2 ?_)
    rcases hw with hw | hw
    · obtain ⟨u, hu, ⟨k, hk⟩, -⟩ := exists_of_mem_dirs (hld _ hw); exact ⟨u, hu, k, hk⟩
    · obtain ⟨u, hu, -, ⟨k, hk⟩⟩ := exists_of_mem_dirs (hld _ hw); exact ⟨u, hu, k, hk⟩
  -- the edge `(b, a)` is not on the path
  have hbal : (b, a) ∉ pathEdges l := fun h0 => by
    obtain ⟨p, q, hpq⟩ := exists_split_of_mem h0
    rcases p with _ | ⟨x, p⟩
    · exact hab (List.cons.inj hpq).1
    · obtain ⟨h1, h2⟩ := List.cons.inj hpq
      exact (List.nodup_cons.mp hn).1 (by rw [h2]; simp)
  have herase : (bd tri X).erase (b, a) = (pathEdges l).toFinset := by
    rw [hC, Finset.erase_insert (by rwa [List.mem_toFinset])]
  have hpath : pathEdges (a :: ((m ++ [b]) ++ [c])) = pathEdges l ++ [(b, c)] := by
    have := pathEdges_append (a :: m) b c []
    simpa [hl] using this
  refine ⟨IsCycle.of_path (a := a) (b := c) (m := m ++ [b]) (by simp) ?_ ?_, ?_⟩
  · have : (l ++ [c]).Nodup := List.nodup_append_comm.mp (by simpa using ⟨hcl, hn⟩)
    simpa [hl] using this
  · rw [hbd, herase, hpath]
    ext e
    simp only [Finset.mem_insert, List.toFinset_append, Finset.mem_union, List.mem_toFinset,
      List.mem_singleton]
    tauto
  · have harc : IsBallPair 𝕜 1 (polyline 𝕜 l) {a, b} := isBallPair_polyline hn (h.embedded hld)
    have hside : IsBallPair 𝕜 1 (segment 𝕜 b a) {a, b} := by
      rw [segment_symm]; exact isBallPair_segment hab
    have hn2 : (b :: ([c] ++ [a])).Nodup := by simp [hbc, hca, hab.symm]
    have htd : ∀ e ∈ pathEdges (b :: ([c] ++ [a])), e ∈ dirs tri {t} := by
      intro e he
      simp only [List.singleton_append, pathEdges_cons_cons, pathEdges_singleton, List.mem_cons,
        List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl
      exacts [ht.rot.edge (Finset.mem_singleton_self t), ht.rot.rot.edge (Finset.mem_singleton_self t)]
    have hother : IsBallPair 𝕜 1 (polyline 𝕜 (b :: ([c] ++ [a]))) {a, b} := by
      rw [pair_comm]; exact isBallPair_polyline hn2 (h.embedded htd)
    refine ⟨segment 𝕜 b a, polyline 𝕜 l, polyline 𝕜 (b :: ([c] ++ [a])), a, b, hab,
      by rw [hC, edgeUnion_insert, edgeUnion_pathEdges], by rw [segment_symm 𝕜 a b]; simp, ?_, hside, harc, hother,
      (by rw [segment_symm]; exact closing_inter_polyline hm hn (h.seg ma mb hld)),
      (by rw [pair_comm]; exact closing_inter_polyline (by simp) hn2 (h.seg mb ma htd)),
      (by
        rintro z ⟨h1, h2⟩
        obtain ⟨u, hu, hz⟩ := mem_iUnion₂.mp h1
        have h3 := h.meet u t ⟨hz, h2⟩
        rw [← convexHull_pair]
        refine convexHull_mono ?_ h3
        rintro w ⟨h4, h5⟩
        rw [ht.range_eq] at h5
        rcases h5 with rfl | rfl | rfl
        · simp
        · simp
        · obtain ⟨k, hk⟩ := h4
          exact absurd (mem_verts.2 ⟨u, hu, k, hk⟩) hc)⟩
    rw [hbd, herase, edgeUnion_insert, edgeUnion_insert, edgeUnion_pathEdges]
    simp only [List.singleton_append, polyline_cons_cons, polyline_singleton, union_empty]
    rw [← union_assoc, union_comm]

/-- Filling a corner of a disc gives a disc. -/
lemma disc_fill
    (h : IsTriangulated 𝕜 tri) {X : Finset T} {t : T} {a b c : E}
    (hcyc : IsCycle (bd tri X))
    (ht : Is tri t a b c) (htX : t ∉ X) (hba : (b, a) ∈ bd tri X)
    (hcb : (c, b) ∈ bd tri X)
    (hbd : bd tri (insert t X) = insert (c, a) (((bd tri X).erase (b, a)).erase (c, b))) :
    IsCycle (bd tri (insert t X)) ∧
      Joins 𝕜 (area 𝕜 tri X) (convexHull 𝕜 (range (tri t))) (edgeUnion 𝕜 (bd tri X))
        (segment 𝕜 a b ∪ (segment 𝕜 b c ∪ segment 𝕜 c a)) (edgeUnion 𝕜 (bd tri (insert t X))) := by
  obtain ⟨hab, hbc, hca⟩ := h.ne ht
  obtain ⟨ma, mb, mc⟩ := mem_of_is ht
  obtain ⟨m, hm, hn, hC⟩ := hcyc a b hba
  have hnew : (c, a) ∈ bd tri (insert t X) := by rw [hbd]; exact Finset.mem_insert_self _ _
  have hac : (a, c) ∉ dirs tri (insert t X) := (mem_bd.1 hnew).2
  have hmono : ∀ {e}, e ∈ dirs tri X → e ∈ dirs tri (insert t X) := fun he => by
    rw [dirs_insert ht]; simp [he]
  have hld : ∀ e ∈ pathEdges (a :: (m ++ [b])), e ∈ dirs tri X := fun e he =>
    (mem_bd.1 (hC ▸ Finset.mem_insert_of_mem (List.mem_toFinset.mpr he))).1
  -- the edge `(c, b)` is the last one of the path
  have hcbl : (c, b) ∈ pathEdges (a :: (m ++ [b])) := by
    have := hC ▸ hcb
    rw [Finset.mem_insert, List.mem_toFinset] at this
    refine this.resolve_left fun h0 => hab (Prod.ext_iff.mp h0).2.symm
  obtain ⟨p, q, hpq⟩ := exists_split_of_mem hcbl
  have hq : q = [] := by
    by_contra hq
    obtain ⟨q', z, rfl⟩ : ∃ q' z, q = q' ++ [z] :=
      ⟨q.dropLast, q.getLast hq, (List.dropLast_append_getLast hq).symm⟩
    have h1 : (a :: m) ++ [b] = (p ++ c :: b :: q') ++ [z] := by simpa using hpq
    have h2 : b = z := by simpa using (List.append_inj' h1 rfl).2
    subst h2
    have h3 : (p ++ c :: b :: (q' ++ [b])).Nodup := hpq ▸ hn
    have h4 := (List.nodup_cons.mp (List.nodup_append.mp h3).2.1).2
    exact (List.nodup_cons.mp h4).1 (by simp)
  subst hq
  obtain ⟨m', rfl⟩ : ∃ m', p = a :: m' := by
    rcases p with _ | ⟨x, p⟩
    · exact absurd (List.cons.inj hpq).1.symm hca
    · exact ⟨p, by rw [(List.cons.inj hpq).1]⟩
  have hpath : pathEdges (a :: (m ++ [b])) = pathEdges (a :: (m' ++ [c])) ++ [(c, b)] := by
    rw [hpq]
    have := pathEdges_append (a :: m') c b []
    simpa using this
  have hn0 : (a :: (m' ++ [c]) ++ [b]).Nodup := by simpa [hpq] using hn
  set l := a :: (m' ++ [c]) with hl
  have hnl : l.Nodup := (List.nodup_append.mp hn0).1
  have hbl : b ∉ l := fun h0 => by
    have := List.nodup_append_comm.mp hn0
    exact (List.nodup_cons.mp (by simpa using this : (b :: l).Nodup)).1 h0
  have hld' : ∀ e ∈ pathEdges l, e ∈ dirs tri X := fun e he => hld e (by
    rw [hpath]; exact List.mem_append_left _ he)
  have hm' : m' ≠ [] := by
    rintro rfl
    exact hac (hmono (hld' (a, c) (by simp [hl])))
  have herase : ((bd tri X).erase (b, a)).erase (c, b) = (pathEdges l).toFinset := by
    have h1 : (b, a) ∉ pathEdges l := fun h0 => hbl (mem_of_mem_pathEdges h0).1
    have h2 : (c, b) ∉ pathEdges l := fun h0 => hbl (mem_of_mem_pathEdges h0).2
    ext e
    rw [hC, hpath]
    simp only [Finset.mem_erase, Finset.mem_insert, List.toFinset_append, Finset.mem_union,
      List.mem_toFinset, List.mem_singleton]
    constructor
    · tauto
    · intro he
      exact ⟨fun h0 => h2 (h0 ▸ he), fun h0 => h1 (h0 ▸ he), Or.inr (Or.inl he)⟩
  refine ⟨IsCycle.of_path hm' hnl (by rw [hbd, herase]), ?_⟩
  have hn2 : (c :: ([b] ++ [a])).Nodup := by simp [hbc.symm, hca, hab.symm]
  have hseg2 : ∀ {x y}, x ∈ range (tri t) → y ∈ range (tri t) → ∀ x' y',
      (x', y') ∈ pathEdges (c :: ([b] ++ [a])) →
      segment 𝕜 x y ∩ segment 𝕜 x' y' ⊆ convexHull 𝕜 (({x, y} : Set E) ∩ {x', y'}) := by
    intro x y hx hy x' y' he
    simp only [List.singleton_append, pathEdges_cons_cons, pathEdges_singleton, List.mem_cons,
      List.not_mem_nil, or_false, Prod.mk.injEq] at he
    rcases he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact h.segment_inter hx hy mc mb
    · exact h.segment_inter hx hy mb ma
  have hemb2 : Embedded 𝕜 {e | e ∈ pathEdges (c :: ([b] ++ [a]))} := by
    intro e he e' he'
    have : e.1 ∈ range (tri t) ∧ e.2 ∈ range (tri t) := by
      simp only [List.singleton_append, pathEdges_cons_cons, pathEdges_singleton, mem_setOf_eq,
        List.mem_cons, List.not_mem_nil, or_false] at he
      rcases he with rfl | rfl
      exacts [⟨mc, mb⟩, ⟨mb, ma⟩]
    exact hseg2 this.1 this.2 e'.1 e'.2 he'
  have harc : IsBallPair 𝕜 1 (polyline 𝕜 l) {a, c} := isBallPair_polyline hnl (h.embedded hld')
  have hsides : IsBallPair 𝕜 1 (polyline 𝕜 (c :: ([b] ++ [a]))) {a, c} := by
    rw [pair_comm]; exact isBallPair_polyline hn2 hemb2
  have hside : IsBallPair 𝕜 1 (segment 𝕜 c a) {a, c} := by
    rw [segment_symm]; exact isBallPair_segment hca.symm
  have ep : polyline 𝕜 (c :: ([b] ++ [a])) = segment 𝕜 c b ∪ segment 𝕜 b a := by simp
  have eC : edgeUnion 𝕜 (bd tri X) = polyline 𝕜 (c :: ([b] ++ [a])) ∪ polyline 𝕜 l := by
    rw [hC, edgeUnion_insert, hpath, List.toFinset_append, ep]
    have : edgeUnion 𝕜 ((pathEdges l).toFinset ∪ [(c, b)].toFinset) =
        polyline 𝕜 l ∪ segment 𝕜 c b := by
      rw [← edgeUnion_pathEdges]
      simp only [edgeUnion, Finset.set_biUnion_union]
      simp
    rw [this]
    ext z
    simp only [mem_union]
    tauto
  refine ⟨polyline 𝕜 (c :: ([b] ++ [a])), polyline 𝕜 l, segment 𝕜 c a, a, c, hca.symm, eC, ?_, ?_, hsides, harc, hside,
    (by
      rw [ep]
      rintro z ⟨h1 | h1, h2⟩
      · have := segment_inter_polyline hbl (h.seg mc mb hld') ⟨h1, h2⟩
        exact Or.inr this
      · rw [segment_symm] at h1
        have := segment_inter_polyline hbl (h.seg ma mb hld') ⟨h1, h2⟩
        exact Or.inl this),
    (by
      rw [inter_comm, pair_comm]
      exact closing_inter_polyline (by simp) hn2 (hseg2 mc ma)),
    (by
      rintro z ⟨h1, h2⟩
      obtain ⟨u, hu, hz⟩ := mem_iUnion₂.mp h1
      have h3 := h.meet u t ⟨hz, h2⟩
      have hnot : ¬ (c ∈ range (tri u) ∧ a ∈ range (tri u)) := by
        rintro ⟨h4, h5⟩
        rcases edge_of_mem hu h4 h5 hca with ⟨k, hk⟩ | h6
        · obtain ⟨k', h7, h8, -⟩ := ht.rot.rot
          have : (u, k) = (t, k') := h.coh (by simp only [hk, h7, h8])
          have hut : u = t := (Prod.ext_iff.mp this).1
          exact htX (hut ▸ hu)
        · exact hac (hmono h6)
      rw [ep]
      by_cases hcu : c ∈ range (tri u)
      · left
        rw [← convexHull_pair]
        refine convexHull_mono ?_ h3
        rintro w ⟨h4, h5⟩
        rw [ht.range_eq] at h5
        rcases h5 with rfl | rfl | rfl
        · exact absurd ⟨hcu, h4⟩ hnot
        · simp
        · simp
      · right
        rw [← convexHull_pair]
        refine convexHull_mono ?_ h3
        rintro w ⟨h4, h5⟩
        rw [ht.range_eq] at h5
        rcases h5 with rfl | rfl | rfl
        · simp
        · simp
        · exact absurd h4 hcu)⟩
  · rw [ep, segment_symm 𝕜 c b, segment_symm 𝕜 b a]
    ext z
    simp only [mem_union]
    tauto
  · rw [hbd, herase, edgeUnion_insert, edgeUnion_pathEdges, union_comm]

/-- **A shellable set of triangles is a disc**, bounded by its boundary edges. -/
theorem isBallPair_of_shell (h : IsTriangulated 𝕜 tri) {X : Finset T} (hX : Shell tri X) :
    IsCycle (bd tri X) ∧ IsBallPair 𝕜 2 (area 𝕜 tri X) (edgeUnion 𝕜 (bd tri X)) := by
  induction hX with
  | one t => exact disc_one h t
  | ear X t a b c _ ht _ hba hc hbd ih =>
    obtain ⟨h1, h2⟩ := disc_ear h ih.1 ht hba hc hbd
    exact ⟨h1, area_insert (𝕜 := 𝕜) tri t X ▸ h2.isBallPair ih.2 (h.ball ht)⟩
  | fill X t a b c _ ht htX hba hcb hbd ih =>
    obtain ⟨h1, h2⟩ := disc_fill h ih.1 ht htX hba hcb hbd
    exact ⟨h1, area_insert (𝕜 := 𝕜) tri t X ▸ h2.isBallPair ih.2 (h.ball ht)⟩

/-- **A connected triangulated surface with a boundary and Euler characteristic one is a disc**, bounded
by its boundary edges. (`Shelling.eul` is twice the Euler characteristic.) -/
theorem isBallPair_of_eul (h : IsTriangulated 𝕜 tri) {X : Finset T} (hX : Conn tri X)
    (hf : ∃ t ∈ X, Free tri X t) (he : eul tri X = 2) :
    IsCycle (bd tri X) ∧ IsBallPair 𝕜 2 (area 𝕜 tri X) (edgeUnion 𝕜 (bd tri X)) :=
  isBallPair_of_shell h ((eul_le_two (fun t => (h.indep t).injective) h.coh hX hf).2 he)

end QOU.MathlibExt.PL
