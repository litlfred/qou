/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.FlatArea
import BraidKnotOctonion.Topology.PL.Schoenflies.Sync

set_option autoImplicit false

/-!
# Regions of a plane that are bounded by edges

A finite set of triangles of a flat triangulation covers a closed region `A`. Its boundary edges cover a set `E`.

* `mem_area_iff_cross` : a point in general position is in `A` if and only if the signed crossings of a ray from this point
  with the boundary edges do not add up to zero.
* `area_nhds` : `A \ E` is open in the plane.
* `subset_or_disjoint` : a connected part of the plane that does not meet `E` is contained in `A` or does not meet `A`.

**Why.** Near a point off `E` the crossing number does not change: turn the ray such that it does not go through an end of
a boundary edge.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {T : Type} [Fintype T] [DecidableEq T]

/-- The point `z` is in general position to the edges of the triangles. -/
def GenPos (Q : Triangles T) (X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (z : Fin 3 → ℝ) : Prop :=
  (∀ t k, Y (Q.P t k) ≠ Y z) ∧ ∀ t k, areaAt X Y z (Q.P t k) (Q.P t (k + 1)) ≠ 0

variable {φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {Q : Triangles T}

omit [DecidableEq T] in
/-- Points in general position are dense in each flat triangle. -/
lemma exists_generic_mem (hXY : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0) (h : ∀ t k, φ (Q.P t k) = c)
    {p q r y : Fin 3 → ℝ} (hf : Frame ℝ p q r) (hp : φ p = c) (hq : φ q = c) (hr : φ r = c)
    (hy : y ∈ convexHull ℝ {p, q, r}) {ε : ℝ} (hε : 0 < ε) :
    ∃ z ∈ convexHull ℝ {p, q, r}, dist y z < ε ∧ φ z = c ∧ GenPos Q X Y z := by
  obtain ⟨z, hz, hd, hg⟩ := exists_generic (κ := T × Fin 3 ⊕ T × Fin 3)
    (Sum.elim (fun _ => Y) fun x => X (Q.P x.1 (x.2 + 1) - Q.P x.1 x.2) • Y - Y (Q.P x.1 (x.2 + 1) - Q.P x.1 x.2) • X)
    (Sum.elim (fun x => -Y (Q.P x.1 x.2))
      fun x => X (Q.P x.1 x.2) * Y (Q.P x.1 (x.2 + 1)) - X (Q.P x.1 (x.2 + 1)) * Y (Q.P x.1 x.2))
    (fun k h0 => by
      rcases k with k | x
      · obtain ⟨h1, h2, h3⟩ := h0
        simp only [Sum.elim_inl] at h1 h2 h3
        refine not_frame hXY hf (hq.trans hp.symm) (hr.trans hp.symm) (i := 0) (j := 1) (Or.inr one_ne_zero) ?_ ?_
        · rw [map_sub Y]; linear_combination h2 - h1
        · rw [map_sub Y]; linear_combination h3 - h1
      · obtain ⟨h1, h2, h3⟩ := h0
        simp only [Sum.elim_inr, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul] at h1 h2 h3
        set a := Q.P x.1 x.2 with ha
        set b := Q.P x.1 (x.2 + 1) with hb
        have hab : a ≠ b := fun e => absurd (Q.injective _ e) ((by decide : ∀ k : Fin 3, k ≠ k + 1) x.2)
        refine not_frame hXY hf (hq.trans hp.symm) (hr.trans hp.symm)
          (i := -Y (b - a)) (j := X (b - a)) ?_ (by rw [map_sub X q, map_sub Y q]; linear_combination h2 - h1)
          (by rw [map_sub X r, map_sub Y r]; linear_combination h3 - h1)
        by_contra hcon
        rw [not_or, not_not, not_not, neg_eq_zero] at hcon
        exact hab (sub_eq_zero.1 (hXY _ (by rw [map_sub, ha, hb, h, h, sub_self]) hcon.2 hcon.1)).symm) hy hε
  refine ⟨z, hz, hd, ?_, fun t k e => hg (.inl (t, k)) ?_, fun t k e => hg (.inr (t, k)) (by rw [areaAt_eq] at e; exact e)⟩
  · have : convexHull ℝ {p, q, r} ⊆ {z | φ z = c} := convexHull_min (by
      rintro _ (rfl | rfl | rfl) <;> assumption) (convex_hyperplane φ.isLinear c)
    exact this hz
  · change Y z + -Y (Q.P t k) = 0; rw [e, add_neg_cancel]

omit [Fintype T] [DecidableEq T] in
/-- **The crossing number tells if a point is in the region.** -/
theorem mem_area_iff_cross (hXY : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0) (h : ∀ t k, φ (Q.P t k) = c) {D : Finset T}
    (hs : ∀ t ∈ D, ∀ u ∈ D, Set.range (Q.P t) = Set.range (Q.P u) → t = u) {z : Fin 3 → ℝ} (hφz : φ z = c)
    (hz : GenPos Q X Y z) : z ∈ area ℝ Q.P D ↔ ∑ x ∈ bd Q.P D, cross X Y z x.1 x.2 ≠ 0 := by
  obtain ⟨g1, g2⟩ := hz
  let f : T → ℤ := fun t => cross X Y z (Q.P t 0) (Q.P t 1) + cross X Y z (Q.P t 1) (Q.P t 2) + cross X Y z (Q.P t 2) (Q.P t 0)
  have hf : ∀ t, z ∈ convexHull ℝ (Set.range (Q.P t)) ↔ f t ≠ 0 := fun t => by
    rw [Triangles.range_eq]
    refine (mem_hull_iff_areaAt hXY ((h _ _).trans hφz.symm) ((h _ _).trans hφz.symm)
      ((h _ _).trans hφz.symm) (g2 t 0) (g2 t 1) (g2 t 2)).trans ?_
    exact cross_triangle (g1 _ _) (g1 _ _) (g1 _ _) (g2 t 0) (g2 t 1) (g2 t 2)
  have hsum : ∑ t ∈ D, f t = ∑ x ∈ bd Q.P D, cross X Y z x.1 x.2 := sum_edges (D := D) Q.coh (cross_swap X Y z)
  rw [← hsum]
  constructor
  · intro hz
    obtain ⟨t₀, ht₀, hz⟩ := Set.mem_iUnion₂.1 hz
    rw [sum_eq_single_of_mem t₀ ht₀ fun t ht hne => ?_]
    · exact (hf t₀).1 hz
    · -- two triangles do not both contain `z`
      by_contra h0
      have hm := Q.meet t₀ t z hz ((hf t).2 h0)
      have hall : ∀ {t u}, z ∈ convexHull ℝ (Set.range (Q.P t) ∩ Set.range (Q.P u)) →
          Set.range (Q.P t) ⊆ Set.range (Q.P u) := by
        rintro t u hm _ ⟨k, rfl⟩
        by_contra hk
        have hsub : Set.range (Q.P t) ∩ Set.range (Q.P u) ⊆ {Q.P t (k + 1), Q.P t (k + 1 + 1)} := by
          rintro _ ⟨⟨l, rfl⟩, hl⟩
          rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k l with rfl | rfl | rfl
          exacts [absurd hl hk, Or.inl rfl, Or.inr rfl]
        have hz2 := convexHull_mono hsub hm
        rw [convexHull_pair] at hz2
        obtain ⟨i, j, -, -, hij, e⟩ := hz2
        refine g2 t (k + 1) ?_
        obtain rfl : i = 1 - j := by linarith
        rw [← e]
        simp only [areaAt, map_add, map_smul, smul_eq_mul]; ring
      exact hne (hs t ‹_› t₀ ht₀ ((hall (by rw [Set.inter_comm]; exact hm)).antisymm (hall hm)))
  · intro h0
    by_contra hz
    exact h0 (sum_eq_zero fun t ht => by
      by_contra h1; exact hz (Set.mem_iUnion₂.2 ⟨t, ht, (hf t).2 h1⟩))

/-- Off an edge, and not at the height of its ends, the crossing with this edge does not change. -/
lemma cross_locally_constant (hXY : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0) {a b x : Fin 3 → ℝ} (ha : φ a = φ x) (hb : φ b = φ x)
    (hYa : Y a ≠ Y x) (hYb : Y b ≠ Y x) (hx : x ∉ segment ℝ a b) : ∀ᶠ y in 𝓝 x, cross X Y y a b = cross X Y x a b := by
  have cY := Y.continuous_of_finiteDimensional
  have cX := X.continuous_of_finiteDimensional
  have cA : ContinuousAt (fun y => areaAt X Y y a b) x := by unfold areaAt; fun_prop
  have lo : ∀ {r}, r < Y x → ∀ᶠ y in 𝓝 x, r < Y y := fun h => cY.continuousAt.eventually_const_lt h
  have hi : ∀ {r}, Y x < r → ∀ᶠ y in 𝓝 x, Y y < r := fun h => cY.continuousAt.eventually_lt_const h
  have ne : Y a < Y x ∧ Y x < Y b ∨ Y b < Y x ∧ Y x < Y a → areaAt X Y x a b ≠ 0 := by
    intro h h0
    have hd : Y b - Y a ≠ 0 := by rcases h with h | h <;> intro h' <;> linarith [h.1, h.2]
    have e1 : (Y x - Y a) / (Y b - Y a) * (Y b - Y a) = Y x - Y a := div_mul_cancel₀ _ hd
    set r := (Y x - Y a) / (Y b - Y a) with hr
    have h1 : x - (a + r • (b - a)) = 0 := by
      refine hXY _ ?_ ?_ ?_
      · simp only [map_sub, map_add, map_smul, ha, hb]; simp
      · refine (mul_eq_zero.1 (?_ : (Y b - Y a) * _ = 0)).resolve_left hd
        unfold areaAt at h0
        simp only [map_sub, map_add, map_smul, smul_eq_mul]
        linear_combination -h0 - (X b - X a) * e1
      · simp only [map_sub, map_add, map_smul, smul_eq_mul]
        linear_combination -e1
    refine hx ⟨1 - r, r, ?_, ?_, by ring, by rw [sub_eq_zero.1 h1]; module⟩
    · rw [sub_nonneg]
      rcases h with h | h
      · exact (div_le_one (by linarith [h.1, h.2])).2 (by linarith [h.2])
      · exact (div_le_one_of_neg (by linarith [h.1, h.2])).2 (by linarith [h.1])
    · rcases h with h | h
      · exact div_nonneg (by linarith [h.1]) (by linarith [h.1, h.2])
      · exact div_nonneg_of_nonpos (by linarith [h.2]) (by linarith [h.1, h.2])
  rcases lt_or_gt_of_ne hYa with h1 | h1 <;> rcases lt_or_gt_of_ne hYb with h2 | h2
  · filter_upwards [lo h1, lo h2] with y g1 g2
    simp [cross, h1.not_gt, h2.not_gt, g1.not_gt, g2.not_gt]
  · rcases lt_or_gt_of_ne (ne (Or.inl ⟨h1, h2⟩)) with h3 | h3
    · filter_upwards [lo h1, hi h2, cA.eventually_lt_const h3] with y g1 g2 g3
      simp [cross, h2.not_gt, g2.not_gt, h3.not_gt, g3.not_gt]
    · filter_upwards [lo h1, hi h2, cA.eventually_const_lt h3] with y g1 g2 g3
      simp [cross, h1, h2, h3, g1, g2, g3]
  · rcases lt_or_gt_of_ne (ne (Or.inr ⟨h2, h1⟩)) with h3 | h3
    · filter_upwards [hi h1, lo h2, cA.eventually_lt_const h3] with y g1 g2 g3
      simp [cross, h1, h2, h3, g1, g2, g3, h1.not_gt, g1.not_gt]
    · filter_upwards [hi h1, lo h2, cA.eventually_const_lt h3] with y g1 g2 g3
      simp [cross, h1.not_gt, g1.not_gt, h3.not_gt, g3.not_gt]
  · filter_upwards [hi h1, hi h2] with y g1 g2
    simp [cross, h1.not_gt, h2.not_gt, g1.not_gt, g2.not_gt]

/-- **The region without its boundary edges is open in the plane.** -/
theorem area_nhds {e : Fin 3 → ℝ} (he : φ e = 1) (h : ∀ t k, φ (Q.P t k) = c) {D : Finset T}
    (hs : ∀ t ∈ D, ∀ u ∈ D, Set.range (Q.P t) = Set.range (Q.P u) → t = u) {x : Fin 3 → ℝ} (hx : x ∈ area ℝ Q.P D)
    (hE : x ∉ edgeUnion ℝ (bd Q.P D)) : ∀ᶠ y in 𝓝 x, φ y = c → y ∈ area ℝ Q.P D := by
  obtain ⟨X, Y₀, hXY₀⟩ := exists_flat_coords he
  obtain ⟨t₀, ht₀, hxt⟩ := Set.mem_iUnion₂.1 hx
  have lev : ∀ {s : Set (Fin 3 → ℝ)}, (∀ y ∈ s, φ y = c) → ∀ y ∈ convexHull ℝ s, φ y = c := fun {s} h y hy =>
    (convexHull_min (t := {y | φ y = c}) h (convex_hyperplane φ.isLinear c)) hy
  have hφx : φ x = c := lev (by rintro _ ⟨k, rfl⟩; exact h t₀ k) x hxt
  have hbd : ∀ y ∈ bd Q.P D, (φ y.1 = c ∧ φ y.2 = c) ∧ x ∉ segment ℝ y.1 y.2 := fun y hy => by
    obtain ⟨t, -, k, hk⟩ := mem_dirs.1 (mem_bd.1 hy).1
    refine ⟨?_, fun h => hE (Set.mem_iUnion₂.2 ⟨y, hy, h⟩)⟩
    rw [← hk]; exact ⟨h _ _, h _ _⟩
  -- turn the second coordinate
  obtain ⟨r, hr⟩ : ∃ r : ℝ, ∀ y ∈ bd Q.P D, (Y₀ + r • X) y.1 ≠ (Y₀ + r • X) x ∧ (Y₀ + r • X) y.2 ≠ (Y₀ + r • X) x := by
    have hfin : (⋃ y ∈ bd Q.P D, {r : ℝ | (Y₀ + r • X) y.1 = (Y₀ + r • X) x} ∪ {r : ℝ | (Y₀ + r • X) y.2 = (Y₀ + r • X) x}).Finite := by
      have one : ∀ {v}, φ v = c → v ≠ x → {r : ℝ | (Y₀ + r • X) v = (Y₀ + r • X) x}.Finite := fun {v} hv hne => by
        refine Set.Subsingleton.finite fun r hr s hs => ?_
        simp only [Set.mem_setOf_eq, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul] at hr hs
        by_contra hrs
        have h1 : X v - X x = 0 := (mul_eq_zero.1 (by linear_combination hr - hs : (r - s) * (X v - X x) = 0)).resolve_left
          (sub_ne_zero.2 hrs)
        exact hne (sub_eq_zero.1 (hXY₀ _ (by rw [map_sub, hv, hφx, sub_self]) (by rw [map_sub, h1])
          (by rw [map_sub]; linear_combination hr - r * h1)))
      refine Set.Finite.biUnion (finite_toSet _) fun y hy => ?_
      obtain ⟨⟨h1, h2⟩, h3⟩ := hbd y hy
      exact (one h1 fun e => h3 (e ▸ left_mem_segment ℝ _ _)).union (one h2 fun e => h3 (e ▸ right_mem_segment ℝ _ _))
    obtain ⟨r, hr⟩ := hfin.exists_notMem
    simp only [Set.mem_iUnion, Set.mem_union, Set.mem_setOf_eq, not_exists, not_or] at hr
    exact ⟨r, fun y hy => hr y hy⟩
  set Y := Y₀ + r • X with hY
  have hXY : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0 := fun z h1 h2 h3 => hXY₀ z h1 h2 (by
    simpa [hY, h2] using h3)
  have hcr : ∀ᶠ y in 𝓝 x, ∀ z ∈ bd Q.P D, cross X Y y z.1 z.2 = cross X Y x z.1 z.2 := by
    rw [Filter.eventually_all_finset]
    intro z hz
    obtain ⟨⟨h1, h2⟩, h3⟩ := hbd z hz
    exact cross_locally_constant hXY (h1.trans hφx.symm) (h2.trans hφx.symm) (hr z hz).1 (hr z hz).2 h3
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 hcr
  have hsum : ∀ {y}, dist y x < ε → ∑ z ∈ bd Q.P D, cross X Y y z.1 z.2 = ∑ z ∈ bd Q.P D, cross X Y x z.1 z.2 := fun h =>
    sum_congr rfl fun z hz => hball h z hz
  have h0 : ∑ z ∈ bd Q.P D, cross X Y x z.1 z.2 ≠ 0 := by
    rw [Triangles.range_eq] at hxt
    obtain ⟨z, hz, hd, hφz, hg⟩ := exists_generic_mem hXY h (Q.frame t₀) (h _ _) (h _ _) (h _ _) hxt hε
    rw [← hsum (by rw [dist_comm]; exact hd)]
    exact (mem_area_iff_cross hXY h hs hφz hg).1 (Set.mem_iUnion₂.2 ⟨t₀, ht₀, by rw [Triangles.range_eq]; exact hz⟩)
  refine Metric.eventually_nhds_iff.2 ⟨ε, hε, fun y hy hφy => ?_⟩
  by_contra hcon
  obtain ⟨η, hη, hmiss⟩ := Metric.isOpen_iff.1 (isClosed_area Q D).isOpen_compl y hcon
  have lin : ∀ k, φ (Q.P t₀ k - Q.P t₀ 0) = 0 := fun k => by rw [map_sub, h, h, sub_self]
  obtain ⟨z, -, hd, hφz, hg⟩ := exists_generic_mem hXY h (y := y) (p := y) (q := y + (Q.P t₀ 1 - Q.P t₀ 0)) (r := y + (Q.P t₀ 2 - Q.P t₀ 0))
    (fun u v huv => Q.frame t₀ u v (by rw [← huv]; module)) hφy (by rw [map_add, lin, hφy, add_zero])
    (by rw [map_add, lin, hφy, add_zero]) (subset_convexHull ℝ _ (by simp)) (lt_min hη (sub_pos.2 hy))
  refine hmiss (by rw [Metric.mem_ball, dist_comm]; exact hd.trans_le (min_le_left _ _)) ((mem_area_iff_cross hXY h hs hφz hg).2 ?_)
  rw [hsum]
  · exact h0
  · have := dist_triangle z y x
    have h2 := hd.trans_le (min_le_right _ _)
    rw [dist_comm] at h2
    linarith

/-- **A connected part of the plane off the boundary edges is inside the region or outside of it.** -/
theorem subset_or_disjoint {e : Fin 3 → ℝ} (he : φ e = 1) (h : ∀ t k, φ (Q.P t k) = c) {D : Finset T}
    (hs : ∀ t ∈ D, ∀ u ∈ D, Set.range (Q.P t) = Set.range (Q.P u) → t = u) {Z : Set (Fin 3 → ℝ)} (hZ : IsPreconnected Z)
    (hφ : ∀ x ∈ Z, φ x = c) (hE : Disjoint Z (edgeUnion ℝ (bd Q.P D))) : Z ⊆ area ℝ Q.P D ∨ Disjoint Z (area ℝ Q.P D) := by
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨h1, h2⟩ := hcon
  obtain ⟨x, hxZ, hx⟩ := Set.not_subset.1 h1
  obtain ⟨y, hyZ, hy⟩ := Set.not_disjoint_iff.1 h2
  have hop : IsOpen {x | ∀ᶠ y in 𝓝 x, φ y = c → y ∈ area ℝ Q.P D} := isOpen_iff_eventually.2 fun x hx =>
    hx.eventually_nhds
  obtain ⟨z, hz, h3, h4⟩ := hZ _ _ hop (isClosed_area Q D).isOpen_compl (fun z hz => by
    by_cases hz' : z ∈ area ℝ Q.P D
    · exact Or.inl (area_nhds he h hs hz' fun h => Set.disjoint_left.1 hE hz h)
    · exact Or.inr hz') ⟨y, hyZ, area_nhds he h hs hy fun h => Set.disjoint_left.1 hE hyZ h⟩ ⟨x, hxZ, hx⟩
  exact h4 (h3.self_of_nhds (hφ z hz))

end QOU.MathlibExt.PL
