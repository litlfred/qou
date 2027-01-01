import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A convex set meeting an open set is locally path connected

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).
Mathlib has the convex case (`Convex.locPathConnectedSpace`); the same argument, with the small
convex neighbourhood chosen inside the open set too, gives `S ∩ U`. Used for a closed face with
its corners removed.

Archimedean step: T3 MathlibExt.Rado.locPathConnectedSpace_convex_inter_isOpen

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

/-- **A convex set intersected with an open set is locally path connected.** -/
theorem locPathConnectedSpace_convex_inter_isOpen {E : Type*} [AddCommGroup E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [Module ℝ E] [ContinuousSMul ℝ E]
    [LocallyConvexSpace ℝ E] {S U : Set E} (hS : Convex ℝ S) (hU : IsOpen U) :
    LocallyPathConnectedSpace ↥(S ∩ U) := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨t, ht⟩ ↦ Filter.mem_of_superset ht.1.1 ht.2⟩⟩⟩
  let ⟨t, ht⟩ := (mem_nhds_subtype (S ∩ U) x s).mp hs
  have htU : t ∩ U ∈ nhds x.1 := Filter.inter_mem ht.1 (hU.mem_nhds x.2.2)
  let ⟨t', ht'⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x.1).mem_iff.mp htU
  refine ⟨(↑) ⁻¹' t', ⟨?_, ?_⟩, (Set.preimage_mono (ht'.2.trans Set.inter_subset_left)).trans ht.2⟩
  · exact continuousAt_subtype_val.preimage_mem_nhds ht'.1.1
  · refine Subtype.preimage_coe_self_inter _ _ ▸ IsPathConnected.preimage_coe ?_ Set.inter_subset_left
    have : S ∩ U ∩ t' = S ∩ t' := by
      ext y; constructor
      · rintro ⟨⟨h1, -⟩, h3⟩; exact ⟨h1, h3⟩
      · rintro ⟨h1, h3⟩; exact ⟨⟨h1, (ht'.2 h3).2⟩, h3⟩
    rw [this]
    exact (hS.inter ht'.1.2).isPathConnected ⟨x, x.2.1, mem_of_mem_nhds ht'.1.1⟩

end MathlibExt.Rado
