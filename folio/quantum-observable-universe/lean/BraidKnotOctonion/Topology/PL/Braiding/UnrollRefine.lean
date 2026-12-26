/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollGraded
import BraidKnotOctonion.Topology.PL.PolygonSample

set_option autoImplicit false

/-!
# A braided link is Δ-equivalent to a graded one

Insert, on every edge `[a, b]` of a braided link, the point where the ray of each vertex
direction `c` crosses the edge, whenever `c` lies strictly inside the edge's cone. The result is
Δ-equivalent (the points are inserted on edges), still braided (sub-edges of a positively turning
edge turn positively), and **graded**: no vertex direction lies strictly inside the cone of any
new edge.

## Why it is graded

Every new vertex lies on the ray of an old vertex. If an old direction `c` were strictly inside
the cone of a new edge `[x, y] ⊆ [a, b]`, the function `τ ↦ turn (a + τ (b - a)) c`, affine in
`τ`, would be positive at `x` and negative at `y`: so `c` is strictly inside the cone of `[a, b]`
too, and its crossing time, where the function vanishes, lies strictly between `x` and `y`. But
that crossing point was inserted, and `x`, `y` are consecutive.

## What is a DEFINITION here

* `crossT a b c` — the time at which the ray of `c` crosses `[a, b]`.
* `Unroll.crossTimes L m`, `Unroll.refTimes L m` — the inserted times of component `m`, and all
  its sample times.

## What is a THEOREM here

* `Polygon.sample_edge` — consecutive sample times lie on one edge, with no sample time between.
* `PolygonalLink.IsBraided.exists_graded` — **a braided link is Δ-equivalent to a graded link
  with as many components.**
* `PolygonalLink.IsBraided.exists_angular` — so, with `IsGraded.exists_angular`, **a braided
  link with a component is Δ-equivalent to the closure of an angular closed braid.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

/-! ## 1. Turning along an edge -/

lemma turn_affine_left (a b c : Fin 3 → ℝ) (τ : ℝ) :
    turn (a + τ • (b - a)) c = turn a c + τ * (turn b c - turn a c) := by
  simp only [turn, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

lemma turn_affine_both (a b : Fin 3 → ℝ) (τ τ' : ℝ) :
    turn (a + τ • (b - a)) (a + τ' • (b - a)) = (τ' - τ) * turn a b := by
  simp only [turn, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

/-- The time at which the ray of `c` crosses the edge `[a, b]`. -/
noncomputable def crossT (a b c : Fin 3 → ℝ) : ℝ := turn a c * (turn a c - turn b c)⁻¹

lemma crossT_spec {a b c : Fin 3 → ℝ} (h1 : 0 < turn a c) (h2 : 0 < turn c b) :
    crossT a b c * (turn a c - turn b c) = turn a c ∧ 0 < turn a c - turn b c := by
  have hd : 0 < turn a c - turn b c := by have := turn_swap c b; linarith
  exact ⟨by rw [crossT, mul_assoc, inv_mul_cancel₀ hd.ne', mul_one], hd⟩

lemma crossT_mem {a b c : Fin 3 → ℝ} (h1 : 0 < turn a c) (h2 : 0 < turn c b) :
    0 < crossT a b c ∧ crossT a b c < 1 := by
  obtain ⟨he, hd⟩ := crossT_spec h1 h2
  have hb := turn_swap c b
  constructor
  · by_contra hn; push_neg at hn; nlinarith
  · by_contra hn; push_neg at hn; nlinarith

lemma turn_crossT {a b c : Fin 3 → ℝ} (h1 : 0 < turn a c) (h2 : 0 < turn c b) :
    turn (a + crossT a b c • (b - a)) c = 0 := by
  obtain ⟨he, -⟩ := crossT_spec h1 h2
  rw [turn_affine_left]; linear_combination (-1 : ℝ) * he

/-- **The crossing point is on the ray of `c`.** -/
lemma hor_crossT {a b c : Fin 3 → ℝ} (hab : 0 < turn a b) (h1 : 0 < turn a c)
    (h2 : 0 < turn c b) :
    ∃ l : ℝ, 0 < l ∧ hor (a + crossT a b c • (b - a)) = l • hor c := by
  have hz := turn_crossT h1 h2
  obtain ⟨-, ht1⟩ := crossT_mem h1 h2
  have hpb : 0 < det2 (hor (a + crossT a b c • (b - a))) (hor b) := by
    have : turn (a + crossT a b c • (b - a)) b = (1 - crossT a b c) * turn a b := by
      simp only [turn, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
    rw [← turn_eq_det2, this]
    exact mul_pos (by linarith) hab
  have hcp : det2 (hor c) (hor (a + crossT a b c • (b - a))) = 0 := by
    rw [← turn_eq_det2, turn_swap, hz, neg_zero]
  exact eq_smul_of_det2_eq_zero (show 0 < det2 (hor c) (hor b) from h2) hcp hpb

/-- **Scaling a direction keeps the sign of turning.** -/
lemma turn_pos_of_hor_eq {x y c : Fin 3 → ℝ} {l : ℝ} (hl : 0 < l) (h : hor y = l • hor c) :
    (0 < turn x y ↔ 0 < turn x c) ∧ (0 < turn y x ↔ 0 < turn c x) := by
  rw [turn_eq_det2, turn_eq_det2, turn_eq_det2, turn_eq_det2, h, det2_smul_right,
    det2_smul_left]
  constructor
  · exact ⟨fun h' => pos_of_mul_pos_right h' hl.le, fun h' => mul_pos hl h'⟩
  · exact ⟨fun h' => pos_of_mul_pos_right h' hl.le, fun h' => mul_pos hl h'⟩

/-! ## 2. Consecutive sample times -/

namespace Polygon

variable (Q : Polygon ℝ (Fin 3 → ℝ))

lemma sample_v (S : Finset ℝ) (h : 3 ≤ (Q.sampleVerts S).length)
    (i : Fin ((ofList ℝ (Q.sampleVerts S) h).n + 1)) :
    (ofList ℝ (Q.sampleVerts S) h).v i =
      Q.param (S.orderEmbOfFin rfl ⟨i.val, by
        have := i.isLt; simp only [ofList_n, length_sampleVerts] at this h; omega⟩) := by
  rw [ofList_v]
  simp only [sampleVerts, List.getElem_map, Finset.orderEmbOfFin_apply]
  rfl

/-- **Consecutive sample times lie on one edge**, at local times `τ < τ'`, and no sample time
lies strictly between them. -/
theorem sample_edge (S : Finset ℝ) (hS : ∀ x ∈ S, 0 ≤ x ∧ x < 1) (hV : Q.vertexTimes ⊆ S)
    (i : ℕ) (hi : i < S.card) :
    ∃ (e : Fin (Q.n + 1)) (τ τ' : ℝ), 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧
      Q.param (S.orderEmbOfFin rfl ⟨i, hi⟩) = Q.v e + τ • (Q.v (Q.next e) - Q.v e) ∧
      Q.param (S.orderEmbOfFin rfl ⟨if i + 1 < S.card then i + 1 else 0,
        by split_ifs <;> omega⟩) = Q.v e + τ' • (Q.v (Q.next e) - Q.v e) ∧
      ∀ τ'', τ < τ'' → τ'' < τ' → ((e : ℝ) + τ'') / (Q.n + 1) ∉ S := by
  set f := S.orderEmbOfFin rfl with hf
  have hN : (0 : ℝ) < Q.n + 1 := by positivity
  have hmem : ∀ k, f k ∈ S := fun k => Finset.orderEmbOfFin_mem S rfl k
  have hsurj : ∀ t ∈ S, ∃ k, f k = t := fun t ht => by
    have : t ∈ Set.range f := by rw [hf, Finset.range_orderEmbOfFin]; exact ht
    exact this
  have hvt : ∀ k : Fin (Q.n + 1), (k : ℝ) / (Q.n + 1) ∈ S := fun k =>
    hV (Finset.mem_image.2 ⟨k, Finset.mem_univ _, rfl⟩)
  have hNs : ∀ x : ℝ, (Q.n + 1 : ℝ) * (x / (Q.n + 1)) = x := fun x => by
    rw [← mul_div_assoc, mul_div_cancel_left₀ _ hN.ne']
  obtain ⟨hs0, hs1⟩ := hS _ (hmem ⟨i, hi⟩)
  obtain ⟨e, u, hu0, hu1, hse⟩ := Q.exists_piece hs0 hs1
  have hpe : ∀ x, (e : ℝ) / (Q.n + 1) ≤ x → x ≤ ((e : ℝ) + 1) / (Q.n + 1) →
      Q.param x = Q.v e + ((Q.n + 1 : ℝ) * x - e) • (Q.v (Q.next e) - Q.v e) :=
    fun x h0 h1 => Q.param_piece e h0 h1
  have hs_lo : (e : ℝ) / (Q.n + 1) ≤ f ⟨i, hi⟩ := by
    rw [hse]; exact div_le_div_of_nonneg_right (by linarith) hN.le
  have hs_hi : f ⟨i, hi⟩ < ((e : ℝ) + 1) / (Q.n + 1) := by
    rw [hse]; exact div_lt_div_of_pos_right (by linarith) hN
  have hps : Q.param (f ⟨i, hi⟩) = Q.v e + u • (Q.v (Q.next e) - Q.v e) := by
    rw [hpe _ hs_lo hs_hi.le, hse, hNs]; congr 2; ring
  -- a time in `S` strictly after `f i` is at least `f (i + 1)`
  have hafter : ∀ t ∈ S, f ⟨i, hi⟩ < t → ∀ h' : i + 1 < S.card, f ⟨i + 1, h'⟩ ≤ t := by
    intro t ht hlt h'
    obtain ⟨k, rfl⟩ := hsurj t ht
    have := f.lt_iff_lt.1 hlt
    exact f.le_iff_le.2 (Fin.mk_le_of_le_val (by simp [Fin.lt_def] at this; omega))
  by_cases hnext : i + 1 < S.card
  · simp only [if_pos hnext]
    set s' := f ⟨i + 1, hnext⟩
    have hlt : f ⟨i, hi⟩ < s' := f.lt_iff_lt.2 (Fin.mk_lt_mk.2 (by omega))
    have hs'_hi : s' ≤ ((e : ℝ) + 1) / (Q.n + 1) := by
      by_cases he : e.val + 1 < Q.n + 1
      · have ht := hvt ⟨e.val + 1, he⟩
        have hc : (((⟨e.val + 1, he⟩ : Fin (Q.n + 1)) : ℕ) : ℝ) = (e : ℝ) + 1 := by push_cast; rfl
        rw [hc] at ht
        exact hafter _ ht hs_hi hnext
      · have he' : (e : ℝ) + 1 = Q.n + 1 := by
          have : e.val = Q.n := by omega
          rw [this]
        rw [he', div_self hN.ne']
        exact (hS _ (hmem _)).2.le
    refine ⟨e, u, (Q.n + 1 : ℝ) * s' - e, hu0, ?_, ?_, hps, ?_, ?_⟩
    · have : (Q.n + 1 : ℝ) * f ⟨i, hi⟩ < (Q.n + 1) * s' := mul_lt_mul_of_pos_left hlt hN
      rw [hse, hNs] at this; linarith
    · have := mul_le_mul_of_nonneg_left hs'_hi hN.le
      rw [hNs] at this; linarith
    · exact hpe _ (hs_lo.trans hlt.le) hs'_hi
    · intro x hx hx' hxS
      obtain ⟨k, hk⟩ := hsurj _ hxS
      have h1 : f ⟨i, hi⟩ < f k := by
        rw [hk, hse]; exact div_lt_div_of_pos_right (by linarith) hN
      have h2 : f k < s' := by
        rw [hk, div_lt_iff₀ hN]
        have := mul_comm s' (Q.n + 1 : ℝ)
        linarith
      have := f.lt_iff_lt.1 h1
      have := f.lt_iff_lt.1 h2
      simp only [Fin.lt_def] at *
      omega
  · simp only [if_neg hnext]
    have hlast : i + 1 = S.card := by omega
    have hmax : ∀ k, f k ≤ f ⟨i, hi⟩ := fun k =>
      f.le_iff_le.2 (Fin.mk_le_of_le_val (by have := k.isLt; simp only [Fin.val_mk]; omega))
    have hz : (0 : ℝ) ∈ S := by
      have := hvt 0
      simpa using this
    have hf0 : f ⟨0, by omega⟩ = 0 := by
      obtain ⟨k, hk⟩ := hsurj 0 hz
      have h1 : f ⟨0, by omega⟩ ≤ f k := f.le_iff_le.2 (Fin.mk_le_of_le_val (Nat.zero_le _))
      exact le_antisymm (hk ▸ h1) (hS _ (hmem _)).1
    have heL : e = Fin.last Q.n := by
      have hl := hmax ⟨_, Nat.zero_lt_one.trans_le (by omega)⟩
      obtain ⟨k, hk⟩ := hsurj _ (hvt (Fin.last Q.n))
      have h1 := hmax k
      rw [hk, hse] at h1
      have h2 := (div_le_div_iff_of_pos_right hN).1 h1
      simp only [Fin.val_last] at h2
      have h3 : (Q.n : ℝ) < e + 1 := by linarith
      have h4 : Q.n < e.val + 1 := by exact_mod_cast h3
      exact Fin.ext (by simp only [Fin.val_last]; omega)
    refine ⟨e, u, 1, hu0, hu1, le_rfl, hps, ?_, ?_⟩
    · rw [hf0, Q.param_zero, one_smul, add_sub_cancel, heL, next_last]
    · intro x hx hx' hxS
      obtain ⟨k, hk⟩ := hsurj _ hxS
      have h1 := hmax k
      rw [hk, hse] at h1
      have := (div_le_div_iff_of_pos_right hN).1 h1
      linarith

end Polygon

/-! ## 3. The refinement -/

namespace Unroll

variable (L : PolygonalLink ℝ (Fin 3 → ℝ))

/-- The vertices of the link. -/
abbrev Vtx := (j : Fin L.k) × Fin ((L.comp j).n + 1)

/-- A vertex of the link. -/
def vtx (c : Vtx L) : Fin 3 → ℝ := (L.comp c.1).v c.2

/-- The inserted times of component `m`: the crossing time of every vertex direction strictly
inside an edge cone. -/
noncomputable def crossTimes (m : Fin L.k) : Finset ℝ :=
  ((Finset.univ : Finset (Fin ((L.comp m).n + 1) × Vtx L)).filter fun ec =>
      0 < turn ((L.comp m).v ec.1) (vtx L ec.2) ∧
        0 < turn (vtx L ec.2) ((L.comp m).v ((L.comp m).next ec.1))).image fun ec =>
    ((ec.1 : ℝ) + crossT ((L.comp m).v ec.1) ((L.comp m).v ((L.comp m).next ec.1))
      (vtx L ec.2)) / ((L.comp m).n + 1)

/-- All sample times of component `m`. -/
noncomputable def refTimes (m : Fin L.k) : Finset ℝ := (L.comp m).vertexTimes ∪ crossTimes L m

lemma refTimes_vertex (m : Fin L.k) : (L.comp m).vertexTimes ⊆ refTimes L m :=
  Finset.subset_union_left

lemma refTimes_mem (m : Fin L.k) : ∀ x ∈ refTimes L m, 0 ≤ x ∧ x < 1 := by
  intro x hx
  have hN : (0 : ℝ) < (L.comp m).n + 1 := by positivity
  rcases Finset.mem_union.1 hx with hx | hx
  · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hx
    exact (L.comp m).vtime_mem_Ico k
  · obtain ⟨⟨e, c⟩, he, rfl⟩ := Finset.mem_image.1 hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at he
    obtain ⟨h0, h1⟩ := crossT_mem he.1 he.2
    have hel : (e : ℝ) + 1 ≤ (L.comp m).n + 1 := by
      have := e.isLt; exact_mod_cast this
    constructor
    · positivity
    · rw [div_lt_one hN]; linarith

/-- **Every sample point lies on the ray of a vertex of the link.** -/
lemma refTimes_ray (hL : L.IsBraided) (m : Fin L.k) (t : ℝ) (ht : t ∈ refTimes L m) :
    ∃ (c : Vtx L) (l : ℝ), 0 < l ∧ hor ((L.comp m).param t) = l • hor (vtx L c) := by
  have hN : (0 : ℝ) < (L.comp m).n + 1 := by positivity
  rcases Finset.mem_union.1 ht with ht | ht
  · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 ht
    exact ⟨⟨m, k⟩, 1, one_pos, by rw [Polygon.param_vtime, one_smul]; rfl⟩
  · obtain ⟨⟨e, c⟩, he, rfl⟩ := Finset.mem_image.1 ht
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at he
    obtain ⟨h0, h1⟩ := crossT_mem he.1 he.2
    have hp := (L.comp m).param_piece e
      (x := ((e : ℝ) + crossT ((L.comp m).v e) ((L.comp m).v ((L.comp m).next e)) (vtx L c)) /
        ((L.comp m).n + 1))
      (div_le_div_of_nonneg_right (by linarith) hN.le)
      (div_le_div_of_nonneg_right (by linarith) hN.le)
    rw [← mul_div_assoc, mul_div_cancel_left₀ _ hN.ne', add_sub_cancel_left] at hp
    rw [hp]
    obtain ⟨l, hl, hh⟩ := hor_crossT (hL m e) he.1 he.2
    exact ⟨c, l, hl, hh⟩

/-- The refined component. -/
noncomputable def refComp (m : Fin L.k) : Polygon ℝ (Fin 3 → ℝ) :=
  Polygon.ofList ℝ ((L.comp m).sampleVerts (refTimes L m))
    (by rw [Polygon.length_sampleVerts]; exact (L.comp m).three_le_card (refTimes_vertex L m))

lemma refComp_n (m : Fin L.k) : (refComp L m).n + 1 = (refTimes L m).card := by
  have := (L.comp m).three_le_card (refTimes_vertex L m)
  simp only [refComp, Polygon.ofList_n, Polygon.length_sampleVerts]; omega

/-- **The refined component through its vertices and edges**: each edge of the refined
component lies on an old edge, at local times `τ < τ'`, with no inserted time between. -/
lemma refComp_edge (m : Fin L.k) (i : Fin ((refComp L m).n + 1)) :
    ∃ (e : Fin ((L.comp m).n + 1)) (τ τ' : ℝ), 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧
      (refComp L m).v i = (L.comp m).v e + τ • ((L.comp m).v ((L.comp m).next e) - (L.comp m).v e) ∧
      (refComp L m).v ((refComp L m).next i) =
        (L.comp m).v e + τ' • ((L.comp m).v ((L.comp m).next e) - (L.comp m).v e) ∧
      ∀ τ'', τ < τ'' → τ'' < τ' → ((e : ℝ) + τ'') / ((L.comp m).n + 1) ∉ refTimes L m := by
  have hc := refComp_n L m
  have hi : i.val < (refTimes L m).card := by have := i.isLt; omega
  obtain ⟨e, τ, τ', h0, h1, h2, hx, hy, hb⟩ := (L.comp m).sample_edge (refTimes L m)
    (refTimes_mem L m) (refTimes_vertex L m) i.val hi
  refine ⟨e, τ, τ', h0, h1, h2, (Polygon.sample_v (L.comp m) (refTimes L m) _ i).trans hx,
    (Polygon.sample_v (L.comp m) (refTimes L m) _ _).trans (Eq.trans ?_ hy), hb⟩
  congr 2
  apply Fin.ext
  simp only
  rw [Polygon.next_val]
  have : (refComp L m).n = (refTimes L m).card - 1 := by omega
  split_ifs with h3 h4 h4 <;> omega

lemma refComp_ray (hL : L.IsBraided) (m : Fin L.k) (i : Fin ((refComp L m).n + 1)) :
    ∃ (c : Vtx L) (l : ℝ), 0 < l ∧ hor ((refComp L m).v i) = l • hor (vtx L c) := by
  rw [show (refComp L m).v i = _ from Polygon.sample_v (L.comp m) (refTimes L m) _ i]
  exact refTimes_ray L hL m _ (Finset.orderEmbOfFin_mem _ _ _)

/-- **No vertex direction lies strictly inside the cone of a refined edge.** -/
lemma refComp_empty (hL : L.IsBraided) (m : Fin L.k) (i : Fin ((refComp L m).n + 1))
    (c : Vtx L) :
    ¬ (0 < turn ((refComp L m).v i) (vtx L c) ∧
      0 < turn (vtx L c) ((refComp L m).v ((refComp L m).next i))) := by
  rintro ⟨hx, hy⟩
  obtain ⟨e, τ, τ', h0, h1, h2, ex, ey, hb⟩ := refComp_edge L m i
  rw [ex, turn_affine_left] at hx
  rw [ey, turn_swap, turn_affine_left] at hy
  set a := (L.comp m).v e
  set b := (L.comp m).v ((L.comp m).next e)
  have hBA : turn b (vtx L c) - turn a (vtx L c) < 0 := by nlinarith
  have hA : 0 < turn a (vtx L c) := by nlinarith
  have hB : 0 < turn (vtx L c) b := by rw [turn_swap]; nlinarith
  obtain ⟨hs, hd⟩ := crossT_spec hA hB
  have ht1 : τ < crossT a b (vtx L c) := by nlinarith
  have ht2 : crossT a b (vtx L c) < τ' := by nlinarith
  apply hb _ ht1 ht2
  refine Finset.mem_union_right _ (Finset.mem_image.2 ⟨(e, c), ?_, rfl⟩)
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨hA, hB⟩

lemma refComp_braided (hL : L.IsBraided) (m : Fin L.k) : (refComp L m).IsBraided := by
  intro i
  obtain ⟨e, τ, τ', h0, h1, h2, ex, ey, -⟩ := refComp_edge L m i
  rw [ex, ey, turn_affine_both]
  exact mul_pos (by linarith) (hL m e)

end Unroll

open Unroll in
/-- **A link is Δ-equivalent to the link of its refined components.** -/
theorem PolygonalLink.exists_refined (L : PolygonalLink ℝ (Fin 3 → ℝ)) :
    ∃ L' : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv L L' ∧
      ∃ hk : L.k = L'.k, ∀ i' : Fin L'.k, L'.comp i' = refComp L (Fin.cast hk.symm i') := by
  have key : ∀ j, j ≤ L.k → ∃ Lj : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv L Lj ∧
      ∃ hj : L.k = Lj.k, ∀ i, Lj.comp (Fin.cast hj i) =
        if (i : ℕ) < j then refComp L i else L.comp i := by
    intro j
    induction j with
    | zero => exact fun _ => ⟨L, Relation.EqvGen.refl _, rfl, fun i => by simp⟩
    | succ j ih =>
      intro hjk
      obtain ⟨Lj, hd, hj, hcj⟩ := ih (by omega)
      set i0 : Fin L.k := ⟨j, by omega⟩
      have hm : Lj.comp (Fin.cast hj i0) = L.comp i0 := by rw [hcj]; simp [i0]
      have hr := PolygonalLink.reaches_sampleVerts Lj (Fin.cast hj i0) (refTimes L i0)
        (refTimes_mem L i0) (by rw [hm]; exact refTimes_vertex L i0)
      obtain ⟨L', hd', hk', hc'⟩ := hr
      refine ⟨L', Relation.EqvGen.trans _ _ _ hd hd', hj.trans hk', fun i => ?_⟩
      have := hc' (Fin.cast hj i)
      rw [Fin.cast_cast] at this
      rw [this]
      by_cases hi : i = i0
      · subst hi
        simp only [Function.update_self, i0, Nat.lt_succ_self, if_true, refComp]
        exact Polygon.ofList_congr _ (by rw [hm])
      · rw [Function.update_of_ne (fun h => hi (Fin.cast_injective _ h)), hcj]
        have hv : (i : ℕ) ≠ j := fun h => hi (Fin.ext h)
        by_cases hlt : (i : ℕ) < j
        · simp [hlt, show (i : ℕ) < j + 1 by omega]
        · simp [hlt, show ¬ (i : ℕ) < j + 1 by omega]
  obtain ⟨L', hd, hk, hc⟩ := key L.k le_rfl
  refine ⟨L', hd, hk, fun i' => ?_⟩
  have := hc (Fin.cast hk.symm i')
  rw [Fin.cast_cast, Fin.cast_eq_self, if_pos (Fin.is_lt _)] at this
  exact this

open Unroll in
/-- **The link of the refined components is graded.** -/
theorem PolygonalLink.IsBraided.isGraded_refined {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.IsBraided) (hk : L.k = L'.k)
    (hc' : ∀ i' : Fin L'.k, L'.comp i' = refComp L (Fin.cast hk.symm i')) : L'.IsGraded := by
  refine ⟨fun i' => ?_, fun i' e j' c => ?_⟩
  · rw [hc']; exact refComp_braided L hL _
  · -- the vertex `c` of `L'` lies on the ray of a vertex of `L`
    have hv : ∀ (j' : Fin L'.k) (c : Fin ((L'.comp j').n + 1)), ∃ (c' : Vtx L) (l : ℝ),
        0 < l ∧ hor ((L'.comp j').v c) = l • hor (vtx L c') := by
      intro j' c
      have h := hc' j'
      revert c
      rw [h]
      exact refComp_ray L hL _
    obtain ⟨c', l, hl, hh⟩ := hv j' c
    rw [(turn_pos_of_hor_eq (x := (L'.comp i').v e) hl hh).1,
      (turn_pos_of_hor_eq (x := (L'.comp i').v ((L'.comp i').next e)) hl hh).2]
    have h := hc' i'
    revert e
    rw [h]
    exact fun e => refComp_empty L hL _ e c'

/-- **A braided link is Δ-equivalent to a graded link with as many components.** -/
theorem PolygonalLink.IsBraided.exists_graded {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.IsBraided) : ∃ L' : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv L L' ∧ L'.IsGraded ∧
      L'.k = L.k := by
  obtain ⟨L', hd, hk, hc⟩ := L.exists_refined
  exact ⟨L', hd, hL.isGraded_refined hk hc, hk.symm⟩

end QOU.MathlibExt.PL

namespace QOU.MathlibExt.PL

/-- **A braided link with a component is Δ-equivalent to an angular closed braid**: positive
projective data, directions turning positively once around the axis with pairwise disjoint
sectors, slab-distinct strands. -/
theorem PolygonalLink.IsBraided.exists_angular {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.IsBraided) (hk : 0 < L.k) :
    ∃ (n M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ)
      (D : Fin n → ℕ → ℝ × ℝ) (h : PassInjective M σ (angVert d D)),
      (∀ p k, k < M → 0 < (D p k).1) ∧ (∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) ∧
      SectorsDisjoint M d ∧ SlabDistinct M σ D ∧
      DeltaEquiv L (passClosure M σ (angVert d D) hM h) := by
  obtain ⟨L', hd, hg, hk'⟩ := hL.exists_graded
  obtain ⟨n, M, hM, σ, d, D, h, h1, h2, h3, h4, h5⟩ := hg.exists_angular (by omega)
  exact ⟨n, M, hM, σ, d, D, h, h1, h2, h3, h4, Relation.EqvGen.trans _ _ _ hd h5⟩

end QOU.MathlibExt.PL
