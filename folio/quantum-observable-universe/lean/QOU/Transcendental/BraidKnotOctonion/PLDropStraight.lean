/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

set_option autoImplicit false

/-!
# Dropping a nearly straight vertex (issue #8902, PL isotopy to Δ-equivalence, event times)

At an event time of a PL isotopy the moving link degenerates: a vertex of the link comes to lie
on the straight segment between its neighbours. Just before or after the event that vertex `c`
is *nearly* straight, and removing it should be a single Δ-move. This file proves the
geometric half: if at `x₀` the vertex `c` lies strictly inside the closing edge `[v, b]` of a
simple polygon `M`, then for every `x` near `x₀` the triangle `{v, b, c}` meets the rest of
`M`, and any family of segments that avoided `M` at `x₀`, only in `{v, b}`.

## What is a THEOREM here

* `convexHull_triple_ratioPt` — the triangle `{v, b, ratioPt r v b}` is the segment `[v, b]`.
* `eventually_dropStraight` — the statement above.
-/

namespace QOU.MathlibExt.PL

open Set Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A triangle with its third vertex on the segment between the other two is that segment. -/
lemma convexHull_triple_ratioPt {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (v b : E) :
    convexHull ℝ {v, b, ratioPt r v b} = segment ℝ v b := by
  have hc : ratioPt r v b ∈ segment ℝ v b := ratioPt_mem_segment hr0 hr1 v b
  apply Subset.antisymm
  · refine convexHull_min ?_ (convex_segment v b)
    rintro z (rfl | rfl | rfl)
    · exact left_mem_segment ℝ _ _
    · exact right_mem_segment ℝ _ _
    · exact hc
  · rw [← convexHull_pair]
    exact convexHull_mono (by intro z hz; rcases hz with rfl | rfl <;> simp)

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

/-- **Removing a nearly straight vertex: the triangle condition holds near the degenerate
configuration.** Let the vertices `W x` of a polygon depend continuously on `x`, with the polygon
simple at `x₀`; write `a, v, b` for its vertices `iA, last, 0`, so that `[v, b]` is the closing
edge. Let `c x` depend continuously on `x`, with `c x₀` at ratio `r ∈ (0, 1)` from `v` towards
`b`, and let segments `[s j x, t j x]` (finitely many) avoid the polygon at `x₀`. Then for all
`x` near `x₀` the triangle `{v, b, c}` meets the edges `[V k, V (k+1)]` of the path `b … a`, the
edge `[a, v]` and the segments only in `{v, b}`. -/
theorem eventually_dropStraight {N : ℕ} {W : X → Fin (N + 3) → E} (hW : Continuous W)
    (hP : (polyOf ℝ (W x₀)).IsSimple) {c : X → E} (hc : Continuous c) {r : ℝ} (hr0 : 0 < r)
    (hr1 : r < 1) (hc0 : c x₀ = ratioPt r (W x₀ (Fin.last (N + 2))) (W x₀ 0))
    {J : Type*} [Finite J] {s t : J → X → E} (hs : ∀ j, Continuous (s j))
    (ht : ∀ j, Continuous (t j))
    (hR : ∀ j, Disjoint (segment ℝ (s j x₀) (t j x₀)) (polyOf ℝ (W x₀)).carrier) :
    ∀ᶠ x in 𝓝 x₀,
      convexHull ℝ {W x (Fin.last (N + 2)), W x 0, c x} ∩
        (coreSet ℝ (W x) ∪ segment ℝ (W x (iA N)) (W x (Fin.last (N + 2))) ∪
          ⋃ j, segment ℝ (s j x) (t j x)) ⊆ {W x (Fin.last (N + 2)), W x 0} := by
  have hWi : ∀ i, Continuous fun x => W x i := fun i => (continuous_apply i).comp hW
  set a : X → E := fun x => W x (iA N) with ha_def
  set v : X → E := fun x => W x (Fin.last (N + 2)) with hv_def
  set b : X → E := fun x => W x 0 with hb_def
  have ha : Continuous a := hWi _
  have hv : Continuous v := hWi _
  have hb : Continuous b := hWi _
  have hbv : b x₀ ≠ v x₀ := corner_ne hP last_ne_zero'.symm
  have hav : a x₀ ≠ v x₀ := corner_ne hP iA_ne_last
  -- at `x₀` the triangle is the closing edge
  have hT0 : convexHull ℝ {v x₀, b x₀, c x₀} = segment ℝ (v x₀) (b x₀) := by
    rw [hc0]; exact convexHull_triple_ratioPt hr0.le hr1.le _ _
  have hclose : segment ℝ (v x₀) (b x₀) ⊆ (polyOf ℝ (W x₀)).carrier := by
    have := (polyOf ℝ (W x₀)).edge_subset_carrier (Fin.last (N + 2))
    rwa [polyOf_edge_last] at this
  -- the edge `[a, v]` touches the triangle only at `v`
  have hA : ∀ᶠ x in 𝓝 x₀,
      segment ℝ (v x) (a x) ∩ convexHull ℝ {v x, b x, c x} ⊆ {v x} := by
    refine eventually_segment_inter_convexHull_subset hv ha hb hc ?_ ?_ hav
    · rw [hT0, segment_symm]
      exact (corner_adj hP).le
    · rw [hc0, segment_symm]
      exact left_notMem_segment_ratioPt hr0 hr1.le hbv.symm
  -- the first path edge `[b, V 1]` touches the triangle only at `b`
  have hW1 : Continuous fun x => W x 1 := hWi _
  have hB : ∀ᶠ x in 𝓝 x₀,
      segment ℝ (b x) (W x 1) ∩ convexHull ℝ {b x, v x, c x} ⊆ {b x} := by
    refine eventually_segment_inter_convexHull_subset hb hW1 hv hc ?_ ?_ ?_
    · rw [insert_comm, hT0]
      rw [inter_comm]
      exact (corner_adj_zero hP).le
    · rw [hc0]
      exact right_notMem_segment_ratioPt hr0.le hr1 hbv.symm
    · exact corner_ne hP (by simp)
  -- the other path edges miss the triangle
  have hK : ∀ k : Fin (N + 1), k ≠ 0 → ∀ᶠ x in 𝓝 x₀,
      segment ℝ (W x k.castSucc.castSucc) (W x k.succ.castSucc) ∩
        convexHull ℝ {v x, b x, c x} = ∅ := by
    intro k hk
    refine eventually_segment_inter_convexHull_eq_empty (hWi _) (hWi _) hv hb hc ?_
    rw [hT0, ← disjoint_iff_inter_eq_empty]
    exact corner_disj_last hP hk
  have hK' : ∀ᶠ x in 𝓝 x₀, ∀ k : Fin (N + 1), k ≠ 0 →
      segment ℝ (W x k.castSucc.castSucc) (W x k.succ.castSucc) ∩
        convexHull ℝ {v x, b x, c x} = ∅ :=
    eventually_all.mpr fun k => by
      by_cases hk : k = 0
      · exact Eventually.of_forall fun _ h => absurd hk h
      · exact (hK k hk).mono fun _ h _ => h
  -- the segments miss the triangle
  have hS : ∀ᶠ x in 𝓝 x₀, ∀ j,
      segment ℝ (s j x) (t j x) ∩ convexHull ℝ {v x, b x, c x} = ∅ :=
    eventually_all.mpr fun j => by
      refine eventually_segment_inter_convexHull_eq_empty (hs j) (ht j) hv hb hc ?_
      rw [hT0, ← disjoint_iff_inter_eq_empty]
      exact (hR j).mono_right hclose
  filter_upwards [hA, hB, hK', hS] with x hAx hBx hKx hSx
  rintro z ⟨hzT, hz⟩
  rcases hz with (hz | hz) | hz
  · obtain ⟨k, hk⟩ := mem_iUnion.mp hz
    by_cases hk0 : k = 0
    · subst hk0
      have hz' : z ∈ segment ℝ (b x) (W x 1) := by
        simpa [hb_def] using hk
      have : z ∈ ({b x} : Set E) :=
        hBx ⟨hz', by rwa [insert_comm]⟩
      exact Or.inr this
    · have hzz : z ∈ segment ℝ (W x k.castSucc.castSucc) (W x k.succ.castSucc) ∩
          convexHull ℝ {v x, b x, c x} := ⟨hk, hzT⟩
      rw [hKx k hk0] at hzz
      exact absurd hzz (notMem_empty z)
  · have : z ∈ ({v x} : Set E) := hAx ⟨by rwa [segment_symm], hzT⟩
    exact Or.inl (mem_singleton_iff.mp this)
  · obtain ⟨j, hj⟩ := mem_iUnion.mp hz
    have hzz : z ∈ segment ℝ (s j x) (t j x) ∩ convexHull ℝ {v x, b x, c x} := ⟨hj, hzT⟩
    rw [hSx j] at hzz
    exact absurd hzz (notMem_empty z)

end QOU.MathlibExt.PL
