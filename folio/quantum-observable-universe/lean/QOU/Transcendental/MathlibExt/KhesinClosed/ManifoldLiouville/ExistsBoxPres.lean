import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldLiouville.FlowNegCancel

/-!
# Liouville's theorem on a closed 3-manifold: `exists_box_pres`

One step towards `continuous_flow_manifold`; see `ManifoldLiouville.lean`.

Archimedean step: T2 exists_box_pres
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {μ : ThreeForm I M} {ξ : Field I M} {g : ℝ → M → M}

/-- Near a point the flow is jointly continuous, and preserves the measure of small sets, for short
times. -/
lemma exists_box_pres [MeasurableSpace M] [BorelSpace M] {ν : Measure M} (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) (x₀ : M) :
    ∃ V : Set M, IsOpen V ∧ x₀ ∈ V ∧ ∃ ε > 0,
      ContinuousOn (fun p : ℝ × M => g p.1 p.2) (Ioo (-ε) ε ×ˢ V) ∧
      ∀ t, |t| < ε → ∀ A ⊆ V, MeasurableSet A → ν (g t ⁻¹' A) = ν A := by
  obtain ⟨r, Y, K, Ξ, G, w, F, V, hV, hx, hVs, ε, hε, hb⟩ := exists_flow_box h hg x₀
  set e := extChartAt I x₀
  have hes : IsOpen e.source := isOpen_extChartAt_source x₀
  have hec : ContinuousOn e e.source := continuousOn_extChartAt x₀
  have hsc : ContinuousOn e.symm e.target := continuousOn_extChartAt_symm x₀
  have hGc : Continuous (Function.uncurry G) :=
    continuous_flow F.flow.zero F.flow.deriv F.flow.lipschitz F.flow.bound
  refine ⟨V, hV, hx, ε, hε, ?_, fun t ht A hAV hA => ?_⟩
  · have h1 : ContinuousOn (fun p : ℝ × M => e.symm (G p.1 (e p.2))) (Ioo (-ε) ε ×ˢ V) := by
      refine hsc.comp (hGc.comp_continuousOn (continuousOn_fst.prodMk
        (hec.comp continuousOn_snd fun p hp => hVs hp.2))) fun p hp => ?_
      exact F.ball (hb p.2 hp.2 p.1 (abs_lt.2 hp.1)).2.2
    refine h1.congr fun p hp => ?_
    have := hb p.2 hp.2 p.1 (abs_lt.2 hp.1)
    exact (congrArg e.symm this.2.1.symm |>.trans (e.left_inv this.1)).symm
  · set B := Metric.ball (e x₀) r
    set m : Measure E3 := volume.withDensity fun x => ENNReal.ofReal (w x)
    -- the measure of a set in the chart
    have hm : ∀ C : Set E3, MeasurableSet C → C ⊆ B → ν (e.source ∩ e ⁻¹' C) = m C := by
      intro C hC hCB
      have h1 : ν (e.source ∩ e ⁻¹' C) = (ν.restrict e.source).map e C := by
        rw [Measure.map_apply_of_aemeasurable (hec.aemeasurable hes.measurableSet) hC,
          Measure.restrict_apply' hes.measurableSet, inter_comm]
      rw [h1, hν x₀, withDensity_apply _ hC, withDensity_apply _ hC, Measure.restrict_restrict hC,
        inter_eq_left.2 (hCB.trans F.ball)]
      refine setLIntegral_congr_fun hC fun u hu => ?_
      simp only [F.flow.density (hCB hu)]
      rfl
    -- the set `A` in the chart
    set C : Set E3 := B ∩ e.symm ⁻¹' A
    have hC : MeasurableSet C := by
      have h1 : Measurable (B.restrict e.symm) :=
        (hsc.mono F.ball).restrict.measurable
      have h2 := (MeasurableEmbedding.subtype_coe
        Metric.isOpen_ball.measurableSet).measurableSet_image.2 (h1 hA)
      convert h2 using 1
      ext u
      simp only [C, mem_inter_iff, mem_preimage, mem_image, Subtype.exists, restrict_apply]
      constructor
      · rintro ⟨a, b⟩; exact ⟨u, a, b, rfl⟩
      · rintro ⟨v, a, b, rfl⟩; exact ⟨a, b⟩
    have hA1 : A = e.source ∩ e ⁻¹' C := by
      ext y
      constructor
      · intro hy
        have h1 := hb y (hAV hy) 0 (by simpa using hε)
        rw [F.flow.zero] at h1
        exact ⟨hVs (hAV hy), h1.2.2, by rw [mem_preimage, e.left_inv (hVs (hAV hy))]; exact hy⟩
      · rintro ⟨h1, -, h3⟩
        rwa [mem_preimage, e.left_inv h1] at h3
    have ht' : |(-t)| < ε := by rwa [abs_neg]
    have hinv : ∀ s x, G (-s) (G s x) = x := fun s x => by
      rw [← flow_add F.flow.zero F.flow.deriv F.flow.lipschitz, neg_add_cancel, F.flow.zero]
    have hinv' : ∀ s x, G s (G (-s) x) = x := fun s x => by simpa using hinv (-s) x
    have hback : ∀ u ∈ G t ⁻¹' C, ∃ z ∈ A, G t u = e z ∧ u = G (-t) (e z) := fun u hu => by
      refine ⟨e.symm (G t u), hu.2, (e.right_inv (F.ball hu.1)).symm, ?_⟩
      rw [e.right_inv (F.ball hu.1), hinv]
    have hCB : G t ⁻¹' C ⊆ B := fun u hu => by
      obtain ⟨z, hz, -, h2⟩ := hback u hu
      rw [h2]
      exact (hb z (hAV hz) _ ht').2.2
    have hA2 : g t ⁻¹' A = e.source ∩ e ⁻¹' (G t ⁻¹' C) := by
      ext x
      constructor
      · intro hx
        have h1 := hb (g t x) (hAV hx) _ ht'
        rw [flow_neg_cancel h hg] at h1
        refine ⟨h1.1, ?_⟩
        rw [mem_preimage, mem_preimage, h1.2.1, hinv']
        have h2 : g t x ∈ e.source ∩ e ⁻¹' C := hA1 ▸ hx
        exact h2.2
      · rintro ⟨h1, h2⟩
        obtain ⟨z, hz, -, h3⟩ := hback _ h2
        have h4 := hb z (hAV hz) _ ht'
        have h5 : g (-t) z = x := e.injOn h4.1 h1 (h4.2.1.trans h3.symm)
        have h6 : g t x = z := by
          rw [← h5]
          simpa using flow_neg_cancel h hg (-t) z
        rw [mem_preimage, h6]
        exact hz
    have hGm : Measurable (G t) := (F.flow.pres t).measurable
    rw [hA2, hm _ (hGm hC) hCB, (F.flow.pres t).measure_preimage hC.nullMeasurableSet]
    conv_rhs => rw [hA1, hm C hC inter_subset_left]

end

end MathlibExt.KhesinClosed
