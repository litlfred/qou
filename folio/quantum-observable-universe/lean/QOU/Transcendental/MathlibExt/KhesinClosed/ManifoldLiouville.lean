import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow

/-!
# Liouville's theorem on a closed 3-manifold

`ξ` is a field with a potential on a compact `3`-manifold without boundary points, `g` its flow, and
`ν` the measure of the volume form. Then `g` is jointly continuous (`continuous_flow_manifold`) and
each `g_t` preserves `ν` (`flow_pres`).

Archimedean step: T2 a finite cover by flow boxes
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

lemma flow_neg_cancel (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (t : ℝ) (x : M) :
    g (-t) (g t x) = x := by
  rw [← flow_add_manifold h hg, neg_add_cancel, hg.zero]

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
    rw [← this.2.1, e.left_inv this.1]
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

variable [CompactSpace M]

/-- One length of time that is short enough at every point. -/
lemma exists_uniform_box [MeasurableSpace M] [BorelSpace M] {ν : Measure M} (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) :
    ∃ ε > 0, ContinuousOn (fun p : ℝ × M => g p.1 p.2) (Ioo (-ε) ε ×ˢ univ) ∧
      ∀ t, |t| < ε → MeasurePreserving (g t) ν ν := by
  choose V hV hx ε hε hc hp using fun x₀ => exists_box_pres h hν hg x₀
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V hV fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  rcases isEmpty_or_nonempty M with hM | ⟨⟨x₁⟩⟩
  · refine ⟨1, one_pos, fun p _ => (hM.false p.2).elim, fun t _ => ?_⟩
    have : ν = 0 := Measure.eq_zero_of_isEmpty ν
    subst this
    exact ⟨measurable_of_empty _, Measure.map_zero _⟩
  have hne : s.Nonempty := by
    obtain ⟨i, hi, -⟩ := mem_iUnion₂.1 (hs (mem_univ x₁))
    exact ⟨i, hi⟩
  obtain ⟨i₀, hi₀, hmin⟩ := s.exists_min_image ε hne
  have hcon : ContinuousOn (fun p : ℝ × M => g p.1 p.2) (Ioo (-ε i₀) (ε i₀) ×ˢ univ) := by
    intro p hp
    obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.1 (hs (mem_univ p.2))
    have hin : p ∈ Ioo (-ε i) (ε i) ×ˢ V i :=
      ⟨⟨by linarith [hp.1.1, hmin i hi], by linarith [hp.1.2, hmin i hi]⟩, hpi⟩
    exact ((hc i).continuousAt ((isOpen_Ioo.prod (hV i)).mem_nhds hin)).continuousWithinAt
  refine ⟨ε i₀, hε i₀, hcon, fun t ht => ?_⟩
  have hgt : Continuous (g t) := by
    have h1 : ContinuousOn (fun x : M => g t x) univ :=
      hcon.comp (Continuous.prodMk_right t).continuousOn fun x _ => ⟨abs_lt.1 ht, trivial⟩
    exact continuousOn_univ.1 h1
  refine ⟨hgt.measurable, ?_⟩
  have hun : ⋃ i : s, V i = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hs (mem_univ x))
    exact mem_iUnion.2 ⟨⟨i, hi⟩, hxi⟩
  refine (Measure.ext_iff_of_iUnion_eq_univ hun).2 fun i => ?_
  ext A hA
  have hAV : MeasurableSet (A ∩ V i) := hA.inter (hV i).measurableSet
  rw [Measure.restrict_apply hA, Measure.restrict_apply hA, Measure.map_apply hgt.measurable hAV]
  exact hp i t (ht.trans_le (hmin i i.2)) _ inter_subset_right hAV

/-- For each `t`, the time `t` is a multiple of a short time. -/
lemma exists_short (t : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ n : ℕ, 0 < n ∧ |t / n| < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (|t| / ε)
  have hn0 : (0 : ℝ) < n := (by positivity : 0 ≤ |t| / ε).trans_lt hn
  refine ⟨n, Nat.cast_pos.1 hn0, ?_⟩
  rw [abs_div, abs_of_pos hn0, div_lt_iff₀ hn0, mul_comm]
  rwa [div_lt_iff₀ hε] at hn

omit [CompactSpace M] in
lemma flow_iterate (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (t : ℝ) (n : ℕ) :
    g (n * t) = (g t)^[n] := by
  induction n with
  | zero => funext x; simp [hg.zero]
  | succ n ih =>
    funext x
    rw [Function.iterate_succ_apply', ← ih, ← flow_add_manifold h hg]
    congr 1
    push_cast; ring

/-- **Liouville's theorem** on a closed `3`-manifold. -/
theorem flow_pres [MeasurableSpace M] [BorelSpace M] {ν : Measure M} (h : IsFieldOn I μ ξ)
    (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) (t : ℝ) : MeasurePreserving (g t) ν ν := by
  obtain ⟨ε, hε, -, hp⟩ := exists_uniform_box h hν hg
  obtain ⟨n, hn, hs⟩ := exists_short t hε
  have := (hp _ hs).iterate n
  rwa [← flow_iterate h hg, mul_div_cancel₀ t (Nat.cast_ne_zero.2 hn.ne')] at this

/-- **The flow is jointly continuous.** -/
theorem continuous_flow_manifold [MeasurableSpace M] [BorelSpace M] {ν : Measure M}
    (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) :
    Continuous fun p : ℝ × M => g p.1 p.2 := by
  obtain ⟨ε, hε, hc, -⟩ := exists_uniform_box h hν hg
  have hc0 : ∀ t, |t| < ε → Continuous (g t) := fun t ht =>
    continuousOn_univ.1 (hc.comp (Continuous.prodMk_right t).continuousOn fun x _ =>
      ⟨abs_lt.1 ht, trivial⟩)
  have hct : ∀ t, Continuous (g t) := fun t => by
    obtain ⟨n, hn, hs⟩ := exists_short t hε
    have := (hc0 _ hs).iterate n
    rwa [← flow_iterate h hg, mul_div_cancel₀ t (Nat.cast_ne_zero.2 hn.ne')] at this
  rw [continuous_iff_continuousAt]
  rintro ⟨t, x⟩
  have e : (fun p : ℝ × M => g p.1 p.2) = fun p => g (p.1 - t) (g t p.2) := funext fun p => by
    rw [← flow_add_manifold h hg, sub_add_cancel]
  rw [e]
  have h1 : ContinuousAt (fun p : ℝ × M => (p.1 - t, g t p.2)) (t, x) :=
    ((continuous_fst.sub continuous_const).prodMk ((hct t).comp continuous_snd)).continuousAt
  refine ContinuousAt.comp (f := fun p : ℝ × M => (p.1 - t, g t p.2))
    (g := fun p : ℝ × M => g p.1 p.2) (hc.continuousAt ?_) h1
  simp only [sub_self]
  exact (isOpen_Ioo.prod isOpen_univ).mem_nhds ⟨⟨by linarith, hε⟩, trivial⟩

end

end MathlibExt.KhesinClosed
