import QOU.Transcendental.MathlibExt.StraightDegree.CountNearPoint
import QOU.Transcendental.MathlibExt.StraightDegree.MarkedVolume
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeCochainUnion

/-!
# Counting

Archimedean step: T3 Quot.count

On a compact quotient `M`, let `z` be a real cycle whose class at each point is that of a marking
simplex. Then the volume cochain over a measurable set `A` takes on `z` the value `Vol(A)`.

**Why.** This holds over small measurable sets by counting near a point. Both sides are additive in
the set, and `M` is a finite union of such sets.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y]
  [BorelSpace Y] {ν : Measure Y} {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  {p : C(Y, M)}
  (h : g.Quot ν p) (hν : g.NullPlanes ν) (hf : g.FinHull ν)
  {I : Set M → SC (singular M) ℝ (m + 1) →ₗ[ℝ] ℝ}
  (hI : ∀ A (τ : C(Δ (m + 1), Y)), I A (sg ℝ (p.comp τ)) = g.svol ν (p ⁻¹' A) (vts τ))

include h hν hf hI in
/-- **Counting.** On a compact quotient `M`, let `z` be a real cycle whose class at each point is
that of a small positively oriented straight simplex. Then the volume cochain over a
measurable set `A` takes on `z` the value `Vol(A)`. -/
theorem Geom.Quot.count [T2Space M] [CompactSpace M] {μ : Measure M} (hμ : Descends p ν μ)
    (z : absCyc (X := M) (k := ℝ) m)
    (hz : ∀ y, ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
      (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls) {A : Set M} (hA : MeasurableSet A) :
    I A z.1 = (μ A).toReal ∧ μ A ≠ ⊤ := by
  let P : Set M → Prop := fun S => ∃ T, MeasurableSet T ∧ S ⊆ T ∧
    ∀ A, MeasurableSet A → A ⊆ T → I A z.1 = (μ A).toReal ∧ μ A ≠ ⊤
  have h0 : P ∅ := ⟨∅, MeasurableSet.empty, subset_rfl, fun A _ hA => by
    rw [subset_empty_iff.1 hA]
    have := h.cochain_union hf hI (disjoint_empty (∅ : Set M)) MeasurableSet.empty z.1
    rw [union_empty] at this
    simpa using this⟩
  have hP : P univ := by
    refine isCompact_univ.induction_on h0 (fun S T hST ⟨B, hB, hTB, hb⟩ =>
      ⟨B, hB, hST.trans hTB, hb⟩) ?_ ?_
    · rintro S T ⟨B, hB, hSB, hb⟩ ⟨C, hC, hTC, hc⟩
      refine ⟨B ∪ C, hB.union hC, union_subset_union hSB hTC, fun A hA hABC => ?_⟩
      have h1 := hb (A ∩ B) (hA.inter hB) inter_subset_right
      have h2 := hc (A \ B) (hA.diff hB) fun q hq => (hABC hq.1).resolve_left hq.2
      have hd : Disjoint (A ∩ B) (A \ B) := disjoint_sdiff_inter.symm
      have h3 := h.cochain_union hf hI hd (hA.diff hB) z.1
      have h4 := measure_inter_add_diff (μ := μ) A hB
      rw [inter_union_diff] at h3
      rw [h3, h1.1, h2.1, ← h4, ENNReal.toReal_add h1.2 h2.2]
      exact ⟨rfl, ENNReal.add_ne_top.2 ⟨h1.2, h2.2⟩⟩
    · intro y _
      obtain ⟨τ, x, H, hy⟩ := hz y
      have h1 := (h.eventually_eq hν hf hI H z hy).and (Geom.Quot.eventually_svol hf h hμ H)
      obtain ⟨S, hS, hS'⟩ := eventually_smallSets.1 (eventually_inf_principal.1 h1)
      refine ⟨interior S, mem_nhdsWithin_of_mem_nhds (interior_mem_nhds.2 hS), interior S,
        isOpen_interior.measurableSet, subset_rfl, fun A hA hAS => ?_⟩
      obtain ⟨e1, e2, e3⟩ := hS' A (hAS.trans interior_subset) hA
      exact ⟨e1.trans ((hI A τ).trans e2), e3⟩
  obtain ⟨T, _, hT, hP⟩ := hP
  exact hP A hA ((subset_univ A).trans hT)

end MathlibExt.StraightDegree
