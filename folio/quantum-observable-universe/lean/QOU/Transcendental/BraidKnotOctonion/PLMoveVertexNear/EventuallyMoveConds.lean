import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.ExistsRatio
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 3 of 3: `eventually_moveConds`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_moveConds
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Near
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {X : Type*} [TopologicalSpace X] {x₀ : X}

/-- **The conditions of `reaches_moveLast` hold near a simple configuration.** Let the vertices
`V x` of a polygon and segments `[s j x, t j x]` depend continuously on `x`, with the polygon
simple and the segments clear of it at `x₀`, and let `w x → V x₀ (last)`. For a fixed small
ratio `r` the buffers `p = v + r (b - v)`, `q = v + r (a - v)` satisfy every condition for all
`x` near `x₀`. -/
theorem eventually_moveConds {N : ℕ} {V : X → Fin (N + 3) → E} (hV : Continuous V)
    (hP : (polyOf ℝ (V x₀)).IsSimple) {w : X → E} (hw : Continuous w)
    (hw0 : w x₀ = V x₀ (Fin.last (N + 2)))
    {J : Type*} [Finite J] {s t : J → X → E} (hs : ∀ j, Continuous (s j))
    (ht : ∀ j, Continuous (t j))
    (hR : ∀ j, Disjoint (segment ℝ (s j x₀) (t j x₀)) (polyOf ℝ (V x₀)).carrier) :
    ∃ r : ℝ, 0 < r ∧ r < 1 ∧ ∀ᶠ x in 𝓝 x₀,
      MoveConds ℝ (coreSet ℝ (V x) ∪ ⋃ j, segment ℝ (s j x) (t j x))
        (V x (iA N)) (V x 0) (V x (Fin.last (N + 2))) (w x)
        (ratioPt r (V x (Fin.last (N + 2))) (V x 0))
        (ratioPt r (V x (Fin.last (N + 2))) (V x (iA N))) := by
  have hVi : ∀ i, Continuous fun x => V x i := fun i => (continuous_apply i).comp hV
  have hRv : ∀ j, V x₀ (Fin.last (N + 2)) ∉ segment ℝ (s j x₀) (t j x₀) := fun j h =>
    disjoint_left.mp (hR j) h ((polyOf ℝ (V x₀)).vertex_mem_carrier (Fin.last _))
  obtain ⟨r, hr0, hr1, hcore, hRr⟩ :=
    exists_ratio hP (fun j => s j x₀) (fun j => t j x₀) hRv
  refine ⟨r, hr0, hr1, ?_⟩
  -- names for the moving points
  set a : X → E := fun x => V x (iA N) with ha_def
  set b : X → E := fun x => V x 0 with hb_def
  set v : X → E := fun x => V x (Fin.last (N + 2)) with hv_def
  set p : X → E := fun x => ratioPt r (v x) (b x) with hp_def
  set q : X → E := fun x => ratioPt r (v x) (a x) with hq_def
  have ha : Continuous a := hVi _
  have hb : Continuous b := hVi _
  have hv : Continuous v := hVi _
  have hp : Continuous p := continuous_ratioPt r hv hb
  have hq : Continuous q := continuous_ratioPt r hv ha
  have hav : a x₀ ≠ v x₀ := corner_ne hP iA_ne_last
  have hbv : b x₀ ≠ v x₀ := corner_ne hP last_ne_zero'.symm
  have hns : ¬ SameRay ℝ (a x₀ - v x₀) (b x₀ - v x₀) :=
    corner_not_sameRay_of_inv (fun t ht => ⟨t⁻¹, mul_inv_cancel₀ ht.ne'⟩) hP
  have hns' : ¬ SameRay ℝ (b x₀ - v x₀) (a x₀ - v x₀) := fun h => hns h.symm
  have hau : a x₀ - v x₀ ≠ 0 := sub_ne_zero.mpr hav
  have hbu : b x₀ - v x₀ ≠ 0 := sub_ne_zero.mpr hbv
  have hadj : segment ℝ (a x₀) (v x₀) ∩ segment ℝ (v x₀) (b x₀) = {v x₀} := corner_adj hP
  have hw0' : w x₀ = v x₀ := hw0
  have hcarA : segment ℝ (a x₀) (v x₀) ⊆ (polyOf ℝ (V x₀)).carrier := by
    have := (polyOf ℝ (V x₀)).edge_subset_carrier (iA N)
    rwa [polyOf_edge_iA] at this
  have hcarV : segment ℝ (v x₀) (b x₀) ⊆ (polyOf ℝ (V x₀)).carrier := by
    have := (polyOf ℝ (V x₀)).edge_subset_carrier (Fin.last (N + 2))
    rwa [polyOf_edge_last] at this
  have hqa : q x₀ ∈ segment ℝ (v x₀) (a x₀) := ratioPt_mem_segment hr0.le hr1.le _ _
  have hpb : p x₀ ∈ segment ℝ (v x₀) (b x₀) := ratioPt_mem_segment hr0.le hr1.le _ _
  have hvq : segment ℝ (v x₀) (q x₀) ⊆ segment ℝ (v x₀) (a x₀) :=
    segment_ratioPt_subset hr0.le hr1.le _ _
  have hvp : segment ℝ (v x₀) (p x₀) ⊆ segment ℝ (v x₀) (b x₀) :=
    segment_ratioPt_subset hr0.le hr1.le _ _
  have hpb' : segment ℝ (p x₀) (b x₀) ⊆ segment ℝ (v x₀) (b x₀) :=
    segment_ratioPt_subset' hr0.le hr1.le _ _
  have hv_pb : v x₀ ∉ segment ℝ (p x₀) (b x₀) :=
    left_notMem_segment_ratioPt hr0 hr1.le hbv.symm
  have hv_qa : v x₀ ∉ segment ℝ (q x₀) (a x₀) :=
    left_notMem_segment_ratioPt hr0 hr1.le hav.symm
  -- the two `x₀`-intersections at `v` that every case reduces to
  have hva_vb : ∀ y, y ∈ segment ℝ (v x₀) (a x₀) → y ∈ segment ℝ (v x₀) (b x₀) → y = v x₀ :=
    fun y h1 h2 => by
      have : y ∈ segment ℝ (a x₀) (v x₀) ∩ segment ℝ (v x₀) (b x₀) :=
        ⟨by rwa [segment_symm], h2⟩
      rw [hadj] at this; exact this
  -- the corner triangle conditions (`hcut` with `z = v`, `hins` with `z = w`)
  have corner : ∀ z : X → E, Continuous z → z x₀ = v x₀ → ∀ᶠ x in 𝓝 x₀,
      convexHull ℝ {q x, p x, z x} ∩ ((coreSet ℝ (V x) ∪ ⋃ j, segment ℝ (s j x) (t j x)) ∪
        segment ℝ (a x) (q x) ∪ segment ℝ (p x) (b x)) ⊆ {q x, p x} := by
    intro z hz hz0
    have hT0 : convexHull ℝ {q x₀, p x₀, z x₀} = convexHull ℝ {q x₀, p x₀, v x₀} := by rw [hz0]
    have ecore : ∀ k : Fin (N + 1), ∀ᶠ x in 𝓝 x₀, segment ℝ (V x k.castSucc.castSucc)
        (V x k.succ.castSucc) ∩ convexHull ℝ {q x, p x, z x} = ∅ := fun k =>
      eventually_segment_inter_convexHull_eq_empty (hVi _) (hVi _) hq hp hz
        (by rw [hT0]; exact hcore k)
    have eR : ∀ j, ∀ᶠ x in 𝓝 x₀, segment ℝ (s j x) (t j x) ∩
        convexHull ℝ {q x, p x, z x} = ∅ := fun j =>
      eventually_segment_inter_convexHull_eq_empty (hs j) (ht j) hq hp hz
        (by rw [hT0]; exact hRr j)
    have eaq := eventually_segment_inter_convexHull_subset hq ha hp hz
      (by rw [hT0]; exact segment_inter_cornerTriangle hr0 hr1 hau hbu hns)
      (by rw [hz0]; exact ratioPt_notMem_segment hr0 hau hbu hns)
      (ratioPt_ne_right hr1 hav.symm).symm
    have epb := eventually_segment_inter_convexHull_subset hp hb hq hz
      (by rw [hz0]; exact segment_inter_cornerTriangle hr0 hr1 hbu hau hns')
      (by rw [hz0]; exact ratioPt_notMem_segment hr0 hbu hau hns')
      (ratioPt_ne_right hr1 hbv.symm).symm
    filter_upwards [Filter.eventually_all.mpr ecore, Filter.eventually_all.mpr eR, eaq, epb]
      with x h1 h2 h3 h4
    rintro y ⟨hyT, hy⟩
    rcases hy with ((hy | hy) | hy) | hy
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hy
      exact ((h1 k).subset ⟨hk, hyT⟩).elim
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact ((h2 j).subset ⟨hj, hyT⟩).elim
    · rw [segment_symm] at hy
      exact Or.inl (h3 ⟨hy, hyT⟩)
    · have : y ∈ convexHull ℝ {p x, q x, z x} := by rwa [insert_comm]
      exact Or.inr (h4 ⟨hy, this⟩)
  -- deleting `q`: the triangle `{a, w, q}` is the edge `[a, v]` at `x₀`
  have hdq : ∀ᶠ x in 𝓝 x₀, convexHull ℝ {a x, w x, q x} ∩
      ((coreSet ℝ (V x) ∪ ⋃ j, segment ℝ (s j x) (t j x)) ∪ segment ℝ (w x) (p x) ∪
        segment ℝ (p x) (b x)) ⊆ {a x, w x} := by
    have hT0 : convexHull ℝ {a x₀, w x₀, q x₀} = segment ℝ (a x₀) (v x₀) := by
      rw [hw0']; exact convexHull_triple_of_mem_segment (by rw [segment_symm]; exact hqa)
    have hno : a x₀ ∉ segment ℝ (w x₀) (q x₀) := by
      rw [hw0']; exact right_notMem_segment_ratioPt hr0.le hr1 hav.symm
    have ecore : ∀ k : Fin (N + 1), ∀ᶠ x in 𝓝 x₀, segment ℝ (V x k.castSucc.castSucc)
        (V x k.succ.castSucc) ∩ convexHull ℝ {a x, w x, q x} ⊆ {a x, w x} := by
      intro k
      by_cases hk : k = Fin.last N
      · subst hk
        have e : (Fin.last N).succ.castSucc = iA N := by simp [iA]
        have := eventually_segment_inter_convexHull_subset ha (hVi (Fin.last N).castSucc.castSucc)
          hw hq (x₀ := x₀) (by
            rw [hT0]
            intro y hy
            have := corner_adj_core hP
            rw [← this]
            exact ⟨by rw [segment_symm]; exact hy.1, hy.2⟩) hno
          (corner_ne hP (core_ne_iA _))
        filter_upwards [this] with x hx
        rw [e, segment_symm]
        exact hx.trans (by simp)
      · have := eventually_segment_inter_convexHull_eq_empty (hVi k.castSucc.castSucc)
          (hVi k.succ.castSucc) ha hw hq (x₀ := x₀) (by
            rw [hT0]; exact disjoint_iff_inter_eq_empty.mp (corner_disj_iA hP hk))
        filter_upwards [this] with x hx
        rw [hx]; exact empty_subset _
    have eR : ∀ j, ∀ᶠ x in 𝓝 x₀, segment ℝ (s j x) (t j x) ∩
        convexHull ℝ {a x, w x, q x} = ∅ := fun j =>
      eventually_segment_inter_convexHull_eq_empty (hs j) (ht j) ha hw hq (by
        rw [hT0]
        exact disjoint_iff_inter_eq_empty.mp ((hR j).mono_right hcarA))
    have ewp := eventually_segment_inter_convexHull_subset hw hp ha hq (x₀ := x₀)
      (by
        rw [hw0', convexHull_triple_of_mem_segment hqa]
        rintro y ⟨hy1, hy2⟩
        exact hva_vb y hy2 (hvp hy1))
      (by rw [hw0', segment_symm]; exact hv_qa)
      (by rw [hw0']; exact ratioPt_ne_left hr0 hbv.symm)
    have epb := eventually_segment_inter_convexHull_eq_empty hp hb ha hw hq (x₀ := x₀) (by
      rw [hT0]
      refine eq_empty_iff_forall_notMem.mpr fun y ⟨hy1, hy2⟩ => hv_pb ?_
      have := hva_vb y (by rw [segment_symm]; exact hy2) (hpb' hy1)
      exact this ▸ hy1)
    filter_upwards [Filter.eventually_all.mpr ecore, Filter.eventually_all.mpr eR, ewp, epb]
      with x h1 h2 h3 h4
    rintro y ⟨hyT, hy⟩
    rcases hy with ((hy | hy) | hy) | hy
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hy
      exact h1 k ⟨hk, hyT⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact ((h2 j).subset ⟨hj, hyT⟩).elim
    · have : y ∈ convexHull ℝ {w x, a x, q x} := by rwa [insert_comm]
      exact Or.inr (h3 ⟨hy, this⟩)
    · exact ((h4).subset ⟨hy, hyT⟩).elim
  -- deleting `p`: the triangle `{w, b, p}` is the edge `[v, b]` at `x₀`
  have hdp : ∀ᶠ x in 𝓝 x₀, convexHull ℝ {w x, b x, p x} ∩
      ((coreSet ℝ (V x) ∪ ⋃ j, segment ℝ (s j x) (t j x)) ∪ segment ℝ (a x) (w x)) ⊆
        {w x, b x} := by
    have hT0 : convexHull ℝ {w x₀, b x₀, p x₀} = segment ℝ (v x₀) (b x₀) := by
      rw [hw0']; exact convexHull_triple_of_mem_segment hpb
    have hT0' : convexHull ℝ {b x₀, w x₀, p x₀} = segment ℝ (v x₀) (b x₀) := by
      rw [insert_comm]; exact hT0
    have ecore : ∀ k : Fin (N + 1), ∀ᶠ x in 𝓝 x₀, segment ℝ (V x k.castSucc.castSucc)
        (V x k.succ.castSucc) ∩ convexHull ℝ {w x, b x, p x} ⊆ {w x, b x} := by
      intro k
      by_cases hk : k = 0
      · subst hk
        have e0 : (0 : Fin (N + 1)).castSucc.castSucc = (0 : Fin (N + 3)) := rfl
        have e1 : (0 : Fin (N + 1)).succ.castSucc = (1 : Fin (N + 3)) := by
          simp
        have := eventually_segment_inter_convexHull_subset hb (hVi 1) hw hp (x₀ := x₀)
          (by
            rw [hT0']
            intro y hy
            have := corner_adj_zero hP
            rw [← this]
            exact ⟨hy.2, hy.1⟩)
          (by rw [hw0']; exact right_notMem_segment_ratioPt hr0.le hr1 hbv.symm)
          (corner_ne hP (by simp))
        filter_upwards [this] with x hx
        rw [e0, e1]
        intro y hy
        have : y ∈ segment ℝ (b x) (V x 1) ∩ convexHull ℝ {b x, w x, p x} :=
          ⟨hy.1, by rw [insert_comm]; exact hy.2⟩
        exact Or.inr (hx this)
      · have := eventually_segment_inter_convexHull_eq_empty (hVi k.castSucc.castSucc)
          (hVi k.succ.castSucc) hw hb hp (x₀ := x₀) (by
            rw [hT0]; exact disjoint_iff_inter_eq_empty.mp (corner_disj_last hP hk))
        filter_upwards [this] with x hx
        rw [hx]; exact empty_subset _
    have eR : ∀ j, ∀ᶠ x in 𝓝 x₀, segment ℝ (s j x) (t j x) ∩
        convexHull ℝ {w x, b x, p x} = ∅ := fun j =>
      eventually_segment_inter_convexHull_eq_empty (hs j) (ht j) hw hb hp (by
        rw [hT0]
        exact disjoint_iff_inter_eq_empty.mp ((hR j).mono_right hcarV))
    have eaw := eventually_segment_inter_convexHull_subset hw ha hb hp (x₀ := x₀)
      (by
        rw [hT0, hw0']
        rintro y ⟨hy1, hy2⟩
        exact hva_vb y hy1 hy2)
      (by rw [hw0', segment_symm]; exact hv_pb)
      (by rw [hw0']; exact hav)
    filter_upwards [Filter.eventually_all.mpr ecore, Filter.eventually_all.mpr eR, eaw]
      with x h1 h2 h3
    rintro y ⟨hyT, hy⟩
    rcases hy with (hy | hy) | hy
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hy
      exact h1 k ⟨hk, hyT⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact ((h2 j).subset ⟨hj, hyT⟩).elim
    · rw [segment_symm] at hy
      exact Or.inl (h3 ⟨hy, hyT⟩)
  -- `[q, w] ∩ [w, p] ⊆ {w}`
  have hseg := eventually_segment_inter_segment_subset hw hq hp (x₀ := x₀)
    (by
      rw [hw0']
      rintro y ⟨hy1, hy2⟩
      exact hva_vb y (hvq hy1) (hvp hy2))
    (by rw [hw0']; exact ratioPt_ne_left hr0 hbv.symm)
    (by rw [hw0']; exact ratioPt_ne_left hr0 hav.symm)
  have hwq : ∀ᶠ x in 𝓝 x₀, w x ≠ q x := by
    have h0 : w x₀ - q x₀ ≠ 0 := sub_ne_zero.mpr (by
      rw [hw0']; exact (ratioPt_ne_left hr0 hav.symm).symm)
    filter_upwards [(hw.sub hq).continuousAt.eventually_ne h0] with x hx
    exact sub_ne_zero.mp hx
  have hwp : ∀ᶠ x in 𝓝 x₀, w x ≠ p x := by
    have h0 : w x₀ - p x₀ ≠ 0 := sub_ne_zero.mpr (by
      rw [hw0']; exact (ratioPt_ne_left hr0 hbv.symm).symm)
    filter_upwards [(hw.sub hp).continuousAt.eventually_ne h0] with x hx
    exact sub_ne_zero.mp hx
  filter_upwards [corner v hv rfl, corner w hw hw0', hdq, hdp, hseg, hwq, hwp]
    with x hcut hins hdq hdp hseg hwq hwp
  exact
    { hp := ratioPt_mem_openSegment hr0 hr1 _ _
      hq := by rw [openSegment_symm]; exact ratioPt_mem_openSegment hr0 hr1 _ _
      hcut := hcut
      hwq := hwq
      hwp := hwp
      hwseg := fun y hy => hseg ⟨by rw [segment_symm]; exact hy.1, hy.2⟩
      hins := hins
      hdq := hdq
      hdp := hdp }

end Near

end QOU.MathlibExt.PL


