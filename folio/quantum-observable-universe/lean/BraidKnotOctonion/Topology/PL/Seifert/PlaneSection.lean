/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.PlaneMesh

set_option autoImplicit false

/-!
# The section of a surface by a plane

`Q` is a surface without vertices in the plane `φ = c`, and `Q'` a subdivision of `Q`.

* `Triangles.two_neighbours` : **a vertex of `Q'` in the plane has at most two neighbours in the plane,**
* `Triangles.one_neighbour` : on the boundary it has at most one.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p : Fin 3 → Fin 3 → ℝ} {v : Fin 3 → ℝ}

lemma mem_range_hull {x : Fin 3 → ℝ} : x ∈ convexHull ℝ (Set.range p) ↔ ∃ t, IsBaryOn (univ : Finset (Fin 3)) t ∧ realize p t = x := by
  rw [← Set.image_univ, ← coe_univ]; exact mem_hull_iff

/-- The weights from a vertex. -/
lemma realize_from {t : Fin 3 → ℝ} (ht : ∑ k, t k = 1) (n : Fin 3) :
    realize p t = p (n + 1) + (t n • (p n - p (n + 1)) + t (n + 1 + 1) • (p (n + 1 + 1) - p (n + 1))) := by
  have h : ∀ {M : Type} [AddCommMonoid M] (f : Fin 3 → M), ∑ k, f k = f n + f (n + 1) + f (n + 1 + 1) := by
    intro M _ f
    rw [Fin.sum_univ_three]
    fin_cases n
    · rfl
    · change f 0 + f 1 + f 2 = f 1 + f 2 + f 0; abel
    · change f 0 + f 1 + f 2 = f 2 + f 0 + f 1; abel
  rw [h] at ht
  unfold realize
  rw [h, show t (n + 1) = 1 - t n - t (n + 1 + 1) by linarith]; module

/-- **A plane meets a triangle in a segment.** -/
lemma section_line (hp : φ (p 1) ≠ c) (hv : v ∈ convexHull ℝ (Set.range p)) (hvc : φ v = c) :
    ∃ d, ∀ w ∈ convexHull ℝ (Set.range p), φ w = c → ∃ s : ℝ, w = v + s • d := by
  obtain ⟨t, ht, rfl⟩ := mem_range_hull.1 hv
  set A := φ (p 0) - φ (p 1) with hA
  set B := φ (p 2) - φ (p 1) with hB
  have hl : ∀ {t}, IsBaryOn (univ : Finset (Fin 3)) t → φ (realize p t) = c → t 0 * A + t 2 * B = c - φ (p 1) := fun {t} ht h => by
    rw [realize_from ht.2.1 0, map_add, map_add, map_smul, map_smul, map_sub, map_sub, smul_eq_mul, smul_eq_mul] at h
    change φ (p 1) + (t 0 * (φ (p 0) - φ (p 1)) + t 2 * (φ (p 2) - φ (p 1))) = c at h
    linarith
  have h1 := hl ht hvc
  refine ⟨B • (p 0 - p 1) - A • (p 2 - p 1), fun w hw hwc => ?_⟩
  obtain ⟨s, hs, rfl⟩ := mem_range_hull.1 hw
  have h2 := hl hs hwc
  have e : ∀ r : ℝ, s 0 - t 0 = r * B → s 2 - t 2 = -(r * A) → realize p s = realize p t + r • (B • (p 0 - p 1) - A • (p 2 - p 1)) := fun r e1 e2 => by
    rw [realize_from hs.2.1 0, realize_from ht.2.1 0]
    change p 1 + (s 0 • (p 0 - p 1) + s 2 • (p 2 - p 1)) = p 1 + (t 0 • (p 0 - p 1) + t 2 • (p 2 - p 1)) + _
    rw [show s 0 = t 0 + r * B by linarith, show s 2 = t 2 - r * A by linarith]; module
  by_cases hA0 : A = 0
  · have hB0 : B ≠ 0 := fun h => hp (by rw [hA0, h, mul_zero, mul_zero, add_zero, eq_comm, sub_eq_zero] at h1; exact h1.symm)
    refine ⟨(s 0 - t 0) / B, e _ (div_mul_cancel₀ _ hB0).symm ?_⟩
    rw [hA0, mul_zero, neg_zero, sub_eq_zero]
    rw [hA0] at h1 h2
    exact mul_right_cancel₀ hB0 (by linarith)
  · have e1 : (s 2 - t 2) / A * A = s 2 - t 2 := div_mul_cancel₀ _ hA0
    refine ⟨-((s 2 - t 2) / A), e _ (mul_right_cancel₀ hA0 ?_) (by linarith)⟩
    linear_combination h2 - h1 + B * e1

/-- From a point on an edge the segment goes to one side. -/
lemma section_ray {n : Fin 3} (hp : φ (p (n + 1)) ≠ c) (hv : v ∈ segment ℝ (p (n + 1)) (p (n + 1 + 1))) (hvc : φ v = c) :
    ∃ d, ∀ w ∈ convexHull ℝ (Set.range p), φ w = c → ∃ s : ℝ, 0 ≤ s ∧ w = v + s • d := by
  obtain ⟨a, b, ha, hb, hab, rfl⟩ := hv
  set A := φ (p n) - φ (p (n + 1)) with hA
  set B := φ (p (n + 1 + 1)) - φ (p (n + 1)) with hB
  have ev : a • p (n + 1) + b • p (n + 1 + 1) = p (n + 1) + b • (p (n + 1 + 1) - p (n + 1)) := by rw [show a = 1 - b by linarith]; module
  rw [ev] at hvc ⊢
  have h1 : b * B = c - φ (p (n + 1)) := by
    rw [map_add, map_smul, map_sub, smul_eq_mul] at hvc; linarith
  have hB0 : B ≠ 0 := fun h => hp (by rw [h, mul_zero, eq_comm, sub_eq_zero] at h1; exact h1.symm)
  refine ⟨(p n - p (n + 1)) - (A / B) • (p (n + 1 + 1) - p (n + 1)), fun w hw hwc => ?_⟩
  obtain ⟨s, hs, rfl⟩ := mem_range_hull.1 hw
  refine ⟨s n, hs.1 n, ?_⟩
  rw [realize_from hs.2.1 n] at hwc ⊢
  rw [map_add, map_add, map_smul, map_smul, map_sub, map_sub, smul_eq_mul, smul_eq_mul] at hwc
  have e1 : A / B * B = A := div_mul_cancel₀ _ hB0
  have : s (n + 1 + 1) = b - s n * (A / B) := mul_right_cancel₀ hB0 (by linear_combination hwc - h1 + s n * e1)
  rw [this]; module

namespace Triangles

variable {S T : Type}

lemma edge_of_mem (Q : Triangles S) {t : S} {a b : Fin 3 → ℝ} (ha : a ∈ Set.range (Q.P t)) (hb : b ∈ Set.range (Q.P t)) (hab : a ≠ b) :
    ∃ k, (Q.P t k = a ∧ Q.P t (k + 1) = b) ∨ (Q.P t k = b ∧ Q.P t (k + 1) = a) := by
  obtain ⟨k, rfl⟩ := ha
  obtain ⟨l, rfl⟩ := hb
  have hkl : k ≠ l := fun h => hab (by rw [h])
  rcases (by decide : ∀ k l : Fin 3, k ≠ l → l = k + 1 ∨ k = l + 1) k l hkl with rfl | rfl
  exacts [⟨_, Or.inl ⟨rfl, rfl⟩⟩, ⟨_, Or.inr ⟨rfl, rfl⟩⟩]

/-- `w` is a neighbour of `v` in the plane. -/
def Nb (Q : Triangles T) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ) (v w : Fin 3 → ℝ) : Prop :=
  w ≠ v ∧ φ w = c ∧ ∃ i, v ∈ Set.range (Q.P i) ∧ w ∈ Set.range (Q.P i)

variable (Q : Triangles S) (Q' : Triangles T)

/-- Two neighbours in the same direction are equal. -/
lemma Nb.eq_of_ray {w w' d : Fin 3 → ℝ} (h : Q'.Nb φ c v w) (h' : Q'.Nb φ c v w') {s s' : ℝ} (hw : w = v + s • d) (hw' : w' = v + s' • d) (hs : 0 < s)
    (hs' : 0 < s') : w = w' := by
  have key : ∀ {w w' : Fin 3 → ℝ} {s s' : ℝ}, Q'.Nb φ c v w → Q'.Nb φ c v w' → w = v + s • d → w' = v + s' • d → 0 < s → 0 < s' → ¬ s < s' :=
    fun {w w' s s'} h h' hw hw' hs hs' hlt => by
      obtain ⟨-, -, i, -, n, rfl⟩ := h
      obtain ⟨h1, -, j, h2, h3⟩ := h'
      have hm : Q'.P i n ∈ openSegment ℝ v w' := by
        have e : s / s' * s' = s := div_mul_cancel₀ _ hs'.ne'
        refine ⟨1 - s / s', s / s', by have := (div_lt_one hs').2 hlt; linarith, div_pos hs hs', by ring, ?_⟩
        rw [hw, hw', show v + s • d = v + (s / s' * s') • d by rw [e]]; module
      obtain ⟨k, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := Q'.edge_of_mem h2 h3 h1.symm
      · exact Q'.vertex_notMem_openSegment _ _ _ _ hm
      · rw [openSegment_symm] at hm; exact Q'.vertex_notMem_openSegment _ _ _ _ hm
  have : s = s' := le_antisymm (not_lt.1 (key h' h hw' hw hs' hs)) (not_lt.1 (key h h' hw hw' hs hs'))
  rw [hw, hw', this]

variable (hc : ∀ t k, φ (Q.P t k) ≠ c) (hhull : ∀ i, ∃ j, ∀ k, Q'.P i k ∈ convexHull ℝ (Set.range (Q.P j)))

include hhull in
lemma Nb.exists_tri {w : Fin 3 → ℝ} (h : Q'.Nb φ c v w) : ∃ j, v ∈ convexHull ℝ (Set.range (Q.P j)) ∧ w ∈ convexHull ℝ (Set.range (Q.P j)) := by
  obtain ⟨-, -, i, ⟨k, rfl⟩, l, rfl⟩ := h
  obtain ⟨j, hj⟩ := hhull i
  exact ⟨j, hj k, hj l⟩

include hc in
/-- A triangle that contains a point of an edge in the plane contains the edge. -/
lemma mem_of_edge {t u : S} {n : Fin 3} (hvc : φ v = c) (hv : v ∈ segment ℝ (Q.P t (n + 1)) (Q.P t (n + 1 + 1))) (hu : v ∈ convexHull ℝ (Set.range (Q.P u))) :
    Q.P t (n + 1) ∈ Set.range (Q.P u) ∧ Q.P t (n + 1 + 1) ∈ Set.range (Q.P u) := by
  have sub : ({Q.P t (n + 1), Q.P t (n + 1 + 1)} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P t) := by rintro _ (rfl | rfl); exacts [⟨_, rfl⟩, ⟨_, rfl⟩]
  rw [← convexHull_pair] at hv
  have h1 := Q.meet t u v (convexHull_mono sub hv) hu
  have h2 := inter_hull (Q.frame t) sub Set.inter_subset_left hv h1
  have key : ∀ q, (({Q.P t (n + 1), Q.P t (n + 1 + 1)} : Set (Fin 3 → ℝ)) ∩ (Set.range (Q.P t) ∩ Set.range (Q.P u)) ⊆ {q}) → φ q ≠ c → False := fun q h hq => by
    have := convexHull_mono h h2
    rw [convexHull_singleton] at this
    exact hq (this ▸ hvc)
  constructor
  · by_contra hcon
    exact key _ (fun x hx => hx.1.resolve_left fun h => hcon (h ▸ hx.2.2)) (hc t (n + 1 + 1))
  · by_contra hcon
    exact key _ (fun x hx => hx.1.resolve_right fun h => hcon ((Set.mem_singleton_iff.1 h) ▸ hx.2.2)) (hc t (n + 1))

/-- A point of a triangle is on an edge or in no other triangle. -/
lemma edge_or_unique (hs : ∀ t u, Set.range (Q.P t) = Set.range (Q.P u) → t = u) {t : S} (hv : v ∈ convexHull ℝ (Set.range (Q.P t))) :
    (∃ n, v ∈ segment ℝ (Q.P t (n + 1)) (Q.P t (n + 1 + 1))) ∨ ∀ u, v ∈ convexHull ℝ (Set.range (Q.P u)) → u = t := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨h1, u, hu, hne⟩ := hcon
  have h2 := Q.meet t u v hv hu
  have h3 : Set.range (Q.P t) ⊆ Set.range (Q.P u) := by
    rintro _ ⟨n, rfl⟩
    by_contra h4
    refine h1 n ?_
    rw [← convexHull_pair]
    refine convexHull_mono ?_ h2
    rintro _ ⟨⟨l, rfl⟩, h5⟩
    rcases (by decide : ∀ n k : Fin 3, k = n ∨ k = n + 1 ∨ k = n + 1 + 1) n l with rfl | rfl | rfl
    exacts [(h4 h5).elim, Or.inl rfl, Or.inr rfl]
  refine hne (hs u t (Set.eq_of_subset_of_ncard_le h3 ?_ (Set.finite_range _)).symm)
  rw [← Set.image_univ, ← Set.image_univ, Set.ncard_image_of_injective _ (Q.injective u), Set.ncard_image_of_injective _ (Q.injective t)]

include hc hhull in
/-- **On the boundary a vertex in the plane has at most one neighbour in the plane.** -/
theorem one_neighbour [Fintype S] [DecidableEq S] (hvc : φ v = c) {a b : Fin 3 → ℝ} (hab : (a, b) ∈ bd Q.P univ) (hv : v ∈ segment ℝ a b) {w w' : Fin 3 → ℝ}
    (h : Q'.Nb φ c v w) (h' : Q'.Nb φ c v w') : w = w' := by
  obtain ⟨h1, h2⟩ := mem_bd.1 hab
  obtain ⟨t, -, k, e⟩ := mem_dirs.1 h1
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k + 2, (by decide : ∀ k : Fin 3, k = k + 2 + 1) k⟩
  have hne : Q.P t (n + 1) ≠ Q.P t (n + 1 + 1) := fun h => absurd (Q.injective t h) ((by decide : ∀ k : Fin 3, k + 1 ≠ k + 1 + 1) n)
  have uniq : ∀ u, v ∈ convexHull ℝ (Set.range (Q.P u)) → u = t := fun u hu => by
    obtain ⟨g1, g2⟩ := Q.mem_of_edge hc hvc hv hu
    obtain ⟨k, g | g⟩ := Q.edge_of_mem g1 g2 hne
    · exact congrArg Prod.fst (@Q.coh (u, k) (t, n + 1) (Prod.ext g.1 g.2))
    · exact (h2 (mem_dirs.2 ⟨u, mem_univ _, k, Prod.ext g.1 g.2⟩)).elim
  obtain ⟨d, hd⟩ := section_ray (hc t (n + 1)) hv hvc
  obtain ⟨j, g1, g2⟩ := Nb.exists_tri Q Q' hhull h
  obtain ⟨j', g3, g4⟩ := Nb.exists_tri Q Q' hhull h'
  obtain rfl := uniq j g1
  obtain rfl := uniq j' g3
  obtain ⟨s, h0, hs⟩ := hd w g2 h.2.1
  obtain ⟨s', h0', hs'⟩ := hd w' g4 h'.2.1
  have pos : ∀ {s : ℝ} {w}, Q'.Nb φ c v w → w = v + s • d → 0 ≤ s → 0 < s := fun h e h0 => lt_of_le_of_ne h0 fun e' => h.1 (by rw [e, ← e', zero_smul, add_zero])
  exact h.eq_of_ray Q' h' hs hs' (pos h hs h0) (pos h' hs' h0')

include hc hhull in
/-- **A vertex in the plane has at most two neighbours in the plane.** -/
theorem two_neighbours (hs : ∀ t u, Set.range (Q.P t) = Set.range (Q.P u) → t = u) (hvc : φ v = c) {w : Fin 3 → Fin 3 → ℝ} (h : ∀ i, Q'.Nb φ c v (w i)) :
    ∃ i j, i ≠ j ∧ w i = w j := by
  choose j hj hj' using fun i => Nb.exists_tri Q Q' hhull (h i)
  rcases Q.edge_or_unique hs (hj 0) with ⟨n, hn⟩ | huniq
  · have hne : Q.P (j 0) (n + 1) ≠ Q.P (j 0) (n + 1 + 1) := fun h => absurd (Q.injective _ h) ((by decide : ∀ k : Fin 3, k + 1 ≠ k + 1 + 1) n)
    -- each triangle contains the edge in one of two directions
    have hdir : ∀ i, ∃ m, v ∈ segment ℝ (Q.P (j i) (m + 1)) (Q.P (j i) (m + 1 + 1)) ∧
        ((Q.P (j i) (m + 1), Q.P (j i) (m + 1 + 1)) = (Q.P (j 0) (n + 1), Q.P (j 0) (n + 1 + 1)) ∨
          (Q.P (j i) (m + 1), Q.P (j i) (m + 1 + 1)) = (Q.P (j 0) (n + 1 + 1), Q.P (j 0) (n + 1))) := fun i => by
      obtain ⟨g1, g2⟩ := Q.mem_of_edge hc hvc hn (hj i)
      obtain ⟨k, g⟩ := Q.edge_of_mem g1 g2 hne
      obtain ⟨m, rfl⟩ : ∃ n, k = n + 1 := ⟨k + 2, (by decide : ∀ k : Fin 3, k = k + 2 + 1) k⟩
      rcases g with ⟨g, g'⟩ | ⟨g, g'⟩
      · exact ⟨m, by rw [g, g']; exact hn, Or.inl (Prod.ext g g')⟩
      · exact ⟨m, by rw [g, g', segment_symm]; exact hn, Or.inr (Prod.ext g g')⟩
    choose m hm hm' using hdir
    have same : ∀ i i', (Q.P (j i) (m i + 1), Q.P (j i) (m i + 1 + 1)) = (Q.P (j i') (m i' + 1), Q.P (j i') (m i' + 1 + 1)) → w i = w i' := fun i i' e => by
      have e1 : j i = j i' := congrArg Prod.fst (@Q.coh (j i, m i + 1) (j i', m i' + 1) e)
      obtain ⟨d, hd⟩ := section_ray (hc (j i) (m i + 1)) (hm i) hvc
      obtain ⟨s, h0, hs⟩ := hd _ (hj' i) (h i).2.1
      obtain ⟨s', h0', hs'⟩ := hd (w i') (e1 ▸ hj' i') (h i').2.1
      have pos : ∀ {s : ℝ} {w}, Q'.Nb φ c v w → w = v + s • d → 0 ≤ s → 0 < s := fun h e h0 => lt_of_le_of_ne h0 fun e' => h.1 (by rw [e, ← e', zero_smul, add_zero])
      exact (h i).eq_of_ray Q' (h i') hs hs' (pos (h i) hs h0) (pos (h i') hs' h0')
    rcases hm' 1 with h1 | h1 <;> rcases hm' 2 with h2 | h2 <;> rcases hm' 0 with h0 | h0
    exacts [⟨1, 2, by decide, same _ _ (h1.trans h2.symm)⟩, ⟨1, 2, by decide, same _ _ (h1.trans h2.symm)⟩, ⟨1, 0, by decide, same _ _ (h1.trans h0.symm)⟩,
      ⟨2, 0, by decide, same _ _ (h2.trans h0.symm)⟩, ⟨2, 0, by decide, same _ _ (h2.trans h0.symm)⟩, ⟨1, 0, by decide, same _ _ (h1.trans h0.symm)⟩,
      ⟨1, 2, by decide, same _ _ (h1.trans h2.symm)⟩, ⟨1, 2, by decide, same _ _ (h1.trans h2.symm)⟩]
  · obtain ⟨d, hd⟩ := section_line (hc (j 0) 1) (hj 0) hvc
    choose s hs using fun i => hd (w i) (huniq (j i) (hj i) ▸ hj' i) (h i).2.1
    have h0 : ∀ i, s i ≠ 0 := fun i e => (h i).1 (by rw [hs i, e, zero_smul, add_zero])
    have same : ∀ i i', 0 < s i * s i' → w i = w i' := fun i i' hlt => by
      rcases mul_pos_iff.1 hlt with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact (h i).eq_of_ray Q' (h i') (hs i) (hs i') h1 h2
      · exact (h i).eq_of_ray Q' (h i') (d := -d) (s := -s i) (s' := -s i') (by rw [neg_smul_neg]; exact hs i) (by rw [neg_smul_neg]; exact hs i') (by linarith) (by linarith)
    rcases (h0 0).lt_or_gt with a | a <;> rcases (h0 1).lt_or_gt with b | b
    · exact ⟨0, 1, by decide, same _ _ (mul_pos_of_neg_of_neg a b)⟩
    · rcases (h0 2).lt_or_gt with e | e
      exacts [⟨0, 2, by decide, same _ _ (mul_pos_of_neg_of_neg a e)⟩, ⟨1, 2, by decide, same _ _ (mul_pos b e)⟩]
    · rcases (h0 2).lt_or_gt with e | e
      exacts [⟨1, 2, by decide, same _ _ (mul_pos_of_neg_of_neg b e)⟩, ⟨0, 2, by decide, same _ _ (mul_pos a e)⟩]
    · exact ⟨0, 1, by decide, same _ _ (mul_pos a b)⟩

end Triangles

end QOU.MathlibExt.PL
