import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.RightNotMemSegmentOfMemOpenSegment
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 3 of 10: `eventually_deltaMove_conds_nhds`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_deltaMove_conds_nhds
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink


/-! ### 1. Open-ball admissibility of a single elementary `Δ`-move -/

/-- **Open-ball `Δ`-move admissibility.** Around any interior point `c₀` of the closing edge
`[a, b]` of component `m`, all four hypotheses of `PolygonalLink.deltaMove` hold on an entire
ambient neighbourhood `𝓝 c₀` in `E`. -/
theorem eventually_deltaMove_conds_nhds (L : PolygonalLink ℝ E) (m : Fin L.k) {c₀ : E}
    (hc₀ : c₀ ∈ openSegment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0)) :
    ∀ᶠ c in 𝓝 c₀,
      c ≠ (L.comp m).v (Fin.last _) ∧
      c ≠ (L.comp m).v 0 ∧
      segment ℝ ((L.comp m).v (Fin.last _)) c ∩ segment ℝ c ((L.comp m).v 0) ⊆ {c} ∧
      convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
        segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) := by
  set P := L.comp m
  set a := P.v (Fin.last P.n)
  set b := P.v 0
  have hP : P.IsSimple := L.simple m
  have hab : a ≠ b := hP.v_last_ne_v_zero
  have hc₀a : c₀ ≠ a := fun h => hab (left_mem_openSegment_iff.mp (h ▸ hc₀))
  have hc₀b : c₀ ≠ b := fun h => hab (right_mem_openSegment_iff.mp (h ▸ hc₀))
  have ev_ca : ∀ᶠ c in 𝓝 c₀, c ≠ a := isOpen_ne.mem_nhds hc₀a
  have ev_cb : ∀ᶠ c in 𝓝 c₀, c ≠ b := isOpen_ne.mem_nhds hc₀b
  have ev_seg : ∀ᶠ c in 𝓝 c₀, segment ℝ a c ∩ segment ℝ c b ⊆ {c} := by
    have h0 : segment ℝ c₀ a ∩ segment ℝ c₀ b ⊆ {c₀} := by
      rw [segment_symm ℝ c₀ a]
      exact segment_inter_segment_subset_of_mem_openSegment hab hc₀
    have ev := eventually_segment_inter_segment_subset (X := E) (x₀ := c₀)
      (o := id) (w := fun _ => a) (y := fun _ => b)
      continuous_id continuous_const continuous_const h0 hc₀b.symm hc₀a.symm
    filter_upwards [ev] with c hc
    rw [segment_symm ℝ a c]
    exact hc
  -- Triangle clearance against every edge of every component
  have hconv₀ : convexHull ℝ ({a, b, c₀} : Set E) = segment ℝ a b :=
    convexHull_triple_of_mem_segment (openSegment_subset_segment ℝ a b hc₀)
  have ev_other : ∀ i : Fin L.k, i ≠ m → ∀ j : Fin ((L.comp i).n + 1),
      ∀ᶠ c in 𝓝 c₀, (L.comp i).edge j ∩ convexHull ℝ {a, b, c} ⊆ segment ℝ a b := by
    intro i hi j
    have hdisj : (L.comp i).edge j ∩ convexHull ℝ {a, b, c₀} = ∅ := by
      rw [hconv₀, ← Polygon.edge_last]
      refine eq_empty_iff_forall_notMem.mpr fun x ⟨hx1, hx2⟩ => ?_
      exact Set.disjoint_left.mp (L.disjoint hi)
        ((L.comp i).edge_subset_carrier j hx1) (P.edge_subset_carrier _ hx2)
    filter_upwards [eventually_segment_inter_convexHull_eq_empty (X := E) (x₀ := c₀)
      (a := fun _ => (L.comp i).v j) (b := fun _ => (L.comp i).v ((L.comp i).next j))
      (p := fun _ => a) (q := fun _ => b) (r := id)
      continuous_const continuous_const continuous_const continuous_const continuous_id
      hdisj] with c hc
    simp only [Polygon.edge, id] at hc ⊢
    rw [hc]
    exact empty_subset _
  have ev_same : ∀ j : Fin (P.n + 1),
      ∀ᶠ c in 𝓝 c₀, P.edge j ∩ convexHull ℝ {a, b, c} ⊆ segment ℝ a b := by
    intro j
    by_cases hj : j = Fin.last P.n
    · subst hj
      exact Filter.Eventually.of_forall fun c => by
        rw [Polygon.edge_last]
        exact inter_subset_left
    · have h0 := hP.2 j (Fin.last P.n) hj
      rw [Polygon.edge_last] at h0
      by_cases h1 : Fin.last P.n = P.next j
      · -- Edge `j` ends at `a`
        have hvj_ne : P.v j ≠ a := fun he => hj (hP.1 he)
        have hsub₀ : segment ℝ a (P.v j) ∩ convexHull ℝ {a, b, c₀} ⊆ {a} := by
          rw [hconv₀, segment_symm ℝ a (P.v j)]
          have hej : P.edge j = segment ℝ (P.v j) a := by
            simp only [Polygon.edge, ← h1, a]
          rw [← hej, h0, if_pos h1]
        have ha_not : a ∉ segment ℝ b c₀ :=
          left_notMem_segment_of_mem_openSegment hab hc₀
        have ev := eventually_segment_inter_convexHull_subset (X := E) (x₀ := c₀)
          (o := fun _ => a) (w := fun _ => P.v j) (y := fun _ => b) (z := id)
          continuous_const continuous_const continuous_const continuous_id
          hsub₀ ha_not hvj_ne
        filter_upwards [ev] with c hc
        have hej : P.edge j = segment ℝ a (P.v j) := by
          rw [Polygon.edge, ← h1, segment_symm]
        simp only [id] at hc
        rw [hej]
        exact hc.trans (Set.singleton_subset_iff.mpr (left_mem_segment ℝ a b))
      · by_cases h2 : j = P.next (Fin.last P.n)
        · -- Edge `j` starts at `b = P.v 0`
          have hj0 : j = 0 := h2.trans P.next_last
          have hvn_ne : P.v (P.next 0) ≠ b := fun he =>
            P.next_ne 0 (hP.1 he)
          have hpair : ∀ x : E, ({b, a, x} : Set E) = {a, b, x} := fun x => by
            ext z; simp [or_left_comm]
          have hsub₀ : segment ℝ b (P.v (P.next 0)) ∩ convexHull ℝ {b, a, c₀} ⊆ {b} := by
            rw [hpair c₀, hconv₀]
            have hej : P.edge j = segment ℝ b (P.v (P.next 0)) := by
              simp only [Polygon.edge, hj0, b]
            rw [← hej, h0, if_neg h1, if_pos h2, hj0]
          have hb_not : b ∉ segment ℝ a c₀ :=
            right_notMem_segment_of_mem_openSegment hab hc₀
          have ev := eventually_segment_inter_convexHull_subset (X := E) (x₀ := c₀)
            (o := fun _ => b) (w := fun _ => P.v (P.next 0)) (y := fun _ => a) (z := id)
            continuous_const continuous_const continuous_const continuous_id
            hsub₀ hb_not hvn_ne
          filter_upwards [ev] with c hc
          have hej : P.edge j = segment ℝ b (P.v (P.next 0)) := by
            simp only [Polygon.edge, hj0, b]
          simp only [id] at hc
          rw [hej, ← hpair c]
          exact hc.trans (Set.singleton_subset_iff.mpr (right_mem_segment ℝ a b))
        · -- Non-adjacent edge of `P`
          have hdisj : P.edge j ∩ convexHull ℝ {a, b, c₀} = ∅ := by
            rw [hconv₀, h0, if_neg h1, if_neg h2]
          filter_upwards [eventually_segment_inter_convexHull_eq_empty (X := E) (x₀ := c₀)
            (a := fun _ => P.v j) (b := fun _ => P.v (P.next j))
            (p := fun _ => a) (q := fun _ => b) (r := id)
            continuous_const continuous_const continuous_const continuous_const continuous_id
            hdisj] with c hc
          simp only [Polygon.edge, id] at hc ⊢
          rw [hc]
          exact empty_subset _
  have ev_all_edges : ∀ᶠ c in 𝓝 c₀, ∀ (i : Fin L.k) (j : Fin ((L.comp i).n + 1)),
      (L.comp i).edge j ∩ convexHull ℝ {a, b, c} ⊆ segment ℝ a b := by
    refine Filter.eventually_all.mpr fun i => Filter.eventually_all.mpr fun j => ?_
    by_cases hi : i = m
    · subst hi; exact ev_same j
    · exact ev_other i hi j
  filter_upwards [ev_ca, ev_cb, ev_seg, ev_all_edges] with c hca hcb hseg hall
  refine ⟨hca, hcb, hseg, Subset.antisymm ?_ ?_⟩
  · rintro x ⟨hxT, hxL⟩
    simp only [PolygonalLink.carrier, Polygon.carrier, mem_iUnion] at hxL
    obtain ⟨i, j, hxj⟩ := hxL
    exact hall i j ⟨hxj, hxT⟩
  · intro x hx
    refine ⟨segment_subset_convexHull (by simp) (by simp) hx, ?_⟩
    have hxedge : x ∈ P.edge (Fin.last P.n) := by rwa [Polygon.edge_last]
    exact L.comp_carrier_subset m (P.edge_subset_carrier _ hxedge)


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
