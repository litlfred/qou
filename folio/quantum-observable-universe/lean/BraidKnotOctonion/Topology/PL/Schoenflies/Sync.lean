/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.CutSphere
import BraidKnotOctonion.Topology.PL.Schoenflies.Interior
import BraidKnotOctonion.Topology.PL.Markov.Throw

set_option autoImplicit false

/-!
# Cutting a sphere along a disc

`Triangles.TriSphere.exists_cut_disc`: let a triangulated disc in space meet a triangulated sphere `Σ` exactly in its
boundary. The boundary divides `Σ` into two discs `X` and `Y`, and each of these forms a triangulated sphere with the
given disc.

**Why.** The two triangulations need not fit together. Subdivide both such that no triangle crosses a line through a
boundary edge (each line is given by planes), and such that no vertex of one surface is inside an edge of the other one
(`exists_oneSides`, `exists_vertices`). Then each boundary edge of the disc is an edge of the sphere (`edge_of_planes`),
and the results on loops of edges apply.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

section Cycle

variable {V : Type} [DecidableEq V]

omit [DecidableEq V] in
lemma mem_dropLast_of_pathEdges {l : List V} {u v : V} (h : (u, v) ∈ pathEdges l) : u ∈ l.dropLast ∧ v ∈ l.tail := by
  obtain ⟨p, q, rfl⟩ := exists_split_of_mem h
  constructor
  · rw [List.dropLast_append_of_ne_nil (by simp)]
    simp
  · cases p <;> simp

/-- **A directed cycle is a loop.** -/
lemma IsCycle.isLoop {C : Finset (V × V)} (h : IsCycle C) (h0 : C.Nonempty) : IsLoop C where
  nonempty := h0
  out {a b c} hb hc := by
    obtain ⟨m, -, hn, hC⟩ := h b a hb
    rw [hC, mem_insert, List.mem_toFinset] at hc
    rcases hc with hc | hc
    · exact (Prod.ext_iff.1 hc).2.symm
    · have h1 := (mem_dropLast_of_pathEdges hc).1
      rw [← List.cons_append, List.dropLast_concat] at h1
      rw [← List.cons_append] at hn
      exact absurd rfl ((List.nodup_append.1 hn).2.2 _ h1 _ (by simp))
  inn {a b c} ha hb := by
    obtain ⟨m, -, hn, hC⟩ := h c a ha
    rw [hC, mem_insert, List.mem_toFinset] at hb
    rcases hb with hb | hb
    · exact (Prod.ext_iff.1 hb).1.symm
    · exact absurd (mem_dropLast_of_pathEdges hb).2 (List.nodup_cons.1 hn).1
  next {a b} hab := by
    obtain ⟨m, hm, -, hC⟩ := h b a hab
    obtain ⟨x, m, rfl⟩ := List.exists_cons_of_ne_nil hm
    exact ⟨x, by rw [hC]; simp⟩
  conn E hE h1 hcl := by
    obtain ⟨⟨a, b⟩, hab⟩ := h1
    obtain ⟨m, -, -, hC⟩ := h b a (hE hab)
    have key : ∀ (l : List V) (x : V), (∃ y, (y, x) ∈ E) → (∀ e ∈ pathEdges (x :: l), e ∈ C) →
        ∀ e ∈ pathEdges (x :: l), e ∈ E := by
      intro l
      induction l with
      | nil => intro x _ _ e he; simp at he
      | cons z l ih =>
        rintro x ⟨y, hy⟩ hl e he
        have h2 : (x, z) ∈ E := hcl y x z hy (hl _ (by simp))
        rw [pathEdges_cons_cons, List.mem_cons] at he
        rcases he with rfl | he
        · exact h2
        · exact ih z ⟨x, h2⟩ (fun e he => hl e (by rw [pathEdges_cons_cons]; exact List.mem_cons_of_mem _ he)) e he
    refine subset_antisymm hE fun e he => ?_
    have h3 := key (m ++ [a]) b ⟨a, hab⟩ fun e he => by
      rw [hC]; exact mem_insert_of_mem (List.mem_toFinset.2 he)
    rw [hC, mem_insert, List.mem_toFinset] at he
    rcases he with rfl | he
    exacts [hab, h3 e he]

end Cycle

/-! ### Lines as intersections of planes -/

/-- The planes that contain the line through `z` and `w`: `x` is on the line if `linePlane i z w j x = linePlane i z w j z`
for each `j`, where `i` is a coordinate in which `z` and `w` are different. -/
noncomputable def linePlane (i : Fin 3) (z w : Fin 3 → ℝ) (j : Fin 3) : (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
  (w i - z i) • LinearMap.proj j - (w j - z j) • LinearMap.proj i

lemma linePlane_apply (i : Fin 3) (z w : Fin 3 → ℝ) (j : Fin 3) (x : Fin 3 → ℝ) :
    linePlane i z w j x = (w i - z i) * x j - (w j - z j) * x i := by simp [linePlane]

lemma linePlane_pt (i : Fin 3) (z w : Fin 3 → ℝ) (j : Fin 3) (r : ℝ) :
    linePlane i z w j (pt z w r) = linePlane i z w j z := by
  simp only [linePlane_apply, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

lemma exists_pt_of_linePlane {i : Fin 3} {z w x : Fin 3 → ℝ} (hi : w i ≠ z i)
    (h : ∀ j, linePlane i z w j x = linePlane i z w j z) : ∃ r, x = pt z w r := by
  have hd : w i - z i ≠ 0 := sub_ne_zero.2 hi
  refine ⟨(x i - z i) / (w i - z i), funext fun j => mul_left_cancel₀ hd ?_⟩
  have h1 := h j
  have h2 : (x i - z i) / (w i - z i) * (w i - z i) = x i - z i := div_mul_cancel₀ _ hd
  simp only [linePlane_apply] at h1
  simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  linear_combination h1 - (w j - z j) * h2

lemma pt_injective' {z w : Fin 3 → ℝ} (h : z ≠ w) : Function.Injective (pt z w) := fun r s e => by
  have : (r - s) • (w - z) = 0 := by
    have e' : (r - s) • (w - z) = pt z w r - pt z w s := by unfold pt; module
    rw [e', e, sub_self]
  exact sub_eq_zero.1 ((smul_eq_zero.1 this).resolve_right (sub_ne_zero.2 h.symm))

/-- `mem_hull_plane` for a set on one side of the plane. -/
lemma mem_hull_side {A : Set (Fin 3 → ℝ)} {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ}
    (hA : (∀ a ∈ A, ψ a ≤ c) ∨ ∀ a ∈ A, c ≤ ψ a) {x : Fin 3 → ℝ} (h : x ∈ convexHull ℝ A) (hx : ψ x = c) :
    x ∈ convexHull ℝ {a ∈ A | ψ a = c} := by
  rcases hA with hA | hA
  · exact mem_hull_plane hA h hx.ge
  · have := mem_hull_plane (φ := -ψ) (c := -c) (A := A) (fun a ha => by simpa using hA a ha) h (by simp [hx])
    simpa using this

variable {S T : Type}

/-- **A point of a line that no triangle crosses is a vertex, or it is on an edge in this line.** -/
lemma Triangles.exists_edge_on_line (Q : Triangles S) {i : Fin 3} {z w x : Fin 3 → ℝ} (hi : w i ≠ z i)
    (side : ∀ j t, (∀ k, linePlane i z w j (Q.P t k) ≤ linePlane i z w j z) ∨
      ∀ k, linePlane i z w j z ≤ linePlane i z w j (Q.P t k)) (hx : ∀ j, linePlane i z w j x = linePlane i z w j z)
    {t : S} (ht : x ∈ convexHull ℝ (Set.range (Q.P t))) :
    (∃ k, x = Q.P t k) ∨ ∃ k, x ∈ segment ℝ (Q.P t k) (Q.P t (k + 1)) ∧
      (∃ r, Q.P t k = pt z w r) ∧ ∃ r, Q.P t (k + 1) = pt z w r := by
  have hzw : z ≠ w := fun h => hi (by rw [h])
  have h1 : x ∈ convexHull ℝ {a ∈ Set.range (Q.P t) | ∀ j, linePlane i z w j a = linePlane i z w j z} := by
    have s : ∀ (j : Fin 3) (A : Set (Fin 3 → ℝ)), A ⊆ Set.range (Q.P t) →
        (∀ a ∈ A, linePlane i z w j a ≤ linePlane i z w j z) ∨ ∀ a ∈ A, linePlane i z w j z ≤ linePlane i z w j a :=
      fun j A hA => (side j t).imp (fun h a ha => by obtain ⟨k, rfl⟩ := hA ha; exact h k)
        fun h a ha => by obtain ⟨k, rfl⟩ := hA ha; exact h k
    have a1 := mem_hull_side (s 0 _ subset_rfl) ht (hx 0)
    have a2 := mem_hull_side (s 1 _ (Set.sep_subset _ _)) a1 (hx 1)
    have a3 := mem_hull_side (s 2 _ ((Set.sep_subset _ _).trans (Set.sep_subset _ _))) a2 (hx 2)
    refine convexHull_mono ?_ a3
    rintro a ⟨⟨⟨h, h0⟩, h1⟩, h2⟩
    exact ⟨h, Fin.forall_fin_succ.2 ⟨h0, Fin.forall_fin_two.2 ⟨h1, h2⟩⟩⟩
  -- not all three vertices are on the line
  obtain ⟨k, hk⟩ : ∃ k, ¬ ∀ j, linePlane i z w j (Q.P t k) = linePlane i z w j z := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨a, ha⟩ := exists_pt_of_linePlane hi (hcon 0)
    obtain ⟨b, hb⟩ := exists_pt_of_linePlane hi (hcon 1)
    obtain ⟨c, hc⟩ := exists_pt_of_linePlane hi (hcon 2)
    obtain ⟨h1, h2⟩ := Q.frame t (c - a) (-(b - a)) (by rw [ha, hb, hc]; unfold pt; module)
    have : a = b := by linarith
    exact absurd (Q.injective t (ha.trans (this ▸ hb.symm))) (by decide)
  have sub : {a ∈ Set.range (Q.P t) | ∀ j, linePlane i z w j a = linePlane i z w j z} ⊆ {Q.P t (k + 1), Q.P t (k + 1 + 1)} := by
    rintro _ ⟨⟨l, rfl⟩, h⟩
    rcases (by decide : ∀ n k : Fin 3, k = n ∨ k = n + 1 ∨ k = n + 1 + 1) k l with rfl | rfl | rfl
    exacts [(hk h).elim, Or.inl rfl, Or.inr rfl]
  by_cases hp : ∀ j, linePlane i z w j (Q.P t (k + 1)) = linePlane i z w j z
  · by_cases hq : ∀ j, linePlane i z w j (Q.P t (k + 1 + 1)) = linePlane i z w j z
    · refine Or.inr ⟨k + 1, ?_, exists_pt_of_linePlane hi hp, exists_pt_of_linePlane hi hq⟩
      rw [← convexHull_pair]; exact convexHull_mono sub h1
    · refine Or.inl ⟨k + 1, ?_⟩
      have := convexHull_mono (t := {Q.P t (k + 1)}) (fun a ha => (sub ha).resolve_right fun h => hq (h ▸ ha.2)) h1
      rwa [convexHull_singleton] at this
  · refine Or.inl ⟨k + 1 + 1, ?_⟩
    have := convexHull_mono (t := {Q.P t (k + 1 + 1)}) (fun a ha => (sub ha).resolve_left fun h => hp (h ▸ ha.2)) h1
    rwa [convexHull_singleton] at this

/-- **A segment on a line that no triangle crosses is an edge**, when no vertex is inside the segment and its ends are not
inside edges. -/
lemma Triangles.edge_of_planes (Q : Triangles S) {i : Fin 3} {z w a b : Fin 3 → ℝ} (hi : w i ≠ z i)
    (side : ∀ j t, (∀ k, linePlane i z w j (Q.P t k) ≤ linePlane i z w j z) ∨
      ∀ k, linePlane i z w j z ≤ linePlane i z w j (Q.P t k)) {α β : ℝ} (hαβ : α < β) (ha : a = pt z w α) (hb : b = pt z w β)
    (hn : ∀ t k, Q.P t k ∉ openSegment ℝ a b)
    (ha' : ∀ t k, a ∉ openSegment ℝ (Q.P t k) (Q.P t (k + 1))) (hb' : ∀ t k, b ∉ openSegment ℝ (Q.P t k) (Q.P t (k + 1)))
    (hc : ∃ t, pt z w ((α + β) / 2) ∈ convexHull ℝ (Set.range (Q.P t))) :
    ∃ t k, (Q.P t k = a ∧ Q.P t (k + 1) = b) ∨ (Q.P t k = b ∧ Q.P t (k + 1) = a) := by
  have hzw : z ≠ w := fun h => hi (by rw [h])
  have inj := pt_injective' hzw
  have op : ∀ {r s q : ℝ}, r < q → q < s → pt z w q ∈ openSegment ℝ (pt z w r) (pt z w s) := fun {r s q} h1 h2 => by
    have hrs : 0 < s - r := by linarith
    have e1 : (q - r) / (s - r) * (s - r) = q - r := div_mul_cancel₀ _ hrs.ne'
    refine ⟨1 - (q - r) / (s - r), (q - r) / (s - r), ?_, div_pos (by linarith) hrs, by ring, ?_⟩
    · rw [sub_pos, div_lt_one hrs]; linarith
    · have : q = r + (q - r) / (s - r) * (s - r) := by rw [e1]; ring
      nth_rewrite 3 [this]
      unfold pt; module
  obtain ⟨t, ht⟩ := hc
  rcases Q.exists_edge_on_line hi side (linePlane_pt i z w · _) ht with ⟨k, h⟩ | ⟨k, h, ⟨r, hr⟩, s, hs⟩
  · exact (hn t k (by rw [← h, ha, hb]; exact op (by linarith) (by linarith))).elim
  have key : ∀ {r s : ℝ}, (∀ q, r < q → q < s → pt z w q ≠ a ∧ pt z w q ≠ b) → (r ≤ α ∨ β ≤ r) → (s ≤ α ∨ β ≤ s) →
      pt z w ((α + β) / 2) ∈ segment ℝ (pt z w r) (pt z w s) → r ≤ s → r = α ∧ s = β := by
    rintro r s h1 h2 h3 ⟨u, v, hu, hv, huv, h4⟩ hrs
    have h5 : u * r + v * s = (α + β) / 2 := inj (by rw [← h4]; obtain rfl : u = 1 - v := by linarith
                                                     unfold pt; module)
    have h6 : r ≤ (α + β) / 2 := by
      have e1 : u * r + v * r = r := by rw [← add_mul, huv, one_mul]
      have := mul_le_mul_of_nonneg_left hrs hv
      linarith
    have h7 : (α + β) / 2 ≤ s := by
      have e1 : u * s + v * s = s := by rw [← add_mul, huv, one_mul]
      have := mul_le_mul_of_nonneg_left hrs hu
      linarith
    have h8 : r ≤ α := h2.resolve_right fun h => by linarith
    have h9 : β ≤ s := h3.resolve_left fun h => by linarith
    refine ⟨le_antisymm h8 (not_lt.1 fun h => (h1 α h (by linarith)).1 ha.symm),
      le_antisymm (not_lt.1 fun h => (h1 β (by linarith) h).2 hb.symm) h9⟩
  have out : ∀ {q n}, Q.P t n = pt z w q → q ≤ α ∨ β ≤ q := fun {q n} h => by
    by_contra hcon
    push_neg at hcon
    exact hn t n (by rw [h, ha, hb]; exact op hcon.1 hcon.2)
  refine ⟨t, k, ?_⟩
  rcases le_total r s with hrs | hrs
  · obtain ⟨rfl, rfl⟩ := key (fun q h1 h2 => ⟨fun h => ha' t k (by rw [← h, hr, hs]; exact op h1 h2),
      fun h => hb' t k (by rw [← h, hr, hs]; exact op h1 h2)⟩) (out hr) (out hs) (by rw [← hr, ← hs]; exact h) hrs
    exact Or.inl ⟨hr.trans ha.symm, hs.trans hb.symm⟩
  · obtain ⟨rfl, rfl⟩ := key (fun q h1 h2 => ⟨fun h => ha' t k (by rw [← h, hr, hs, openSegment_symm]; exact op h1 h2),
      fun h => hb' t k (by rw [← h, hr, hs, openSegment_symm]; exact op h1 h2)⟩) (out hs) (out hr)
      (by rw [← hr, ← hs, segment_symm]; exact h) hrs
    exact Or.inr ⟨hr.trans hb.symm, hs.trans ha.symm⟩

/-! ### Surfaces and their subdivisions -/

/-- **A triangulated disc in space.** (`eul` is twice the Euler characteristic.) -/
structure Triangles.TriDisc [Fintype T] [DecidableEq T] (Δ : Triangles T) : Prop where
  conn : Conn Δ.P univ
  bdne : (bd Δ.P univ).Nonempty
  euler : eul Δ.P univ = 2
  fan : ∀ v, FanOn Δ.P univ v

section Disc

variable [Fintype T] [DecidableEq T] {Δ : Triangles T}

lemma Triangles.TriDisc.shell (h : Δ.TriDisc) : Shell Δ.P univ :=
  (eul_le_two Δ.injective Δ.coh h.conn (free_of_bd h.bdne)).2 h.euler

lemma Triangles.TriDisc.isLoop (h : Δ.TriDisc) : IsLoop (bd Δ.P univ) :=
  (isBallPair_of_shell Δ.isTriangulated h.shell).1.isLoop h.bdne

lemma Triangles.TriDisc.isBallPair (h : Δ.TriDisc) : IsBallPair ℝ 2 (area ℝ Δ.P univ) (edgeUnion ℝ (bd Δ.P univ)) :=
  (isBallPair_of_shell Δ.isTriangulated h.shell).2

/-- The fans of `FanOn` as chains. -/
lemma Triangles.exists_chain [Fintype S] (Q : Triangles S) (hf : ∀ v, FanOn Q.P univ v) (v : Fin 3 → ℝ) (i j : S)
    (hi : ∃ k, Q.P i k = v) (hj : ∃ k, Q.P j k = v) : Relation.ReflTransGen (Triangles.Fan Q.P v) i j := by
  have hR := Set.toFinite {j | Relation.ReflTransGen (Triangles.Fan Q.P v) i j}
  exact hR.mem_toFinset.1 (hf v hR.toFinset (subset_univ _) ⟨i, hR.mem_toFinset.2 .refl, hi⟩
    (fun a ha b _ hab => hR.mem_toFinset.2 (.tail (hR.mem_toFinset.1 ha) hab)) j (mem_univ _) hj)

lemma Triangles.TriSphere.exists_surface [Fintype S] [DecidableEq S] {Q : Triangles S} (hQ : Q.TriSphere) :
    ∃ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (R : SeifertSurface L), L.dedges = ∅ ∧ R.Simple ∧ R.Connected ∧ R.euler = 2 ∧
      area ℝ R.triangles.P univ = area ℝ Q.P univ ∧ ∀ t, ∃ u, openTri (R.triangles.P t) ⊆ openTri (Q.P u) := by
  obtain ⟨L, hL⟩ := Q.exists_link (F := ∅) (empty_subset _) (fun h => absurd h (notMem_empty _))
    (fun h => absurd h (notMem_empty _)) (fun h => absurd h (notMem_empty _))
    (fun h => absurd h (notMem_empty _))
  let R := Q.surface (Q.exists_chain hQ.fan) (hL.trans (by rw [hQ.closed]))
  refine ⟨L, R, by simpa using hL, fun t u h => hQ.simple t u ?_, Q.connected_surface _ _ hQ.conn, ?_, rfl, fun t => ⟨t, subset_rfl⟩⟩
  · ext x
    constructor
    · rintro ⟨k, rfl⟩
      obtain ⟨l, hl⟩ := (h (Q.tri t k)).1 ⟨k, rfl⟩
      exact ⟨l, congrArg Subtype.val hl⟩
    · rintro ⟨k, rfl⟩
      obtain ⟨l, hl⟩ := (h (Q.tri u k)).2 ⟨k, rfl⟩
      exact ⟨l, congrArg Subtype.val hl⟩
  · have := Q.eul_surface (Q.exists_chain hQ.fan) (hL.trans (by rw [hQ.closed]))
    rw [hQ.euler] at this
    change 2 * R.euler = 4 at this
    omega

lemma Triangles.TriSphere.of_surface {L : PolygonalLink ℝ (Fin 3 → ℝ)} {R : SeifertSurface L} [DecidableEq R.T]
    (hL : L.dedges = ∅) (hs : R.Simple) (hc : R.Connected) (he : R.euler = 2) : R.triangles.TriSphere := by
  refine ⟨R.conn_triangles hc, eq_empty_of_forall_notMem fun x hx => ?_, ?_, R.fanOn_triangles, fun t u h => hs t u fun v => ?_⟩
  · have : x ∈ L.dedges := by rw [← R.bd_triangles]; exact mem_coe.2 hx
    rw [hL] at this; exact this
  · rw [R.eul_triangles, he]; norm_num
  · have key : ∀ t, Bisect.Has R.tri t v ↔ R.pos v ∈ Set.range (R.triangles.P t) := fun t =>
      ⟨fun ⟨k, hk⟩ => ⟨k, congrArg R.pos hk⟩, fun ⟨k, hk⟩ => ⟨k, R.pos_injective hk⟩⟩
    rw [key, key, h]

lemma Triangles.TriDisc.exists_surface (hΔ : Δ.TriDisc) :
    ∃ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (R : SeifertSurface L), L.dedges = (bd Δ.P univ : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) ∧
      R.Simple ∧ R.Connected ∧ R.euler = 1 ∧ area ℝ R.triangles.P univ = area ℝ Δ.P univ ∧
        ∀ t, ∃ u, openTri (R.triangles.P t) ⊆ openTri (Δ.P u) := by
  have hC := hΔ.isLoop
  obtain ⟨L, hL⟩ := Δ.exists_link (F := bd Δ.P univ) (fun e h => (mem_bd.1 h).1) hC.out hC.next
    (fun h => hC.prev h) (fun h h' => (mem_bd.1 h).2 (mem_bd.1 h').1)
  let R := Δ.surface (Δ.exists_chain hΔ.fan) hL
  have hc : R.Connected := Δ.connected_surface _ _ hΔ.conn
  refine ⟨L, R, hL, hc.simple (by rw [hL]; exact hΔ.bdne), hc, ?_, rfl, fun t => ⟨t, subset_rfl⟩⟩
  have := Δ.eul_surface (Δ.exists_chain hΔ.fan) hL
  rw [hΔ.euler] at this
  change 2 * R.euler = 2 at this
  omega

lemma Triangles.TriDisc.of_surface {L : PolygonalLink ℝ (Fin 3 → ℝ)} {R : SeifertSurface L} [DecidableEq R.T]
    (hL : L.dedges.Nonempty) (hc : R.Connected) (he : R.euler = 1) : R.triangles.TriDisc := by
  refine ⟨R.conn_triangles hc, ?_, ?_, R.fanOn_triangles⟩
  · obtain ⟨x, hx⟩ := hL
    rw [← R.bd_triangles] at hx
    exact ⟨x, mem_coe.1 hx⟩
  · rw [R.eul_triangles, he]; norm_num

lemma SeifertSurface.Refined.area_eq {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {R : SeifertSurface L} {R' : SeifertSurface L'}
    (r : SeifertSurface.Refined R R') : area ℝ R'.triangles.P univ = area ℝ R.triangles.P univ := by
  refine Set.Subset.antisymm (Set.iUnion₂_subset fun i _ => ?_) (Set.iUnion₂_subset fun j _ z hz => ?_)
  · obtain ⟨j, hj⟩ := r.hull i
    exact (convexHull_min (by rintro _ ⟨k, rfl⟩; exact hj k) (convex_convexHull ℝ _)).trans
      (Set.subset_biUnion_of_mem (u := fun j => convexHull ℝ (Set.range (R.triangles.P j))) (mem_univ j))
  · obtain ⟨i, hi⟩ := r.cover j z hz
    exact Set.mem_iUnion₂.2 ⟨i, mem_univ _, hi⟩

end Disc

/-- **The edges of a subdivision cover the edges of the link.** (As `SubdividedBy.cover`, for any link.) -/
lemma SubdividedBy.exists_cover {L K : PolygonalLink ℝ (Fin 3 → ℝ)} (h : SubdividedBy L K) {a b : Fin 3 → ℝ}
    (hab : (a, b) ∈ L.dedges) {s : ℝ} (s0 : 0 ≤ s) (s1 : s < 1) :
    ∃ τ τ', 0 ≤ τ ∧ τ ≤ s ∧ s < τ' ∧ τ' ≤ 1 ∧ (pt a b τ, pt a b τ') ∈ K.dedges := by
  have inj := pt_injective' (PolygonalLink.dedges_ne hab)
  -- an edge of the subdivision from a point of `[a, b)`
  have next : ∀ {τ : ℝ}, 0 ≤ τ → τ < 1 → pt a b τ ∈ vset K →
      ∃ τ', τ < τ' ∧ τ' ≤ 1 ∧ (pt a b τ, pt a b τ') ∈ K.dedges := by
    rintro τ t0 t1 ⟨⟨x, y⟩, hxy, rfl⟩
    obtain ⟨a', b', hab', κ, κ', h0, h1, h2, e1, e2⟩ := h.edge _ hxy
    simp only at e1 e2
    have hee : (a, b) = (a', b') := by
      by_contra hne
      rcases L.dedges_meet hab hab' hne (pt_mem t0 t1.le) (e1 ▸ pt_mem h0 (by linarith)) with
        ⟨h3, -⟩ | ⟨-, h3⟩
      · have := inj (h3.trans pt_one.symm); linarith
      · have h4 : pt a' b' κ = b' := e1.symm.trans h3
        have h5 : (1 - κ) • (b' - a') = 0 := by
          have : b' - pt a' b' κ = (1 - κ) • (b' - a') := by unfold pt; module
          rw [← this, h4, sub_self]
        have h6 : b' = a' := sub_eq_zero.1 ((smul_eq_zero.1 h5).resolve_left (by linarith))
        exact PolygonalLink.dedges_ne hab' h6.symm
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hee
    exact ⟨κ', by rw [inj e1]; exact h1, h2, e2 ▸ hxy⟩
  -- the last vertex of the subdivision before the point
  have hfin : {τ : ℝ | 0 ≤ τ ∧ τ ≤ s ∧ pt a b τ ∈ vset K}.Finite :=
    ((vset_finite K).preimage fun x _ y _ e => inj e).subset fun τ hτ => hτ.2.2
  obtain ⟨q, hq⟩ := h.vtx _ hab
  obtain ⟨τ, ⟨t0, t1, t2⟩, hmax⟩ := hfin.exists_maximal
    ⟨0, le_rfl, s0, by rw [pt_zero]; exact ⟨_, hq, rfl⟩⟩
  obtain ⟨τ', h1, h2, h3⟩ := next t0 (by linarith) t2
  refine ⟨τ, τ', t0, t1, ?_, h2, h3⟩
  by_contra hc; push_neg at hc
  have := hmax ⟨by linarith, hc, end_mem_vset h3⟩ h1.le
  linarith

lemma pt_mem_segment {a b : Fin 3 → ℝ} {τ τ' s : ℝ} (h0 : τ ≤ s) (h1 : s ≤ τ') (h : τ < τ') :
    pt a b s ∈ segment ℝ (pt a b τ) (pt a b τ') := by
  have hd : 0 < τ' - τ := by linarith
  have e1 : (s - τ) / (τ' - τ) * (τ' - τ) = s - τ := div_mul_cancel₀ _ hd.ne'
  refine ⟨1 - (s - τ) / (τ' - τ), (s - τ) / (τ' - τ), ?_, div_nonneg (by linarith) hd.le, by ring, ?_⟩
  · rw [sub_nonneg, div_le_one hd]; linarith
  · have : s = τ + (s - τ) / (τ' - τ) * (τ' - τ) := by rw [e1]; ring
    nth_rewrite 3 [this]
    unfold pt; module

/-- **Two triangulations that fit along the boundary of a disc.** If the boundary of a triangulated disc lies on a
triangulated sphere, then both have subdivisions such that the boundary edges of the disc are edges of the sphere. -/
theorem Triangles.TriSphere.exists_sync [Fintype S] [DecidableEq S] [Fintype T] [DecidableEq T] {Q : Triangles S}
    (hQ : Q.TriSphere) {Δ : Triangles T} (hΔ : Δ.TriDisc) (hJ : edgeUnion ℝ (bd Δ.P univ) ⊆ area ℝ Q.P univ) :
    ∃ (S' T' : Type) (_ : Fintype S') (_ : DecidableEq S') (_ : Fintype T') (_ : DecidableEq T')
      (Q' : Triangles S') (Δ' : Triangles T'), Q'.TriSphere ∧ Δ'.TriDisc ∧ area ℝ Q'.P univ = area ℝ Q.P univ ∧
        area ℝ Δ'.P univ = area ℝ Δ.P univ ∧ edgeUnion ℝ (bd Δ'.P univ) = edgeUnion ℝ (bd Δ.P univ) ∧
          (∀ a b, (a, b) ∈ bd Δ'.P univ → (a, b) ∈ dirs Q'.P univ ∧ (b, a) ∈ dirs Q'.P univ) ∧
            (∀ t, ∃ u, openTri (Q'.P t) ⊆ openTri (Q.P u)) ∧ ∀ t, ∃ u, openTri (Δ'.P t) ⊆ openTri (Δ.P u) := by
  obtain ⟨L, R, hL, hs, hc, he, hA, hR'⟩ := hQ.exists_surface
  obtain ⟨K, F, hK, fs, fc, fe, fA, hF'⟩ := hΔ.exists_surface
  -- the planes through the boundary edges
  have hi : ∀ e : (Fin 3 → ℝ) × (Fin 3 → ℝ), ∃ i, e ∈ K.dedges → e.2 i ≠ e.1 i := fun e => by
    by_cases h : e ∈ K.dedges
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 (PolygonalLink.dedges_ne (a := e.1) (b := e.2) h)
      exact ⟨i, fun _ => hi.symm⟩
    · exact ⟨0, fun h' => (h h').elim⟩
  choose i hi using hi
  set P : List (((Fin 3 → ℝ) →ₗ[ℝ] ℝ) × ℝ) := ((bd Δ.P univ) ×ˢ (univ : Finset (Fin 3))).toList.map
    fun x => (linePlane (i x.1) x.1.1 x.1.2 x.2, linePlane (i x.1) x.1.1 x.1.2 x.2 x.1.1) with hP
  obtain ⟨L₁, R₁, r₁, o₁⟩ := SeifertSurface.exists_oneSides P R hs
  obtain ⟨K₁, F₁, f₁, -⟩ := SeifertSurface.exists_oneSides [] F fs
  obtain ⟨L₂, R₂, r₂, o₂, -⟩ := SeifertSurface.exists_vertices (Set.finite_range F₁.pos) R₁ r₁.simple
  obtain ⟨K₂, F₂, f₂, p₂, q₂⟩ := SeifertSurface.exists_vertices (Set.finite_range R₂.pos) F₁ f₁.simple
  have r := r₁.trans r₂
  have f := f₁.trans f₂
  have hL₂ : L₂.dedges = ∅ := Set.eq_empty_of_forall_notMem fun x hx => by
    obtain ⟨a, b, h, -⟩ := r.sub.edge x hx
    rw [hL] at h; exact h
  have hK₂ : K₂.dedges.Nonempty := by
    obtain ⟨x, hx⟩ := hΔ.bdne
    obtain ⟨y, hy⟩ := f.sub.vtx x (by rw [hK]; exact mem_coe.2 hx)
    exact ⟨_, hy⟩
  have dR : DecidableEq R₂.T := (Fintype.equivFin R₂.T).decidableEq
  have dF : DecidableEq F₂.T := (Fintype.equivFin F₂.T).decidableEq
  have hQ' : R₂.triangles.TriSphere := .of_surface hL₂ r.simple (r.conn hc) (r.euler.trans he)
  have hΔ' : F₂.triangles.TriDisc := .of_surface hK₂ (f.conn fc) (f.euler.trans fe)
  have hbd : ∀ {x}, x ∈ bd F₂.triangles.P univ ↔ x ∈ K₂.dedges := fun {x} => by
    rw [← F₂.bd_triangles]; exact mem_coe.symm
  refine ⟨R₂.T, F₂.T, R₂.fT, dR, F₂.fT, dF, R₂.triangles, F₂.triangles, hQ', hΔ', r.area_eq.trans hA, f.area_eq.trans fA, ?_, ?_, fun t => ?_, fun t => ?_⟩
  · refine Set.Subset.antisymm (fun x hx => ?_) fun x hx => ?_
    · obtain ⟨y, hy, hx⟩ := Set.mem_iUnion₂.1 hx
      obtain ⟨a, b, hab, τ, τ', h0, h1, h2, e1, e2⟩ := f.sub.edge y (hbd.1 hy)
      refine Set.mem_iUnion₂.2 ⟨(a, b), mem_coe.1 (hK ▸ hab), ?_⟩
      exact (convex_segment a b).segment_subset (e1 ▸ pt_mem h0 (by linarith)) (e2 ▸ pt_mem (by linarith) h2) hx
    · obtain ⟨⟨a, b⟩, hab, hx⟩ := Set.mem_iUnion₂.1 hx
      have hab' : (a, b) ∈ K.dedges := by rw [hK]; exact mem_coe.2 hab
      obtain ⟨u, v, hu, hv, huv, rfl⟩ := hx
      have e : u • a + v • b = pt a b v := by obtain rfl : u = 1 - v := by linarith
                                              unfold pt; module
      simp only [e]
      rcases (show v ≤ 1 by linarith).lt_or_eq with h1 | rfl
      · obtain ⟨τ, τ', h2, h3, h4, h5, h6⟩ := f.sub.exists_cover hab' hv h1
        exact Set.mem_iUnion₂.2 ⟨_, hbd.2 h6, pt_mem_segment h3 h4.le (by linarith)⟩
      · obtain ⟨c, hc⟩ := hΔ.isLoop.next hab
        obtain ⟨y, hy⟩ := f.sub.vtx (b, c) (by rw [hK]; exact mem_coe.2 hc)
        rw [pt_one]
        exact Set.mem_iUnion₂.2 ⟨_, hbd.2 hy, left_mem_segment ℝ b y⟩
  · intro a b hab
    obtain ⟨z, w, hzw, τ, τ', h0, h1, h2, e1, e2⟩ := f.sub.edge _ (hbd.1 hab)
    simp only at e1 e2
    have side : ∀ j t, (∀ k, linePlane (i (z, w)) z w j (R₂.triangles.P t k) ≤ linePlane (i (z, w)) z w j z) ∨
        ∀ k, linePlane (i (z, w)) z w j z ≤ linePlane (i (z, w)) z w j (R₂.triangles.P t k) := fun j =>
      (o₁ (linePlane (i (z, w)) z w j, linePlane (i (z, w)) z w j z) (List.mem_map.2
        ⟨((z, w), j), mem_toList.2 (mem_product.2 ⟨mem_coe.1 (hK ▸ hzw), mem_univ j⟩), rfl⟩)).refined r₂
    obtain ⟨t, -, k, hk⟩ := mem_dirs.1 (mem_bd.1 hab).1
    have k1 : F₂.pos (F₂.tri t k) = a := (Prod.ext_iff.1 hk).1
    have k2 : F₂.pos (F₂.tri t (k + 1)) = b := (Prod.ext_iff.1 hk).2
    have nin : ∀ v, ∀ u l, F₂.pos v ∉ openSegment ℝ (R₂.triangles.P u l) (R₂.triangles.P u (l + 1)) := by
      intro v u l
      rcases q₂ ⟨v, rfl⟩ with h | ⟨w, hw⟩
      · exact o₂ _ ⟨u, l, rfl⟩ _ h
      · obtain ⟨u', l', h⟩ := R₂.range_pos.1 ⟨w, rfl⟩
        rw [← hw, ← h]
        exact R₂.triangles.vertex_notMem_openSegment u' u l' l
    have hmid : ∃ t, pt z w ((τ + τ') / 2) ∈ convexHull ℝ (Set.range (R₂.triangles.P t)) := by
      have h3 : pt z w ((τ + τ') / 2) ∈ area ℝ R₂.triangles.P univ := by
        rw [r.area_eq, hA]
        exact hJ (Set.mem_iUnion₂.2 ⟨(z, w), mem_coe.1 (hK ▸ hzw), pt_mem (by linarith) (by linarith)⟩)
      obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 h3
      exact ⟨t, ht⟩
    obtain ⟨u, l, h3⟩ := R₂.triangles.edge_of_planes (hi _ hzw) side h1 e1 e2
      (fun u l => p₂ (a, b) ⟨t, k, hk.symm⟩ _ (by obtain ⟨v, hv⟩ := R₂.range_pos.2 ⟨u, l, rfl⟩; exact ⟨v, hv⟩))
      (by rw [← k1]; exact nin _) (by rw [← k2]; exact nin _) hmid
    have cl : ∀ {x y}, (x, y) ∈ dirs R₂.triangles.P univ → (y, x) ∈ dirs R₂.triangles.P univ := fun {x y} h => by
      by_contra h'
      have : (x, y) ∈ bd R₂.triangles.P univ := mem_bd.2 ⟨h, h'⟩
      rw [hQ'.closed] at this
      exact notMem_empty _ this
    have hd : (R₂.triangles.P u l, R₂.triangles.P u (l + 1)) ∈ dirs R₂.triangles.P univ := mem_dirs.2 ⟨u, mem_univ _, l, rfl⟩
    rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;> rw [h3, h4] at hd
    exacts [⟨hd, cl hd⟩, ⟨cl hd, hd⟩]
  · obtain ⟨u, hu⟩ := r.hull t
    obtain ⟨v, hv⟩ := hR' u
    exact ⟨v, (openTri_subset_of_hull (R₂.triangles.frame t) (by rintro _ ⟨k, rfl⟩; exact hu k)).trans hv⟩
  · obtain ⟨u, hu⟩ := f.hull t
    obtain ⟨v, hv⟩ := hF' u
    exact ⟨v, (openTri_subset_of_hull (F₂.triangles.frame t) (by rintro _ ⟨k, rfl⟩; exact hu k)).trans hv⟩

/-- A part of a triangulation with the properties of a disc is a disc. -/
lemma Triangles.TriDisc.part [DecidableEq S] {Q : Triangles S} {X : Finset S} (hc : Conn Q.P X) (hb : (bd Q.P X).Nonempty)
    (he : eul Q.P X = 2) (hf : ∀ v, FanOn Q.P X v) : (Q.part X).TriDisc ∧ area ℝ (Q.part X).P univ = area ℝ Q.P X ∧
      bd (Q.part X).P univ = bd Q.P X := by
  have e : (Q.part X).P = att X Q.P := rfl
  have b : bd (Q.part X).P univ = bd Q.P X := by rw [e, bd_att, image_univ_att]
  refine ⟨⟨conn_att hc, by rw [b]; exact hb, by rw [e, eul_att, image_univ_att, he], fun v => fanOn_att (hf v)⟩, ?_, b⟩
  ext x
  simp only [area, Set.mem_iUnion, exists_prop]
  exact ⟨fun ⟨s, _, h⟩ => ⟨s.1, s.2, h⟩, fun ⟨s, hs, h⟩ => ⟨⟨s, hs⟩, mem_univ _, h⟩⟩

/-- **Cutting a sphere along a disc.** Let a triangulated disc meet a triangulated sphere exactly in its boundary. This boundary
divides the sphere into two discs, and each of them forms a sphere with the given disc. -/
theorem Triangles.TriSphere.exists_cut_disc [Fintype S] [DecidableEq S] [Fintype T] [DecidableEq T] {Q : Triangles S}
    (hQ : Q.TriSphere) {Δ : Triangles T} (hΔ : Δ.TriDisc) (hJ : edgeUnion ℝ (bd Δ.P univ) ⊆ area ℝ Q.P univ)
    (hI : area ℝ Q.P univ ∩ area ℝ Δ.P univ ⊆ edgeUnion ℝ (bd Δ.P univ)) :
    ∃ (S₁ S₂ S₃ S₄ : Type) (_ : Fintype S₁) (_ : DecidableEq S₁) (_ : Fintype S₂) (_ : DecidableEq S₂)
      (_ : Fintype S₃) (_ : DecidableEq S₃) (_ : Fintype S₄) (_ : DecidableEq S₄)
      (X : Triangles S₁) (Y : Triangles S₂) (Q₁ : Triangles S₃) (Q₂ : Triangles S₄),
      X.TriDisc ∧ Y.TriDisc ∧ Q₁.TriSphere ∧ Q₂.TriSphere ∧ area ℝ X.P univ ∪ area ℝ Y.P univ = area ℝ Q.P univ ∧
        area ℝ X.P univ ∩ area ℝ Y.P univ ⊆ edgeUnion ℝ (bd Δ.P univ) ∧
        edgeUnion ℝ (bd X.P univ) = edgeUnion ℝ (bd Δ.P univ) ∧ edgeUnion ℝ (bd Y.P univ) = edgeUnion ℝ (bd Δ.P univ) ∧
        area ℝ Q₁.P univ = area ℝ X.P univ ∪ area ℝ Δ.P univ ∧ area ℝ Q₂.P univ = area ℝ Y.P univ ∪ area ℝ Δ.P univ ∧
        (∀ t, (∃ u, openTri (Q₁.P t) ⊆ openTri (Q.P u)) ∨ ∃ u, openTri (Q₁.P t) ⊆ openTri (Δ.P u)) ∧
        ∀ t, (∃ u, openTri (Q₂.P t) ⊆ openTri (Q.P u)) ∨ ∃ u, openTri (Q₂.P t) ⊆ openTri (Δ.P u) := by
  obtain ⟨S', T', _, _, _, _, Q', Δ', hQ', hΔ', hA, hB, hC, hed, oQ, oΔ⟩ := hQ.exists_sync hΔ hJ
  rw [← hA, ← hB, ← hC] at hI
  rw [← hA, ← hB, ← hC]
  clear hA hB hC hJ hQ hΔ
  set C := bd Δ'.P univ with hCdef
  have hC : IsLoop C := hΔ'.isLoop
  have hCs : ∀ a b, (a, b) ∈ C → (b, a) ∉ C := fun a b h h' => (mem_bd.1 h).2 (mem_bd.1 h').1
  obtain ⟨X, hbX, hcX, heX, hcY, heY, hXY⟩ := Q'.exists_sides hQ'.conn hQ'.closed hQ'.euler hC
    (fun e he => (hed e.1 e.2 he).1) hCs
  set Y := univ \ X with hY
  have hbY : bd Q'.P Y = C.image Prod.swap := by rw [hY, bd_sdiff Q'.coh hQ'.closed (subset_univ _), hbX]
  have hC' := hC.swap
  have hfst : (C.image Prod.swap).image Prod.fst = C.image Prod.fst := by
    ext v
    constructor
    · intro h
      obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 h
      obtain ⟨d, hd⟩ := hC.next (mem_image_swap.1 h1)
      exact mem_image.2 ⟨_, hd, rfl⟩
    · intro h
      obtain ⟨⟨v, a⟩, h1, rfl⟩ := mem_image.1 h
      obtain ⟨d, hd⟩ := hC.prev h1
      exact mem_image.2 ⟨(v, d), mem_image_swap.2 hd, rfl⟩
  -- a common point is on a boundary edge, and its place in the triangles follows from this edge
  have key : ∀ s t x, x ∈ convexHull ℝ (Set.range (Q'.P s)) → x ∈ convexHull ℝ (Set.range (Δ'.P t)) →
      ∃ a b, (a, b) ∈ C ∧ x ∈ convexHull ℝ (Set.range (Q'.P s) ∩ {a, b}) ∧ x ∈ convexHull ℝ (Set.range (Δ'.P t) ∩ {a, b}) := by
    intro s t x h1 h2
    obtain ⟨⟨a, b⟩, hab, hx⟩ := Set.mem_iUnion₂.1 (hI ⟨Set.mem_iUnion₂.2 ⟨s, mem_univ _, h1⟩, Set.mem_iUnion₂.2 ⟨t, mem_univ _, h2⟩⟩)
    rw [← convexHull_pair] at hx
    refine ⟨a, b, hab, ?_, ?_⟩
    · obtain ⟨u, -, k, hk⟩ := mem_dirs.1 (hed a b hab).1
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 hk
      have hsub : ({a, b} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q'.P u) := by
        rintro _ (rfl | rfl); exacts [⟨k, e1⟩, ⟨k + 1, e2⟩]
      exact convexHull_mono (Set.inter_subset_inter_left _ Set.inter_subset_left)
        (inter_hull (Q'.frame u) Set.inter_subset_right hsub (Q'.meet s u x h1 (convexHull_mono hsub hx)) hx)
    · obtain ⟨u, -, k, hk⟩ := mem_dirs.1 (mem_bd.1 hab).1
      obtain ⟨e1, e2⟩ := Prod.ext_iff.1 hk
      have hsub : ({a, b} : Set (Fin 3 → ℝ)) ⊆ Set.range (Δ'.P u) := by
        rintro _ (rfl | rfl); exacts [⟨k, e1⟩, ⟨k + 1, e2⟩]
      exact convexHull_mono (Set.inter_subset_inter_left _ Set.inter_subset_left)
        (inter_hull (Δ'.frame u) Set.inter_subset_right hsub (Δ'.meet t u x h2 (convexHull_mono hsub hx)) hx)
  have ne_of : ∀ {a b}, (a, b) ∈ C → a ≠ b := fun {a b} h => by
    obtain ⟨u, -, k, hk⟩ := mem_dirs.1 (mem_bd.1 h).1
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
    exact fun h => absurd (Δ'.injective u h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  have endC : ∀ {a b}, (a, b) ∈ C → a ∈ C.image Prod.fst ∧ b ∈ C.image Prod.fst := fun {a b} h => by
    obtain ⟨d, hd⟩ := hC.next h
    exact ⟨mem_image.2 ⟨_, h, rfl⟩, mem_image.2 ⟨_, hd, rfl⟩⟩
  have hmeet : ∀ s t x, x ∈ convexHull ℝ (Set.range (Q'.P s)) → x ∈ convexHull ℝ (Set.range (Δ'.P t)) →
      x ∈ convexHull ℝ (Set.range (Q'.P s) ∩ Set.range (Δ'.P t)) := by
    intro s t x h1 h2
    obtain ⟨a, b, hab, h3, h4⟩ := key s t x h1 h2
    -- `x` is an end of the edge, or both triangles contain the edge
    have cas : ∀ A : Set (Fin 3 → ℝ), x ∈ convexHull ℝ (A ∩ {a, b}) → {a, b} ⊆ A ∨ x ∈ A ∧ (x = a ∨ x = b) := by
      intro A hx
      by_cases ha : a ∈ A
      · by_cases hb : b ∈ A
        · exact Or.inl (by rintro _ (rfl | rfl); exacts [ha, hb])
        · have := convexHull_mono (t := {a}) (by rintro y ⟨hy, rfl | rfl⟩; exacts [rfl, (hb hy).elim]) hx
          rw [convexHull_singleton] at this
          obtain rfl := this
          exact Or.inr ⟨ha, Or.inl rfl⟩
      · have h5 := convexHull_mono (t := {b}) (by rintro y ⟨hy, rfl | rfl⟩; exacts [(ha hy).elim, rfl]) hx
        obtain ⟨y, hy, hy'⟩ := convexHull_nonempty_iff.1 ⟨_, hx⟩
        rw [convexHull_singleton] at h5
        obtain rfl := h5
        rcases hy' with rfl | rfl
        exacts [(ha hy).elim, Or.inr ⟨hy, Or.inr rfl⟩]
    rcases cas _ h3 with g | ⟨g, -⟩
    · rcases cas _ h4 with g' | ⟨g', g''⟩
      · exact convexHull_mono (Set.subset_inter (Set.inter_subset_right.trans g) Set.inter_subset_left) h4
      · exact subset_convexHull ℝ _ (show x ∈ Set.range (Q'.P s) ∩ Set.range (Δ'.P t) from ⟨g g'', g'⟩)
    · refine subset_convexHull ℝ _ (show x ∈ Set.range (Q'.P s) ∩ Set.range (Δ'.P t) from ⟨g, ?_⟩)
      obtain ⟨u, l, rfl⟩ : ∃ u l, Δ'.P u l = x := by
        rcases cas _ h3 with g' | ⟨-, g''⟩
        · rcases cas _ h4 with g' | ⟨⟨l, h⟩, -⟩
          · obtain ⟨u, -, k, hk⟩ := mem_dirs.1 (mem_bd.1 hab).1
            obtain ⟨e1, e2⟩ := Prod.ext_iff.1 hk
            have h5 : x ∈ ({a, b} : Set (Fin 3 → ℝ)) := by
              -- the vertex `x` of the triangle `s` is on the edge
              have h6 := inter_hull (Q'.frame s) (A := {x}) (Set.singleton_subset_iff.2 g) Set.inter_subset_left
                (subset_convexHull ℝ _ rfl) h3
              obtain ⟨y, rfl, h7⟩ := convexHull_nonempty_iff.1 ⟨_, h6⟩
              exact h7.2
            rcases h5 with rfl | rfl
            exacts [⟨u, k, e1⟩, ⟨u, k + 1, e2⟩]
          · exact ⟨t, l, h⟩
        · obtain ⟨u, -, k, hk⟩ := mem_dirs.1 (mem_bd.1 hab).1
          obtain ⟨e1, e2⟩ := Prod.ext_iff.1 hk
          rcases g'' with rfl | rfl
          exacts [⟨u, k, e1⟩, ⟨u, k + 1, e2⟩]
      exact Δ'.vertex_mem h2
  have hvert : ∀ v ∈ verts Q'.P univ, v ∈ verts Δ'.P univ → v ∈ C.image Prod.fst := by
    intro v h1 h2
    obtain ⟨s, -, k, rfl⟩ := mem_verts.1 h1
    obtain ⟨t, -, l, hl⟩ := mem_verts.1 h2
    obtain ⟨a, b, hab, h3, -⟩ := key s t (Q'.P s k) (subset_convexHull ℝ _ ⟨k, rfl⟩) (hl ▸ subset_convexHull ℝ _ ⟨l, rfl⟩)
    have h6 := inter_hull (Q'.frame s) (A := {Q'.P s k}) (Set.singleton_subset_iff.2 ⟨k, rfl⟩) Set.inter_subset_left
      (subset_convexHull ℝ _ rfl) h3
    obtain ⟨y, rfl, -, h7⟩ := convexHull_nonempty_iff.1 ⟨_, h6⟩
    rcases h7 with h7 | h7 <;> rw [h7]
    exacts [(endC hab).1, (endC hab).2]
  have hedge : ∀ a b, (a, b) ∈ dirs Q'.P univ → (a, b) ∈ dirs Δ'.P univ ∨ (b, a) ∈ dirs Δ'.P univ → (a, b) ∈ C ∨ (b, a) ∈ C := by
    intro a b h h'
    obtain ⟨s, -, k, hk⟩ := mem_dirs.1 h
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
    obtain ⟨t, h1, h2⟩ : ∃ t, Q'.P s k ∈ Set.range (Δ'.P t) ∧ Q'.P s (k + 1) ∈ Set.range (Δ'.P t) := by
      rcases h' with h' | h' <;> obtain ⟨t, -, l, hl⟩ := mem_dirs.1 h' <;> obtain ⟨e1, e2⟩ := Prod.ext_iff.1 hl
      exacts [⟨t, ⟨l, e1⟩, ⟨l + 1, e2⟩⟩, ⟨t, ⟨l + 1, e2⟩, ⟨l, e1⟩⟩]
    have hne : Q'.P s k ≠ Q'.P s (k + 1) := fun h => absurd (Q'.injective s h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
    have hm := midpoint_mem_segment (𝕜 := ℝ) (Q'.P s k) (Q'.P s (k + 1))
    rw [← convexHull_pair] at hm
    have r1 : ({Q'.P s k, Q'.P s (k + 1)} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q'.P s) := by
      rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩]
    obtain ⟨a, b, hab, h3, -⟩ := key s t _ (convexHull_mono r1 hm)
      (convexHull_mono (by rintro _ (rfl | rfl); exacts [h1, h2]) hm)
    have h4 := inter_hull (Q'.frame s) r1 Set.inter_subset_left hm h3
    have mem : ∀ {c d : Fin 3 → ℝ}, c ≠ d → ({c, d} : Set (Fin 3 → ℝ)) = {Q'.P s k, Q'.P s (k + 1)} → c ∈ ({a, b} : Set (Fin 3 → ℝ)) := by
      intro c d hcd he
      by_contra hc
      rw [← he] at h4
      have h5 := convexHull_mono (t := {d}) (by rintro y ⟨rfl | rfl, -, h⟩; exacts [(hc h).elim, rfl]) h4
      rw [convexHull_singleton, Set.mem_singleton_iff] at h5
      have h6 : c = d := by
        rcases (Set.pair_eq_pair_iff.1 he) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact (midpoint_eq_right_iff (R := ℝ)).1 h5
        · exact ((midpoint_eq_left_iff (R := ℝ)).1 h5).symm
      exact hcd h6
    have m1 := mem hne rfl
    have m2 := mem hne.symm (Set.pair_comm _ _)
    rcases m1 with m1 | m1 <;> rcases m2 with m2 | m2
    · exact (hne (m1.trans m2.symm)).elim
    · rw [m1, m2]; exact Or.inl hab
    · rw [m1, m2]; exact Or.inr hab
    · exact (hne (m1.trans (Set.mem_singleton_iff.1 m2).symm)).elim
  have hneq : ∀ s t, Set.range (Q'.P s) ≠ Set.range (Δ'.P t) := by
    intro s t h
    -- the centre of the triangle is on no edge
    have hx : (1 / 3 : ℝ) • Q'.P s 0 + (1 / 3 : ℝ) • Q'.P s 1 + (1 / 3 : ℝ) • Q'.P s 2 ∈ convexHull ℝ (Set.range (Q'.P s)) := by
      have := (convex_convexHull ℝ (Set.range (Q'.P s))).sum_mem (t := univ) (w := fun _ : Fin 3 => (1 / 3 : ℝ))
        (z := Q'.P s) (fun _ _ => by norm_num) (by simp) fun k _ => subset_convexHull ℝ _ ⟨k, rfl⟩
      rwa [Fin.sum_univ_three] at this
    obtain ⟨a, b, hab, h3, -⟩ := key s t _ hx (by rw [← h]; exact hx)
    obtain ⟨k, hk⟩ : ∃ k, Q'.P s k ∉ ({a, b} : Set (Fin 3 → ℝ)) := by
      by_contra hcon
      push_neg at hcon
      have i := Q'.injective s
      rcases hcon 0 with h0 | h0 <;> rcases hcon 1 with h1 | h1 <;> rcases hcon 2 with h2 | h2 <;>
        first
        | exact absurd (i (h0.trans h1.symm)) (by decide)
        | exact absurd (i (h0.trans h2.symm)) (by decide)
        | exact absurd (i (h1.trans h2.symm)) (by decide)
    have h4 := convexHull_mono (t := {Q'.P s (k + 1), Q'.P s (k + 1 + 1)}) (by
      rintro _ ⟨⟨l, rfl⟩, h⟩
      rcases (by decide : ∀ n k : Fin 3, k = n ∨ k = n + 1 ∨ k = n + 1 + 1) k l with rfl | rfl | rfl
      exacts [(hk h).elim, Or.inl rfl, Or.inr rfl]) h3
    rw [convexHull_pair] at h4
    obtain ⟨u, v, hu, hv, huv, h5⟩ := h4
    obtain rfl : u = 1 - v := by linarith
    have fr := Q'.frame s
    have e0 := fr (1 / 3 - (1 - v)) (1 / 3 - v)
    have e1 := fr (1 / 3) (1 / 3 - (1 - v))
    have e2 := fr (1 / 3 - v) (1 / 3)
    fin_cases k
    · have := (e0 (by
        rw [← sub_eq_zero] at h5
        simp only [Fin.mk_zero, Fin.isValue, zero_add, Fin.reduceAdd] at h5
        rw [← neg_eq_zero, ← h5]; module))
      linarith [this.1, this.2]
    · have := (e1 (by
        rw [← sub_eq_zero] at h5
        simp only [Fin.mk_one, Fin.isValue, Fin.reduceAdd] at h5
        rw [← neg_eq_zero, ← h5]; module))
      linarith [this.1]
    · have := (e2 (by
        rw [← sub_eq_zero] at h5
        simp only [Fin.reduceFinMk, Fin.isValue, Fin.reduceAdd] at h5
        rw [← neg_eq_zero, ← h5]; module))
      linarith [this.2]
  have hfs : ∀ {Z : Finset S'} {C' : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))}, IsLoop C' → bd Q'.P Z = C' →
      ∀ v, FanOn Q'.P Z v := fun hC' hb v =>
    (hQ'.fan v).sub Q'.injective Q'.coh (subset_univ _) fun a a' h h' => hC'.out (hb ▸ h) (hb ▸ h')
  have mv : ∀ {Z : Finset S'} {v}, v ∈ verts Q'.P Z → v ∈ verts Q'.P univ := fun h => by
    obtain ⟨t, -, k, h⟩ := mem_verts.1 h; exact mem_verts.2 ⟨t, mem_univ _, k, h⟩
  obtain ⟨Q₁, hQ₁, a₁, -, r₁, r₁'⟩ := Q'.exists_glue_of_edge Δ' hC hbX hcX heX (hfs hC hbX) (Or.inl rfl) hΔ'.conn hΔ'.euler
    hΔ'.fan (fun v h => hvert v (mv h)) (fun a b h h' => by
      rcases hedge a b (PlaneCrossing.dirs_mono (subset_univ _) h) h' with g | g
      exacts [g, ((mem_bd.1 (hbX ▸ g : (b, a) ∈ bd Q'.P X)).2 h).elim]) (fun s _ t _ => hmeet s t) fun s _ t _ => hneq s t
  obtain ⟨Q₂, hQ₂, a₂, -, r₂, r₂'⟩ := Q'.exists_glue_of_edge Δ' hC' hbY hcY heY (hfs hC' hbY)
    (by rw [image_image, Prod.swap_swap_eq, image_id]; exact Or.inr rfl) hΔ'.conn hΔ'.euler
    hΔ'.fan (fun v h => by rw [hfst]; exact hvert v (mv h)) (fun a b h h' => by
      rcases hedge a b (PlaneCrossing.dirs_mono (subset_univ _) h) h' with g | g
      · exact ((mem_bd.1 (hbY ▸ mem_image_swap.2 g : (b, a) ∈ bd Q'.P Y)).2 h).elim
      · exact mem_image_swap.2 g) (fun s _ t _ => hmeet s t) fun s _ t _ => hneq s t
  obtain ⟨dX, aX, bX⟩ := Triangles.TriDisc.part hcX (by rw [hbX]; exact hC.nonempty) heX (hfs hC hbX)
  obtain ⟨dY, aY, bY⟩ := Triangles.TriDisc.part hcY (by rw [hbY]; exact hC'.nonempty) heY (hfs hC' hbY)
  refine ⟨_, _, _, _, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, Q'.part X, Q'.part Y, Q₁, Q₂, dX, dY, hQ₁, hQ₂, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [aX, aY, hY, area_union_sdiff (subset_univ _)]
  · rw [aX, aY]
    have := area_inter_sdiff Q'.isTriangulated (fun t _ u _ => hQ'.simple t u) (subset_univ X)
      (by rw [hbX]; intro v hv; rw [← hXY]; exact hv)
    rwa [hbX] at this
  · rw [bX, hbX]
  · rw [bY, hbY, edgeUnion_swap]
  · rw [a₁, aX]
  · rw [a₂, aY]
  · rintro (t | t)
    · obtain ⟨u, hu⟩ := oQ t
      exact Or.inl ⟨u, (openTri_congr (Q₁.frame _) (r₁ t)).trans hu⟩
    · obtain ⟨u, hu⟩ := oΔ t
      exact Or.inr ⟨u, (openTri_congr (Q₁.frame _) (r₁' t)).trans hu⟩
  · rintro (t | t)
    · obtain ⟨u, hu⟩ := oQ t
      exact Or.inl ⟨u, (openTri_congr (Q₂.frame _) (r₂ t)).trans hu⟩
    · obtain ⟨u, hu⟩ := oΔ t
      exact Or.inr ⟨u, (openTri_congr (Q₂.frame _) (r₂' t)).trans hu⟩

end QOU.MathlibExt.PL
