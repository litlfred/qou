/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Normed.Module.Convex

/-!
# In a connected manifold every compact set lies in a compact connected set

**Why.** A compact set is covered by finitely many closed balls in charts, and finite unions of such balls join them to one point.

Archimedean step: T3 exists_isPreconnected_superset
-/

set_option autoImplicit false

namespace MathlibExt.CompactConnected

open Set

theorem exists_isPreconnected_superset {X : Type*} [TopologicalSpace X] [ConnectedSpace X] {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
    (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E)) {A : Set X} (hA : IsCompact A) :
    ∃ A', A ⊆ A' ∧ IsCompact A' ∧ IsPreconnected A' := by
  -- a compact connected neighbourhood of each point
  have hn : ∀ x : X, ∃ C, C ∈ nhds x ∧ IsCompact C ∧ IsPreconnected C := fun x => by
    obtain ⟨U, hU, hx, ⟨h⟩⟩ := hloc x
    let f : E → X := fun v => (h.symm v : X)
    have hf : Topology.IsOpenEmbedding f := hU.isOpenEmbedding_subtypeVal.comp h.symm.isOpenEmbedding
    have hfx : f (h ⟨x, hx⟩) = x := by simp [f]
    refine ⟨f '' Metric.closedBall (h ⟨x, hx⟩) 1, ?_, (isCompact_closedBall _ _).image hf.continuous,
      (convex_closedBall _ _).isPreconnected.image _ hf.continuous.continuousOn⟩
    have := hf.isOpenMap.image_mem_nhds (Metric.closedBall_mem_nhds (h ⟨x, hx⟩) one_pos)
    rwa [hfx] at this
  choose C hCn hCc hCp using hn
  have hxC : ∀ x, x ∈ C x := fun x => mem_of_mem_nhds (hCn x)
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  -- each point is joined to `x₀` by a compact connected set
  let P : Set X := {x | ∃ D, IsCompact D ∧ IsPreconnected D ∧ x₀ ∈ D ∧ x ∈ D}
  have hadd : ∀ x y, y ∈ C x → (x ∈ P ↔ y ∈ P) := fun x y hy => by
    constructor <;> rintro ⟨D, h1, h2, h3, h4⟩
    · exact ⟨D ∪ C x, h1.union (hCc x), h2.union x h4 (hxC x) (hCp x), .inl h3, .inr hy⟩
    · exact ⟨D ∪ C x, h1.union (hCc x), h2.union y h4 hy (hCp x), .inl h3, .inr (hxC x)⟩
  have hP : IsClopen P := by
    refine ⟨isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun x hx => ?_), isOpen_iff_mem_nhds.2 fun x hx => ?_⟩
    · exact Filter.mem_of_superset (hCn x) fun y hy h => hx ((hadd x y hy).2 h)
    · exact Filter.mem_of_superset (hCn x) fun y hy => (hadd x y hy).1 hx
  have hPu := hP.eq_univ ⟨x₀, C x₀, hCc x₀, hCp x₀, hxC x₀, hxC x₀⟩
  choose D hD1 hD2 hD3 hD4 using fun x => hPu.ge (mem_univ x)
  obtain ⟨t, -, ht⟩ := hA.elim_nhds_subcover C fun x _ => hCn x
  refine ⟨⋃ x ∈ t, (D x ∪ C x), fun y hy => ?_, t.isCompact_biUnion fun x _ => (hD1 x).union (hCc x), ?_⟩
  · obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (ht hy)
    exact mem_iUnion₂.2 ⟨x, hx, .inr hyx⟩
  · rw [← Finset.set_biUnion_coe, biUnion_eq_iUnion]
    exact isPreconnected_iUnion ⟨x₀, mem_iInter.2 fun x => .inl (hD3 x)⟩ fun x =>
      (hD2 x.1).union x.1 (hD4 x.1) (hxC x.1) (hCp x.1)

end MathlibExt.CompactConnected
