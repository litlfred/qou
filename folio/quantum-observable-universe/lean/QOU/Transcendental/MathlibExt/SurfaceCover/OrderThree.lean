import Mathlib.Analysis.Complex.Basic
import Mathlib.Geometry.Manifold.ChartedSpace
import MathlibExt.ClosedSwelling
import QOU.Transcendental.MathlibExt.SurfaceCover.PlaneCover

/-!
# Every open cover of a compact surface has a refinement of order three

Let `M` be a compact Hausdorff space with charts in the plane. Every finite open cover of `M` can be
shrunk, member by member, so that no four distinct members meet. So the covering dimension of `M` is
at most two. No triangulation is used.

**Why.** Over one closed disc in a chart this holds by the brick tiling
(`exists_closed_cover_plane`) and swelling (`exists_shrinking_on_closed`). Shrinking further keeps
what was gained, so finitely many discs that cover `M` are treated one after the other.

Archimedean step: T3 exists_shrinking_order_three

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Set

namespace MathlibExt.SurfaceCover

/-- **Covering dimension at most two.** A finite open cover of a compact surface can be shrunk so
that no four distinct members meet. -/
theorem exists_shrinking_order_three {M J : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]
    [T2Space M] [CompactSpace M] [Finite J] {U : J → Set M} (hU : ∀ i, IsOpen (U i))
    (hcov : ⋃ i, U i = univ) :
    ∃ V : J → Set M, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ ⋃ i, V i = univ ∧
      ∀ (q : Fin 4 ↪ J) x, ∃ k, x ∉ V (q k) := by
  -- closed discs in charts
  have hdisc : ∀ x : M, ∃ C : Set ℂ, IsCompact C ∧ C ⊆ (chartAt ℂ x).target ∧
      (chartAt ℂ x).symm '' C ∈ nhds x := by
    intro x
    obtain ⟨C, hC, hCx, hCt⟩ := exists_compact_subset (chartAt ℂ x).open_target
      (mem_chart_target ℂ x)
    refine ⟨C, hC, hCt, ?_⟩
    have := (chartAt ℂ x).symm.image_mem_nhds (mem_chart_target ℂ x)
      (Filter.mem_of_superset (isOpen_interior.mem_nhds hCx) interior_subset)
    rwa [(chartAt ℂ x).left_inv (mem_chart_source ℂ x)] at this
  choose C hC hCt hCn using hdisc
  -- one disc at a time
  have hstep : ∀ S : Finset M, ∃ V : J → Set M, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      ⋃ i, V i = univ ∧ ∀ (q : Fin 4 ↪ J), ∀ y ∈ S, ∀ x ∈ (chartAt ℂ y).symm '' C y,
        ∃ k, x ∉ V (q k) := by
    intro S
    induction S using Finset.cons_induction with
    | empty => exact ⟨U, hU, fun _ => le_rfl, hcov, by simp⟩
    | cons y S _ ih =>
      obtain ⟨V, hV, hVU, hVc, hVS⟩ := ih
      let e := (chartAt ℂ y).symm
      have hesrc : C y ⊆ e.source := hCt y
      let h := Complex.equivRealProdCLM.toHomeomorph
      obtain ⟨F, hF, hFV, hFC, hF4⟩ := exists_closed_cover_plane ((hC y).image h.continuous)
        (U := fun i => h '' (e.source ∩ e ⁻¹' V i))
        (fun i => h.isOpenMap _ (e.isOpen_inter_preimage (hV i))) (by
          rintro _ ⟨z, hz, rfl⟩
          obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hVc (e z)
          exact mem_iUnion.2 ⟨i, z, ⟨hesrc hz, hi⟩, rfl⟩)
      have hFs : ∀ i, h ⁻¹' F i ⊆ e.source ∩ e ⁻¹' V i := fun i z hz => by
        obtain ⟨w, hw, hwz⟩ := hFV i hz
        rwa [← h.injective hwz]
      obtain ⟨W, hW, hWV, hWc, hW4⟩ := exists_shrinking_on_closed (N := Fin 4)
        (F := fun i => e '' (h ⁻¹' F i)) (fun i => IsCompact.isClosed
          (((h.isCompact_preimage).2 (hF i)).image_of_continuousOn
            (e.continuousOn.mono fun z hz => (hFs i hz).1))) hV
        (fun i => image_subset_iff.2 fun z hz => (hFs i hz).2) hVc (fun q x => by
          by_contra hcon
          push_neg at hcon
          choose z hz hzx using hcon
          have hz0 : ∀ k, z k = z 0 := fun k =>
            e.injOn (hFs _ (hz k)).1 (hFs _ (hz 0)).1 ((hzx k).trans (hzx 0).symm)
          obtain ⟨k, hk⟩ := hF4 q (h (z 0))
          exact hk (by have := hz k; rwa [hz0 k] at this))
      refine ⟨W, hW, fun i => (hWV i).trans (hVU i), hWc, fun q y' hy' x hx => ?_⟩
      rcases Finset.mem_cons.1 hy' with rfl | hy'
      · refine hW4 q x ?_
        obtain ⟨z, hz, rfl⟩ := hx
        have : h z ∈ ⋃ i, F i := by rw [hFC]; exact mem_image_of_mem _ hz
        obtain ⟨i, hi⟩ := mem_iUnion.1 this
        exact mem_iUnion.2 ⟨i, z, hi, rfl⟩
      · obtain ⟨k, hk⟩ := hVS q y' hy' x hx
        exact ⟨k, fun h => hk (hWV _ h)⟩
  obtain ⟨S, -, hS⟩ := isCompact_univ.elim_nhds_subcover (fun y => (chartAt ℂ y).symm '' C y)
    fun y _ => hCn y
  obtain ⟨V, hV, hVU, hVc, hV4⟩ := hstep S
  refine ⟨V, hV, hVU, hVc, fun q x => ?_⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 (hS (mem_univ x))
  exact hV4 q y hy x hx

end MathlibExt.SurfaceCover
