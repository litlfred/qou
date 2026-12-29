/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.GlueDisc

set_option autoImplicit false

/-!
# Open triangles, and the interior of a triangulated surface

* `openTri p` : the points of a triangle that are not on its edges.
* `Triangles.isPreconnected_interior` : a connected set of triangles without its boundary edges is connected as a set of points.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

/-- The triangle with the vertices `p` without its edges. -/
def openTri (p : Fin 3 → Fin 3 → ℝ) : Set (Fin 3 → ℝ) :=
  {x | ∃ w : Fin 3 → ℝ, (∀ k, 0 < w k) ∧ ∑ k, w k = 1 ∧ ∑ k, w k • p k = x}

lemma mem_hull_range {p : Fin 3 → Fin 3 → ℝ} {x : Fin 3 → ℝ} : x ∈ convexHull ℝ (Set.range p) ↔
    ∃ w : Fin 3 → ℝ, (∀ k, 0 ≤ w k) ∧ ∑ k, w k = 1 ∧ ∑ k, w k • p k = x := by
  constructor
  · intro h
    have : convexHull ℝ (Set.range p) ⊆ {x | ∃ w : Fin 3 → ℝ, (∀ k, 0 ≤ w k) ∧ ∑ k, w k = 1 ∧ ∑ k, w k • p k = x} := by
      refine convexHull_min ?_ ?_
      · rintro _ ⟨k, rfl⟩
        refine ⟨Pi.single k 1, fun l => ?_, by simp, by simp [Pi.single_apply]⟩
        by_cases h : l = k
        · subst h; simp
        · simp [Pi.single_eq_of_ne h]
      · rintro _ ⟨w, h1, h2, rfl⟩ _ ⟨w', h1', h2', rfl⟩ a b ha hb hab
        refine ⟨fun k => a * w k + b * w' k, fun k => by have := h1 k; have := h1' k; positivity, ?_, ?_⟩
        · rw [sum_add_distrib, ← mul_sum, ← mul_sum, h2, h2', mul_one, mul_one, hab]
        · simp only [add_smul, sum_add_distrib, mul_smul, ← smul_sum]
    exact this h
  · rintro ⟨w, h1, h2, rfl⟩
    exact (convex_convexHull ℝ _).sum_mem (fun k _ => h1 k) h2 fun k _ => subset_convexHull ℝ _ ⟨k, rfl⟩

lemma openTri_subset (p : Fin 3 → Fin 3 → ℝ) : openTri p ⊆ convexHull ℝ (Set.range p) := fun _ ⟨w, h1, h2, h3⟩ =>
  mem_hull_range.2 ⟨w, fun k => (h1 k).le, h2, h3⟩

/-- Points between an inner point and a point of the triangle are inner points. -/
lemma openTri_segment {p : Fin 3 → Fin 3 → ℝ} {x y : Fin 3 → ℝ} (hx : x ∈ openTri p) (hy : y ∈ convexHull ℝ (Set.range p))
    {a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b) (hab : a + b = 1) : a • x + b • y ∈ openTri p := by
  obtain ⟨w, h1, h2, rfl⟩ := hx
  obtain ⟨w', h1', h2', rfl⟩ := mem_hull_range.1 hy
  refine ⟨fun k => a * w k + b * w' k, fun k => add_pos_of_pos_of_nonneg (mul_pos ha (h1 k)) (mul_nonneg hb (h1' k)), ?_, ?_⟩
  · rw [sum_add_distrib, ← mul_sum, ← mul_sum, h2, h2', mul_one, mul_one, hab]
  · simp only [add_smul, sum_add_distrib, mul_smul, ← smul_sum]

lemma convex_openTri (p : Fin 3 → Fin 3 → ℝ) : Convex ℝ (openTri p) := by
  intro x hx y hy a b ha hb hab
  rcases ha.lt_or_eq with h | rfl
  · exact openTri_segment hx (openTri_subset p hy) h hb hab
  · obtain rfl : b = 1 := by linarith
    simpa using hy

lemma center_mem (p : Fin 3 → Fin 3 → ℝ) : (∑ k, (1 / 3 : ℝ) • p k) ∈ openTri p :=
  ⟨fun _ => 1 / 3, fun _ => by norm_num, by simp, rfl⟩

/-- Each point of a triangle is a limit of inner points. -/
lemma hull_subset_closure (p : Fin 3 → Fin 3 → ℝ) : convexHull ℝ (Set.range p) ⊆ closure (openTri p) := by
  intro y hy
  have h1 : openSegment ℝ (∑ k, (1 / 3 : ℝ) • p k) y ⊆ openTri p := by
    rintro _ ⟨a, b, ha, hb, hab, rfl⟩
    exact openTri_segment (center_mem p) hy ha hb.le hab
  have h2 : y ∈ closure (openSegment ℝ (∑ k, (1 / 3 : ℝ) • p k) y) := by
    rw [closure_openSegment]; exact right_mem_segment ℝ _ _
  exact closure_mono h1 h2

/-- A triangle without a set that does not meet the open triangle is connected. -/
lemma isPreconnected_tri_diff {p : Fin 3 → Fin 3 → ℝ} {J : Set (Fin 3 → ℝ)} (hJ : Disjoint (openTri p) J) :
    IsPreconnected (convexHull ℝ (Set.range p) \ J) :=
  (convex_openTri p).isPreconnected.subset_closure (Set.subset_diff.2 ⟨openTri_subset p, hJ⟩)
    (Set.diff_subset.trans (hull_subset_closure p))

/-- **A triangle inside a triangle**: its inner points are inner points of the larger one. -/
lemma openTri_subset_of_hull {p q : Fin 3 → Fin 3 → ℝ} (hq : Frame ℝ (q 0) (q 1) (q 2))
    (h : Set.range q ⊆ convexHull ℝ (Set.range (p))) : openTri q ⊆ openTri (p) := by
  choose m m1 m2 m3 using fun k => mem_hull_range.1 (h ⟨k, rfl⟩)
  rintro _ ⟨w, h1, h2, rfl⟩
  refine ⟨fun l => ∑ k, w k * m k l, fun l => ?_, ?_, ?_⟩
  · have h0 : ∀ k ∈ (univ : Finset (Fin 3)), 0 ≤ w k * m k l := fun k _ => mul_nonneg (h1 k).le (m1 k l)
    refine (sum_nonneg h0).lt_of_ne fun h3 => ?_
    have hz : ∀ k, m k l = 0 := fun k =>
      (mul_eq_zero.1 ((sum_eq_zero_iff_of_nonneg h0).1 h3.symm k (mem_univ k))).resolve_left (h1 k).ne'
    -- all vertices of `q` are on one edge
    have h4 : ∀ k, ∃ r, q k = p (l + 1) + r • (p (l + 1 + 1) - p (l + 1)) := fun k => by
      have e1 := m2 k
      have e2 := m3 k
      have e3 := hz k
      refine ⟨m k (l + 1 + 1), ?_⟩
      rw [Fin.sum_univ_three] at e1 e2
      rw [← e2]
      fin_cases l
      · simp only [Fin.mk_zero, Fin.isValue, zero_add, Fin.reduceAdd] at e3 ⊢
        obtain h5 : m k 1 = 1 - m k 2 := by linarith
        rw [e3, h5]; module
      · simp only [Fin.mk_one, Fin.isValue, Fin.reduceAdd] at e3 ⊢
        obtain h5 : m k 2 = 1 - m k 0 := by linarith
        rw [e3, h5]; module
      · simp only [Fin.reduceFinMk, Fin.isValue, Fin.reduceAdd] at e3 ⊢
        obtain h5 : m k 0 = 1 - m k 1 := by linarith
        rw [e3, h5]; module
    obtain ⟨a, ha⟩ := h4 0
    obtain ⟨b, hb⟩ := h4 1
    obtain ⟨c, hc⟩ := h4 2
    obtain ⟨-, h5⟩ := hq (c - a) (-(b - a)) (by rw [ha, hb, hc]; module)
    exact (ne_of_frame hq).1 (by rw [ha, hb, show b = a by linarith])
  · rw [sum_comm]
    simp only [← mul_sum, m2, mul_one, h2]
  · simp only [sum_smul]
    rw [sum_comm]
    refine sum_congr rfl fun k _ => ?_
    rw [← m3 k, smul_sum]
    exact sum_congr rfl fun l _ => by rw [mul_smul]

lemma openTri_congr {p q : Fin 3 → Fin 3 → ℝ} (hq : Frame ℝ (q 0) (q 1) (q 2)) (h : Set.range q = Set.range p) :
    openTri q ⊆ openTri p := openTri_subset_of_hull hq (h ▸ subset_convexHull ℝ _)

namespace Triangles

variable {T : Type} (Q : Triangles T)

/-- An inner point of a triangle is in the hull of a set of vertices only if these are all three. -/
lemma range_subset_of_openTri {t : T} {A : Set (Fin 3 → ℝ)} {x : Fin 3 → ℝ} (hx : x ∈ openTri (Q.P t))
    (hA : x ∈ convexHull ℝ (Set.range (Q.P t) ∩ A)) : Set.range (Q.P t) ⊆ A := by
  rintro _ ⟨k, rfl⟩
  by_contra hk
  have hsub : Set.range (Q.P t) ∩ A ⊆ {Q.P t (k + 1), Q.P t (k + 1 + 1)} := by
    rintro _ ⟨⟨l, rfl⟩, hl⟩
    rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k l with rfl | rfl | rfl
    exacts [absurd hl hk, Or.inl rfl, Or.inr rfl]
  have h2 := convexHull_mono hsub hA
  rw [convexHull_pair] at h2
  obtain ⟨u, v, -, -, huv, h3⟩ := h2
  obtain rfl : u = 1 - v := by linarith
  obtain ⟨w, h1, h2, rfl⟩ := hx
  rw [Fin.sum_univ_three] at h2 h3
  have a0 := h1 0
  have a1 := h1 1
  have a2 := h1 2
  have fr := Q.frame t
  fin_cases k
  · have := (fr (w 1 - (1 - v)) (w 2 - v) (by
      rw [← sub_eq_zero] at h3
      simp only [Fin.mk_zero, Fin.isValue, zero_add, Fin.reduceAdd] at h3
      obtain h4 : w 0 = 1 - w 1 - w 2 := by linarith
      rw [h4] at h3
      rw [← neg_eq_zero, ← h3]; module))
    linarith [this.1, this.2]
  · have := (fr (w 1) (w 2 - (1 - v)) (by
      rw [← sub_eq_zero] at h3
      simp only [Fin.mk_one, Fin.isValue, Fin.reduceAdd] at h3
      obtain h4 : w 0 = 1 - w 1 - w 2 := by linarith
      rw [h4] at h3
      rw [← neg_eq_zero, ← h3]; module))
    linarith [this.1]
  · have := (fr (w 1 - v) (w 2) (by
      rw [← sub_eq_zero] at h3
      simp only [Fin.reduceFinMk, Fin.isValue, Fin.reduceAdd] at h3
      obtain h4 : w 0 = 1 - w 1 - w 2 := by linarith
      rw [h4] at h3
      rw [← neg_eq_zero, ← h3]; module))
    linarith [this.2]

lemma openTri_disjoint_segment (t u : T) (k : Fin 3) :
    Disjoint (openTri (Q.P t)) (segment ℝ (Q.P u k) (Q.P u (k + 1))) := by
  rw [Set.disjoint_left]
  intro x hx h
  rw [← convexHull_pair] at h
  have hsub : ({Q.P u k, Q.P u (k + 1)} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P u) := by
    rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩]
  have h1 := Q.meet t u x (openTri_subset _ hx) (convexHull_mono hsub h)
  have h2 := inter_hull (Q.frame u) Set.inter_subset_right hsub h1 h
  have h3 := Q.range_subset_of_openTri hx (convexHull_mono (Set.inter_subset_inter_left _ Set.inter_subset_left) h2)
  have i := Q.injective t
  have g := fun k => h3 ⟨k, rfl⟩
  rcases g 0 with h0 | h0 <;> rcases g 1 with h1 | h1 <;> rcases g 2 with h2 | h2 <;>
    first
    | exact absurd (i (h0.trans h1.symm)) (by decide)
    | exact absurd (i (h0.trans h2.symm)) (by decide)
    | exact absurd (i (h1.trans h2.symm)) (by decide)

/-- An open triangle meets only the triangles with the same vertices. -/
lemma range_subset_of_mem {t u : T} {x : Fin 3 → ℝ} (hx : x ∈ openTri (Q.P t)) (hu : x ∈ convexHull ℝ (Set.range (Q.P u))) :
    Set.range (Q.P t) ⊆ Set.range (Q.P u) := Q.range_subset_of_openTri hx (Q.meet t u x (openTri_subset _ hx) hu)

variable [DecidableEq T]

lemma openTri_disjoint_edgeUnion (t : T) {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {X : Finset T} (hC : C ⊆ dirs Q.P X) :
    Disjoint (openTri (Q.P t)) (edgeUnion ℝ C) := by
  rw [Set.disjoint_left]
  intro x hx h
  obtain ⟨e, he, h⟩ := Set.mem_iUnion₂.1 h
  obtain ⟨u, -, k, rfl⟩ := mem_dirs.1 (hC he)
  exact Set.disjoint_left.1 (Q.openTri_disjoint_segment t u k) hx h

omit [DecidableEq T] in
/-- The middle of an edge is on no other edge. -/
lemma midpoint_mem_edge {t u : T} {k l : Fin 3}
    (h : midpoint ℝ (Q.P t k) (Q.P t (k + 1)) ∈ convexHull ℝ (Set.range (Q.P u))) :
    Q.P t k ∈ Set.range (Q.P u) ∧ Q.P t (k + 1) ∈ Set.range (Q.P u) ∧
      (midpoint ℝ (Q.P t k) (Q.P t (k + 1)) ∈ segment ℝ (Q.P u l) (Q.P u (l + 1)) →
        Q.P t k ∈ ({Q.P u l, Q.P u (l + 1)} : Set (Fin 3 → ℝ)) ∧ Q.P t (k + 1) ∈ ({Q.P u l, Q.P u (l + 1)} : Set (Fin 3 → ℝ))) := by
  have hne : Q.P t k ≠ Q.P t (k + 1) := fun h => absurd (Q.injective t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  have hm := midpoint_mem_segment (𝕜 := ℝ) (Q.P t k) (Q.P t (k + 1))
  rw [← convexHull_pair] at hm
  have r1 : ({Q.P t k, Q.P t (k + 1)} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P t) := by
    rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩]
  have key : ∀ {A : Set (Fin 3 → ℝ)}, midpoint ℝ (Q.P t k) (Q.P t (k + 1)) ∈ convexHull ℝ (Set.range (Q.P t) ∩ A) →
      Q.P t k ∈ A ∧ Q.P t (k + 1) ∈ A := by
    intro A hA
    have h4 := inter_hull (Q.frame t) r1 Set.inter_subset_left hm hA
    constructor
    · by_contra hc
      have h5 := convexHull_mono (t := {Q.P t (k + 1)}) (by rintro y ⟨rfl | rfl, -, h⟩; exacts [(hc h).elim, rfl]) h4
      rw [convexHull_singleton, Set.mem_singleton_iff] at h5
      exact hne ((midpoint_eq_right_iff (R := ℝ)).1 h5)
    · by_contra hc
      have h5 := convexHull_mono (t := {Q.P t k}) (by rintro y ⟨rfl | rfl, -, h⟩; exacts [rfl, (hc h).elim]) h4
      rw [convexHull_singleton, Set.mem_singleton_iff] at h5
      exact hne ((midpoint_eq_left_iff (R := ℝ)).1 h5)
  have h1 := Q.meet t u _ (convexHull_mono r1 hm) h
  refine ⟨(key h1).1, (key h1).2, fun h' => ?_⟩
  rw [← convexHull_pair] at h'
  have hsub : ({Q.P u l, Q.P u (l + 1)} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P u) := by
    rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩]
  exact key (convexHull_mono (Set.inter_subset_inter_left _ Set.inter_subset_left)
    (inter_hull (Q.frame u) Set.inter_subset_right hsub h1 h'))

/-- The middle of an edge between two triangles is not on the boundary. -/
lemma midpoint_notMem_bd {X : Finset T} {t : T} {k : Fin 3} (h1 : (Q.P t k, Q.P t (k + 1)) ∈ dirs Q.P X)
    (h2 : (Q.P t (k + 1), Q.P t k) ∈ dirs Q.P X) : midpoint ℝ (Q.P t k) (Q.P t (k + 1)) ∉ edgeUnion ℝ (bd Q.P X) := by
  intro h
  obtain ⟨e, he, h⟩ := Set.mem_iUnion₂.1 h
  obtain ⟨u, hu, l, rfl⟩ := mem_dirs.1 (mem_bd.1 he).1
  have hsub : segment ℝ (Q.P u l) (Q.P u (l + 1)) ⊆ convexHull ℝ (Set.range (Q.P u)) := by
    rw [← convexHull_pair]
    exact convexHull_mono (by rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩])
  obtain ⟨-, -, h3⟩ := Q.midpoint_mem_edge (l := l) (hsub h)
  obtain ⟨h3, h4⟩ := h3 h
  have hne : Q.P t k ≠ Q.P t (k + 1) := fun h => absurd (Q.injective t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
  obtain ⟨-, h5⟩ := mem_bd.1 he
  rcases h3 with h3 | h3 <;> rcases h4 with h4 | h4
  · exact hne (h3.trans h4.symm)
  · rw [h3, Set.mem_singleton_iff.1 h4] at h2; exact h5 h2
  · rw [Set.mem_singleton_iff.1 h3, h4] at h1; exact h5 h1
  · exact hne (h3.trans h4.symm)

/-- **A connected set of triangles without its boundary edges is connected.** -/
theorem isPreconnected_interior {X : Finset T} (hX : Conn Q.P X) :
    IsPreconnected (area ℝ Q.P X \ edgeUnion ℝ (bd Q.P X)) := by
  set J := edgeUnion ℝ (bd Q.P X) with hJ
  have e : area ℝ Q.P X \ J = ⋃ t : {t // t ∈ X}, convexHull ℝ (Set.range (Q.P t.1)) \ J := by
    ext x
    simp only [area, Set.mem_diff, Set.mem_iUnion, exists_prop, Subtype.exists, exists_and_right]
  rw [e]
  refine IsPreconnected.iUnion_of_reflTransGen (fun t => isPreconnected_tri_diff
    (Q.openTri_disjoint_edgeUnion t.1 fun e h => (mem_bd.1 h).1)) fun i j => ?_
  have hR := Set.toFinite {j : {t // t ∈ X} | Relation.ReflTransGen (fun i j : {t // t ∈ X} =>
    ((convexHull ℝ (Set.range (Q.P i.1)) \ J) ∩ (convexHull ℝ (Set.range (Q.P j.1)) \ J)).Nonempty) i j}
  have key := hX.2 (hR.toFinset.image Subtype.val) (fun t h => by
      obtain ⟨u, -, rfl⟩ := mem_image.1 h; exact u.2)
    ⟨i.1, mem_image.2 ⟨i, hR.mem_toFinset.2 .refl, rfl⟩⟩ fun u hu v hv huv => by
      obtain ⟨u, hu', rfl⟩ := mem_image.1 hu
      refine mem_image.2 ⟨⟨v, hv⟩, hR.mem_toFinset.2 (.tail (hR.mem_toFinset.1 hu') ?_), rfl⟩
      obtain ⟨k, l, h⟩ := huv
      obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
      simp only at h1 h2
      have hd1 : (Q.P u.1 k, Q.P u.1 (k + 1)) ∈ dirs Q.P X := mem_dirs.2 ⟨u.1, u.2, k, rfl⟩
      have hd2 : (Q.P u.1 (k + 1), Q.P u.1 k) ∈ dirs Q.P X := by rw [h1, h2]; exact mem_dirs.2 ⟨v, hv, l, rfl⟩
      have hm := Q.midpoint_notMem_bd hd1 hd2
      have mem : ∀ {A : Set (Fin 3 → ℝ)}, Q.P u.1 k ∈ A → Q.P u.1 (k + 1) ∈ A →
          midpoint ℝ (Q.P u.1 k) (Q.P u.1 (k + 1)) ∈ convexHull ℝ A := fun h h' =>
        (convex_convexHull ℝ _).segment_subset (subset_convexHull ℝ _ h) (subset_convexHull ℝ _ h') (midpoint_mem_segment _ _)
      exact ⟨_, ⟨mem ⟨k, rfl⟩ ⟨k + 1, rfl⟩, hm⟩, ⟨mem ⟨l + 1, h1.symm⟩ ⟨l, h2.symm⟩, hm⟩⟩
  obtain ⟨j', hj', e⟩ := mem_image.1 (key.symm ▸ j.2 : j.1 ∈ hR.toFinset.image Subtype.val)
  obtain rfl : j' = j := Subtype.ext e
  exact hR.mem_toFinset.1 hj'

end Triangles

end QOU.MathlibExt.PL
