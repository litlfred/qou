/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.CountRelative
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCochainUnion

/-!
# The volume of a compact part of the quotient from a relative cycle

Let `T ⊆ M` be a compact set, and let `z` be a chain of `M` that has at each point of `T` the class of a marking
simplex, and whose boundary consists of images of simplices in convex sets away from that point. Then the
signed volume of `z` over `T` is the volume of `T`.

Archimedean step: T3 Geom.Quot.count_compact
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

/-- **Counting over a compact set.** -/
theorem Geom.Quot.count_compact {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y] [BorelSpace Y]
    {ν : Measure Y} {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M] {p : C(Y, M)}
    [T2Space M] (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν) {μ : Measure M}
    (hμ : Descends p ν μ) {I : Set M → SC (singular M) ℝ (m + 1) →ₗ[ℝ] ℝ}
    (hI : ∀ A (τ : C(Δ (m + 1), Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))
    {T : Set M} (hT : IsCompact T) {z : SC (singular M) ℝ (m + 1)}
    (hz : ∀ y ∈ T, ∃ hc : z ∈ relCyc (onSetCpx ℝ (inS ({y}ᶜ : Set M))) m,
      sbd m z ∈ Csm (push p (g.awayM p y)) ℝ m ∧
        ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x), relCls _ m ⟨z, hc⟩ = H.cls) :
    I T z = (μ T).toReal ∧ μ T ≠ ⊤ := by
  let P : Set M → Prop := fun S => ∃ B, MeasurableSet B ∧ S ⊆ B ∧
    ∀ A, MeasurableSet A → A ⊆ B → I A z = (μ A).toReal ∧ μ A ≠ ⊤
  have h0 : P ∅ := ⟨∅, MeasurableSet.empty, subset_rfl, fun A _ hA => by
    rw [subset_empty_iff.1 hA]
    have := h.cochain_union hf hI (disjoint_empty (∅ : Set M)) MeasurableSet.empty z
    rw [union_empty] at this
    simpa using this⟩
  obtain ⟨B, _, hB, hP⟩ : P T := by
    refine hT.induction_on h0 (fun S T hST ⟨B, hB, hTB, hb⟩ => ⟨B, hB, hST.trans hTB, hb⟩) ?_ ?_
    · rintro S T ⟨B, hB, hSB, hb⟩ ⟨C, hC, hTC, hc⟩
      refine ⟨B ∪ C, hB.union hC, union_subset_union hSB hTC, fun A hA hABC => ?_⟩
      have h1 := hb (A ∩ B) (hA.inter hB) inter_subset_right
      have h2 := hc (A \ B) (hA.diff hB) fun q hq => (hABC hq.1).resolve_left hq.2
      have h3 := h.cochain_union hf hI (disjoint_sdiff_inter.symm : Disjoint (A ∩ B) (A \ B))
        (hA.diff hB) z
      have h4 := measure_inter_add_diff (μ := μ) A hB
      rw [inter_union_diff] at h3
      rw [h3, h1.1, h2.1, ← h4, ENNReal.toReal_add h1.2 h2.2]
      exact ⟨rfl, ENNReal.add_ne_top.2 ⟨h1.2, h2.2⟩⟩
    · intro y hy
      obtain ⟨hc, hb, τ, x, H, hcl⟩ := hz y hy
      obtain ⟨S, hS, hS'⟩ := eventually_smallSets.1 (eventually_inf_principal.1
        (h.eventually_eq_rel hν hf hμ hI H ⟨z, hc⟩ hb hcl))
      exact ⟨interior S, mem_nhdsWithin_of_mem_nhds (interior_mem_nhds.2 hS), interior S,
        isOpen_interior.measurableSet, subset_rfl, fun A hA hAS =>
          hS' A (hAS.trans interior_subset) hA⟩
  exact hP T hT.measurableSet hB

end MathlibExt.StraightDegree
