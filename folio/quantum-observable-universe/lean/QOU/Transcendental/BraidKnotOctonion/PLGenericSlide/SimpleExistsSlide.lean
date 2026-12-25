import QOU.Transcendental.BraidKnotOctonion.PLGenericSlide.MemSegmentOfMemConvexHull
import BraidKnotOctonion.PLVertexSlide
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Module.Basic
import QOU.Core.PL.LinkPositions

/-!
# `PLGenericSlide`, step 6 of 6: `Simple.exists_slide`

Split from `QOU.Transcendental.BraidKnotOctonion.PLGenericSlide` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Simple.exists_slide
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
namespace Shape
variable {σ : Shape}
section Slide
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {σ : Shape} {W : σ.Slot → E}

/-- **The small generic slide.** For simple positions `W` and a slot `s` there is `ε > 0` such
that moving the vertex `b = W s` to any `c` with `dist c b < ε` and `c - b` outside the three
spans `⟨a - b, d - b⟩`, `⟨d - b, e - b⟩`, `⟨a - b, a' - b⟩` keeps the positions simple and is a
Δ-equivalence. Here `a, d` are the neighbours of `b` and `a', e` the second neighbours. -/
theorem Simple.exists_slide (hW : Simple ℝ W) (s : σ.Slot) :
    ∃ ε > 0, ∀ c : E, dist c (W s) < ε →
      c - W s ∉ Submodule.span ℝ {W (pv s) - W s, W (nx s) - W s} →
      c - W s ∉ Submodule.span ℝ {W (nx s) - W s, W (nx (nx s)) - W s} →
      c - W s ∉ Submodule.span ℝ {W (pv s) - W s, W (pv (pv s)) - W s} →
      ∃ h' : Simple ℝ (Function.update W s c), DeltaEquiv (link ℝ W hW) (link ℝ _ h') := by
  -- clearance of `[b, d]` from the edges not adjacent to it
  obtain ⟨δ₁, hδ₁, hth₁⟩ : ∃ δ, 0 < δ ∧ Metric.thickening δ (edgeW ℝ W s) ⊆
      (⋃ f : {f : σ.Slot // f ≠ s ∧ f ≠ pv s ∧ f ≠ nx s}, edgeW ℝ W f.1)ᶜ := by
    refine (isCompact_segment'' _ _).exists_thickening_subset_open
      (isClosed_iUnion_of_finite fun f => (isCompact_segment'' _ _).isClosed).isOpen_compl ?_
    intro x hx hx'
    obtain ⟨⟨f, hf1, hf2, hf3⟩, hxf⟩ := mem_iUnion.mp hx'
    exact Set.disjoint_left.mp
      (hW.disj (Ne.symm hf1) hf3 (fun e => hf2 (nx_eq_iff.mp e.symm))) hx hxf
  -- clearance of `[a, b]` from the edges not adjacent to it
  obtain ⟨δ₂, hδ₂, hth₂⟩ : ∃ δ, 0 < δ ∧ Metric.thickening δ (edgeW ℝ W (pv s)) ⊆
      (⋃ f : {f : σ.Slot // f ≠ pv s ∧ f ≠ s ∧ f ≠ pv (pv s)}, edgeW ℝ W f.1)ᶜ := by
    refine (isCompact_segment'' _ _).exists_thickening_subset_open
      (isClosed_iUnion_of_finite fun f => (isCompact_segment'' _ _).isClosed).isOpen_compl ?_
    intro x hx hx'
    obtain ⟨⟨f, hf1, hf2, hf3⟩, hxf⟩ := mem_iUnion.mp hx'
    exact Set.disjoint_left.mp
      (hW.disj (Ne.symm hf1) (fun e => hf2 (e.trans (nx_pv s)))
        (fun e => hf3 (nx_eq_iff.mp e.symm))) hx hxf
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun c hc hS1 hS2 hS3 => ?_⟩
  have hc₁ : dist c (W s) < δ₁ := hc.trans_le (min_le_left _ _)
  have hc₂ : dist c (W s) < δ₂ := hc.trans_le (min_le_right _ _)
  have hcT1 : c ∈ convexHull ℝ {W s, W (nx s), c} := subset_convexHull ℝ _ (by simp)
  have hcd_T1 : segment ℝ c (W (nx s)) ⊆ convexHull ℝ {W s, W (nx s), c} :=
    segment_subset_convexHull (by simp) (by simp)
  have hac_T2 : segment ℝ (W (pv s)) c ⊆ convexHull ℝ {W (pv s), c, W s} :=
    segment_subset_convexHull (by simp) (by simp)
  have hzero : W s - W s ∈ Submodule.span ℝ {W (pv s) - W s, W (nx s) - W s} := by
    rw [sub_self]; exact Submodule.zero_mem _
  -- (F1) the triangle `{b, d, c}` meets every other edge only inside `[b, d]`
  have F1 : ∀ f, f ≠ s → ∀ x ∈ convexHull ℝ {W s, W (nx s), c}, x ∈ edgeW ℝ W f →
      x ∈ edgeW ℝ W s := by
    intro f hf x hxT hxf
    by_cases hfp : f = pv s
    · rw [hfp, edgeW_pv] at hxf
      exact mem_segment_of_mem_convexHull hxT
        (sub_mem_of_mem_segment hxf (mem_span_left _ _) hzero) (mem_span_right _ _) hS1
    · by_cases hfn : f = nx s
      · rw [hfn] at hxf
        exact mem_segment_of_mem_convexHull hxT
          (sub_mem_of_mem_segment hxf (mem_span_left _ _) (mem_span_right _ _))
          (mem_span_left _ _) hS2
      · exfalso
        have hxT' : x ∈ convexHull ℝ {W (nx s), W s, c} := by rwa [Set.insert_comm] at hxT
        obtain ⟨y, hy, hxy⟩ := exists_near_of_mem_convexHull hxT'
        have hy' : y ∈ edgeW ℝ W s := by rw [edgeW, segment_symm]; exact hy
        have : x ∈ Metric.thickening δ₁ (edgeW ℝ W s) :=
          Metric.mem_thickening_iff.mpr ⟨y, hy', hxy.trans_lt hc₁⟩
        exact hth₁ this (mem_iUnion.mpr ⟨⟨f, hf, hfp, hfn⟩, hxf⟩)
  -- (F2) the triangle `{a, c, b}` meets an edge other than `[a, b]`, `[b, d]` only in `a`,
  -- and only when the edge is `[a', a]`
  have F2 : ∀ f, f ≠ pv s → f ≠ s → ∀ x ∈ convexHull ℝ {W (pv s), c, W s}, x ∈ edgeW ℝ W f →
      f = pv (pv s) ∧ x = W (pv s) := by
    intro f hf1 hf2 x hxT hxf
    by_cases hfp : f = pv (pv s)
    · refine ⟨hfp, ?_⟩
      rw [hfp] at hxf
      have hxT' : x ∈ convexHull ℝ {W s, W (pv s), c} := by
        have : ({W (pv s), c, W s} : Set E) = {W s, W (pv s), c} := by
          ext y; simp only [mem_insert_iff, mem_singleton_iff]; tauto
        rwa [this] at hxT
      have hxf' := hxf
      rw [edgeW_pv] at hxf'
      have hx1 : x ∈ segment ℝ (W s) (W (pv s)) :=
        mem_segment_of_mem_convexHull hxT'
          (sub_mem_of_mem_segment hxf' (mem_span_right _ _) (mem_span_left _ _))
          (mem_span_left _ _) hS3
      have hadj := hW.adj (pv (pv s))
      rw [nx_pv] at hadj
      have : x ∈ ({W (pv s)} : Set E) :=
        hadj ▸ ⟨hxf, by rw [edgeW_pv, segment_symm]; exact hx1⟩
      exact this
    · exfalso
      have hxT' : x ∈ convexHull ℝ {W (pv s), W s, c} := by
        rwa [Set.pair_comm] at hxT
      obtain ⟨y, hy, hxy⟩ := exists_near_of_mem_convexHull hxT'
      have hy' : y ∈ edgeW ℝ W (pv s) := by rw [edgeW_pv]; exact hy
      have : x ∈ Metric.thickening δ₂ (edgeW ℝ W (pv s)) :=
        Metric.mem_thickening_iff.mpr ⟨y, hy', hxy.trans_lt hc₂⟩
      exact hth₂ this (mem_iUnion.mpr ⟨⟨f, hf1, hf2, hfp⟩, hxf⟩)
  -- (F3) the triangle `{a, c, b}` meets the new edge `[c, d]` only in `c`
  have F3 : ∀ x ∈ convexHull ℝ {W (pv s), c, W s}, x ∈ segment ℝ c (W (nx s)) → x = c := by
    intro x hxT hxs
    obtain ⟨α, β, γ, hα, hβ, hγ, hs, hx⟩ := mem_convexHull_triple hxT
    obtain ⟨μ, ν, hμ, hν, hμν, hx'⟩ := hxs
    have key : μ • c + ν • W (nx s) = α • W (pv s) + β • c + γ • W s := hx'.trans hx
    have e : (μ - β) • (c - W s) = α • (W (pv s) - W s) - ν • (W (nx s) - W s) := by
      have h0 : (μ - β) • (c - W s) - (α • (W (pv s) - W s) - ν • (W (nx s) - W s)) =
          (μ • c + ν • W (nx s)) - (α • W (pv s) + β • c + γ • W s) +
            ((α + β + γ) - (μ + ν)) • W s := by
        simp only [smul_sub, sub_smul, add_smul]; abel
      rw [key, hs, hμν, sub_self, sub_self, zero_smul, add_zero] at h0
      exact sub_eq_zero.mp h0
    have hμβ : μ - β = 0 := eq_zero_of_smul_mem hS1 (by
      rw [e]; exact Submodule.sub_mem _ (Submodule.smul_mem _ _ (mem_span_left _ _))
        (Submodule.smul_mem _ _ (mem_span_right _ _)))
    rw [hμβ, zero_smul] at e
    rcases hν.eq_or_lt with hν0 | hν0
    · subst hν0
      rw [← hx']
      have : μ = 1 := by linarith
      rw [this, one_smul, zero_smul, add_zero]
    · exfalso
      apply hW.no_spike s (div_nonneg hα hν0.le)
      have e' : ν • (W (nx s) - W s) = α • (W (pv s) - W s) := (sub_eq_zero.mp e.symm).symm
      calc W (nx s) - W s = ν⁻¹ • (ν • (W (nx s) - W s)) := by
            rw [smul_smul, inv_mul_cancel₀ hν0.ne', one_smul]
        _ = (α / ν) • (W (pv s) - W s) := by rw [e', smul_smul, div_eq_inv_mul]
  -- the two side conditions of the move
  have hca : c ≠ W s := fun h => hS1 (by rw [h]; exact hzero)
  have hcd : c ≠ W (nx s) := fun h => hS1 (by rw [h]; exact mem_span_right _ _)
  have hseg : segment ℝ (W s) c ∩ segment ℝ c (W (nx s)) ⊆ {c} := by
    rintro x ⟨⟨μ, ν, hμ, hν, hμν, rfl⟩, ⟨μ', ν', hμ', hν', hμν', hx⟩⟩
    have e : (ν - μ') • (c - W s) = ν' • (W (nx s) - W s) := by
      have h0 : (ν - μ') • (c - W s) - ν' • (W (nx s) - W s) =
          (μ • W s + ν • c) - (μ' • c + ν' • W (nx s)) + ((μ' + ν') - (μ + ν)) • W s := by
        simp only [smul_sub, sub_smul, add_smul]; abel
      rw [hx, hμν, hμν', sub_self, sub_self, zero_smul, add_zero] at h0
      exact sub_eq_zero.mp h0
    have h0 : ν - μ' = 0 := eq_zero_of_smul_mem hS1 (by
      rw [e]; exact Submodule.smul_mem _ _ (mem_span_right _ _))
    rw [h0, zero_smul] at e
    have hdb : W (nx s) - W s ≠ 0 := sub_ne_zero.mpr fun h => nx_ne s (hW.1 h)
    have hν' : ν' = 0 := by
      rcases eq_zero_or_eq_zero_of_smul_eq_zero e.symm with h | h
      · exact h
      · exact absurd h hdb
    have hμ'1 : μ' = 1 := by linarith
    rw [mem_singleton_iff, ← hx, hν', hμ'1, one_smul, zero_smul, add_zero]
  -- the triangle conditions
  have htri₁ : convexHull ℝ {W s, W (nx s), c} ∩ (⋃ e, edgeW ℝ W e) =
      segment ℝ (W s) (W (nx s)) := by
    apply Subset.antisymm
    · rintro x ⟨hxT, hx⟩
      obtain ⟨f, hf⟩ := mem_iUnion.mp hx
      by_cases hfs : f = s
      · rw [hfs] at hf; exact hf
      · exact F1 f hfs x hxT hf
    · intro x hx
      exact ⟨segment_subset_convexHull_triple _ _ _ hx, mem_iUnion.mpr ⟨s, hx⟩⟩
  have htri₂ : convexHull ℝ {W (pv s), c, W s} ∩ (⋃ e, edgeW ℝ (Function.update W s c) e) =
      segment ℝ (W (pv s)) c := by
    apply Subset.antisymm
    · rintro x ⟨hxT, hx⟩
      obtain ⟨f, hf⟩ := mem_iUnion.mp hx
      by_cases hfp : f = pv s
      · rw [hfp, edgeW_update_pv] at hf; exact hf
      · by_cases hfs : f = s
        · rw [hfs, edgeW_update_self] at hf
          rw [F3 x hxT hf]; exact right_mem_segment ℝ _ _
        · rw [edgeW_update_of_ne s c hfs (fun e => hfp (nx_eq_iff.mp e))] at hf
          obtain ⟨-, rfl⟩ := F2 f hfp hfs x hxT hf
          exact left_mem_segment ℝ _ _
    · intro x hx
      refine ⟨hac_T2 hx, mem_iUnion.mpr ⟨pv s, ?_⟩⟩
      rw [edgeW_update_pv]; exact hx
  -- the moved positions are simple
  have hW' : Simple ℝ (Function.update W s c) := by
    refine simple_of ?_ ?_ ?_
    · intro x y hxy
      by_cases hx : x = s <;> by_cases hy : y = s
      · rw [hx, hy]
      · exfalso
        rw [hx, Function.update_self, Function.update_of_ne hy] at hxy
        have h3 := F1 y hy c hcT1 (hxy ▸ left_mem_edgeW y)
        exact hS1 (sub_mem_of_mem_segment h3 hzero (mem_span_right _ _))
      · exfalso
        rw [hy, Function.update_self, Function.update_of_ne hx] at hxy
        have h3 := F1 x hx c hcT1 (hxy.symm ▸ left_mem_edgeW x)
        exact hS1 (sub_mem_of_mem_segment h3 hzero (mem_span_right _ _))
      · rw [Function.update_of_ne hx, Function.update_of_ne hy] at hxy
        exact hW.1 hxy
    · intro e x ⟨hx1, hx2⟩
      by_cases he : e = s
      · rw [he] at hx1 hx2 ⊢
        rw [edgeW_update_self] at hx1
        rw [edgeW_update_of_ne s c (nx_ne s) (nx_nx_ne s)] at hx2
        have h3 := F1 (nx s) (nx_ne s) x (hcd_T1 hx1) hx2
        have : x ∈ ({W (nx s)} : Set E) := hW.adj s ▸ ⟨h3, hx2⟩
        rw [Function.update_of_ne (nx_ne s)]; exact this
      · by_cases hep : e = pv s
        · rw [hep, nx_pv] at hx2 ⊢
          rw [hep, edgeW_update_pv] at hx1
          rw [edgeW_update_self] at hx2
          rw [Function.update_self]; exact F3 x (hac_T2 hx1) hx2
        · by_cases hepp : e = pv (pv s)
          · rw [hepp, nx_pv] at hx2 ⊢
            rw [hepp, edgeW_update_of_ne s c (pv_pv_ne s) (by rw [nx_pv]; exact pv_ne s)] at hx1
            rw [edgeW_update_pv] at hx2
            obtain ⟨-, rfl⟩ := F2 (pv (pv s)) (pv_ne _) (pv_pv_ne s) x (hac_T2 hx2) hx1
            rw [Function.update_of_ne (pv_ne s)]; rfl
          · have hne1 : nx e ≠ s := fun h => hep (nx_eq_iff.mp h)
            have hne2 : nx (nx e) ≠ s := fun h => hepp (by
              rw [nx_eq_iff, nx_eq_iff] at h; exact h)
            rw [edgeW_update_of_ne s c he hne1] at hx1
            rw [edgeW_update_of_ne s c hne1 hne2] at hx2
            rw [Function.update_of_ne hne1]
            exact (hW.adj e).subset ⟨hx1, hx2⟩
    · have D1 : ∀ f, f ≠ s → f ≠ pv s → f ≠ nx s →
          Disjoint (edgeW ℝ (Function.update W s c) s) (edgeW ℝ (Function.update W s c) f) := by
        intro f h1 h2 h3
        rw [edgeW_update_self, edgeW_update_of_ne s c h1 (fun e => h2 (nx_eq_iff.mp e)),
          Set.disjoint_left]
        intro x hx hxf
        have := F1 f h1 x (hcd_T1 hx) hxf
        exact Set.disjoint_left.mp
          (hW.disj (Ne.symm h1) h3 (fun e => h2 (nx_eq_iff.mp e.symm))) this hxf
      have D2 : ∀ f, f ≠ pv s → f ≠ s → f ≠ pv (pv s) →
          Disjoint (edgeW ℝ (Function.update W s c) (pv s)) (edgeW ℝ (Function.update W s c) f) := by
        intro f h1 h2 h3
        rw [edgeW_update_pv, edgeW_update_of_ne s c h2 (fun e => h1 (nx_eq_iff.mp e)),
          Set.disjoint_left]
        intro x hx hxf
        exact h3 (F2 f h1 h2 x (hac_T2 hx) hxf).1
      intro e f hef h1 h2
      by_cases he : e = s
      · rw [he] at h1 h2 hef ⊢
        exact D1 f (Ne.symm hef) (fun h => h2 (by rw [h, nx_pv])) h1
      by_cases hep : e = pv s
      · rw [hep] at h1 h2 hef ⊢
        rw [nx_pv] at h1
        exact D2 f (Ne.symm hef) h1 (fun h => h2 (by rw [h, nx_pv]))
      by_cases hf : f = s
      · rw [hf] at h1 h2 hef ⊢
        exact (D1 e he hep h2).symm
      by_cases hfp : f = pv s
      · rw [hfp] at h1 h2 hef ⊢
        rw [nx_pv] at h2
        exact (D2 e hep he (fun h => h1 (by rw [h, nx_pv]))).symm
      rw [edgeW_update_of_ne s c he (fun h => hep (nx_eq_iff.mp h)),
        edgeW_update_of_ne s c hf (fun h => hfp (nx_eq_iff.mp h))]
      exact hW.disj hef h1 h2
  exact ⟨hW', deltaEquiv_update W hW s c hW' hca hcd hseg htri₁ htri₂⟩

end Slide

end Shape

end QOU.MathlibExt.PL
