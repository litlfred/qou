import QOU.Transcendental.MathlibExt.FreeQuotientSection.ExistsSection

/-!
# Sections extend over points with finite fibre

Archimedean step: T3 `exists_tendsto_section`
-/

set_option autoImplicit false

namespace MathlibExt.FreeQuotientSection

open Set Filter Topology

/-- **A section extends over a point with finite fibre.** Let `T : X → B` be continuous on a compact
Hausdorff space and let `s` be a section over a set `D`. If the fibre over `k` is finite and `k` has
arbitrarily small neighbourhoods whose trace on `D` is preconnected, then `s` converges at `k`. -/
theorem exists_tendsto_section {X B : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologicalSpace B] [T2Space B] (T : X → B) (hT : Continuous T) (D : Set B) (s : B → X)
    (hs : ContinuousOn s D) (hsT : ∀ b ∈ D, T (s b) = b) (k : B) (hfin : (T ⁻¹' {k}).Finite)
    (hne : (T ⁻¹' {k}).Nonempty)
    (hloc : ∀ W ∈ 𝓝 k, ∃ V ∈ 𝓝 k, V ⊆ W ∧ IsPreconnected (V ∩ D)) :
    ∃ x, T x = k ∧ Tendsto s (𝓝[D] k) (𝓝 x) := by
  obtain ⟨U, hU, hdis⟩ := hfin.t2_separation
  have hopen : IsOpen (⋃ x ∈ T ⁻¹' {k}, U x) := isOpen_biUnion fun x _ => (hU x).2
  -- a neighbourhood of `k` whose preimage lies in the union of the `U x`
  have hcl : IsClosedMap T := hT.isClosedMap
  have hW : (T '' (⋃ x ∈ T ⁻¹' {k}, U x)ᶜ)ᶜ ∈ 𝓝 k := by
    refine (hcl _ hopen.isClosed_compl).isOpen_compl.mem_nhds ?_
    rintro ⟨x, hx, hxk⟩
    exact hx (mem_biUnion (show x ∈ T ⁻¹' {k} from hxk) (hU x).1)
  obtain ⟨V, hV, hVW, hpre⟩ := hloc _ hW
  have hVU : ∀ b ∈ V ∩ D, s b ∈ ⋃ x ∈ T ⁻¹' {k}, U x := by
    intro b hb
    by_contra h
    exact hVW hb.1 ⟨s b, h, hsT b hb.2⟩
  have himg : IsPreconnected (s '' (V ∩ D)) := hpre.image s (hs.mono inter_subset_right)
  -- the image lies in one of the disjoint open sets
  obtain ⟨x, hx, hxU⟩ : ∃ x ∈ T ⁻¹' {k}, s '' (V ∩ D) ⊆ U x := by
    rcases (V ∩ D).eq_empty_or_nonempty with h0 | ⟨b, hb⟩
    · obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, by simp [h0]⟩
    obtain ⟨x, hx, hbx⟩ := mem_iUnion₂.1 (hVU b hb)
    refine ⟨x, hx, ?_⟩
    refine himg.subset_left_of_subset_union (hU x).2
      (v := ⋃ y ∈ T ⁻¹' {k} \ {x}, U y) (isOpen_biUnion fun y _ => (hU y).2) ?_ ?_
      ⟨s b, mem_image_of_mem s hb, hbx⟩
    · refine disjoint_iUnion₂_right.2 fun y hy => hdis hx hy.1 (Ne.symm hy.2)
    · rintro _ ⟨c, hc, rfl⟩
      obtain ⟨y, hy, hcy⟩ := mem_iUnion₂.1 (hVU c hc)
      by_cases hyx : y = x
      · exact .inl (hyx ▸ hcy)
      · exact .inr (mem_iUnion₂.2 ⟨y, ⟨hy, hyx⟩, hcy⟩)
  refine ⟨x, hx, tendsto_nhds_of_unique_mapClusterPt fun y hy => ?_⟩
  have hTk : T y = k := by
    have h1 : MapClusterPt (T y) (𝓝[D] k) (T ∘ s) := hy.tendsto_comp hT.continuousAt
    have h2 : Tendsto (T ∘ s) (𝓝[D] k) (𝓝 k) :=
      (tendsto_id'.2 nhdsWithin_le_nhds).congr' (eventually_nhdsWithin_of_forall fun b hb => (hsT b hb).symm)
    by_contra hne'
    exact (h1.clusterPt.mono h2 |>.neBot.ne) (disjoint_iff.1 (disjoint_nhds_nhds.2 hne'))
  by_contra hyx
  have hev : ∀ᶠ b in 𝓝[D] k, s b ∈ U x := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds hV, self_mem_nhdsWithin] with b h1 h2
    exact hxU ⟨b, ⟨h1, h2⟩, rfl⟩
  obtain ⟨b, hb, hb'⟩ := ((mapClusterPt_iff_frequently.1 hy (U y) ((hU y).2.mem_nhds (hU y).1)).and_eventually
    hev).exists
  exact disjoint_left.1 (hdis (show y ∈ T ⁻¹' {k} from hTk) hx hyx) hb hb'

end MathlibExt.FreeQuotientSection
