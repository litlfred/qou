import QOU.Transcendental.MathlibExt.KhesinClosed.ChartTranslation.ExistsComparable

/-!
# Moving a small set by a translation in a chart

`Moves μ ν V W ρ` says that the paths `s ↦ ρ_s x`, `0 ≤ s ≤ 1`, start at the points `x` of `V`, end
in `W`, and are spread out: for each `s` the image of `ν` on `V` under `ρ_s` is at most a constant
times `ν`, and the paths of almost all `x` miss a given curve. Translations in a chart are an
example (`exists_translation`).

Archimedean step: T2 exists_translation translation preserves Lebesgue measure
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M]
variable [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
variable [T2Space M]

/-- **Translations.** Let `u` and `u + v` be two points of a ball in the target of the chart at
`x₀`. The translation by `v` moves a neighbourhood of the first point into any neighbourhood of the
second. -/
theorem exists_translation (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {x₀ : M} {r : ℝ}
    (hr : Metric.ball (extChartAt I x₀ x₀) r ⊆ (extChartAt I x₀).target) {x y : M}
    (hx : x ∈ (extChartAt I x₀).source) (hy : y ∈ (extChartAt I x₀).source)
    (hxr : extChartAt I x₀ x ∈ Metric.ball (extChartAt I x₀ x₀) r)
    (hyr : extChartAt I x₀ y ∈ Metric.ball (extChartAt I x₀ x₀) r) {W : Set M} (hW : W ∈ 𝓝 y) :
    ∃ V : Set M, IsOpen V ∧ x ∈ V ∧ ∃ ρ, Moves I ν V W ρ := by
  set e := extChartAt I x₀
  set v := e y - e x
  have hes : IsOpen e.source := isOpen_extChartAt_source x₀
  have hsc : ContinuousOn e.symm e.target := continuousOn_extChartAt_symm x₀
  have hec : ContinuousOn e e.source := continuousOn_extChartAt x₀
  -- the size of the neighbourhood
  have hyt : e y ∈ e.target := e.map_source hy
  have hWe : ∀ᶠ u in 𝓝 (e y), e.symm u ∈ W := by
    have h1 : ContinuousAt e.symm (e y) :=
      hsc.continuousAt (mem_of_superset (Metric.isOpen_ball.mem_nhds hyr) hr)
    refine h1.eventually_mem ?_
    rwa [e.left_inv hy]
  obtain ⟨δ₁, hδ₁, hW1⟩ := Metric.eventually_nhds_iff_ball.1 hWe
  rw [Metric.mem_ball] at hxr hyr
  obtain ⟨δ, hδ, hδ1, hδ2, hδ3⟩ : ∃ δ > 0, δ ≤ δ₁ ∧ δ < r - dist (e x) (e x₀) ∧
      δ < r - dist (e y) (e x₀) := by
    refine ⟨min δ₁ (min ((r - dist (e x) (e x₀)) / 2) ((r - dist (e y) (e x₀)) / 2)), ?_,
      min_le_left _ _, ?_, ?_⟩
    · exact lt_min hδ₁ (lt_min (by linarith) (by linarith))
    · exact ((min_le_right _ _).trans (min_le_left _ _)).trans_lt (by linarith)
    · exact ((min_le_right _ _).trans (min_le_right _ _)).trans_lt (by linarith)
  -- all the moved points stay in a compact ball
  obtain ⟨r', hr', hr'r⟩ : ∃ r', max (dist (e x) (e x₀) + δ) (dist (e y) (e x₀) + δ) ≤ r' ∧
      r' < r := ⟨_, le_rfl, max_lt (by linarith) (by linarith)⟩
  set K := Metric.closedBall (e x₀) r'
  have hK : IsCompact K := isCompact_closedBall _ _
  have hKt : K ⊆ e.target := (Metric.closedBall_subset_ball hr'r).trans hr
  have hin : ∀ u ∈ Metric.ball (e x) δ, ∀ s ∈ Icc (0 : ℝ) 1, u + s • v ∈ K := by
    intro u hu s hs
    have h1 : u ∈ K := by
      rw [Metric.mem_ball] at hu
      refine Metric.mem_closedBall.2 ((dist_triangle _ (e x) _).trans ?_)
      linarith [le_max_left (dist (e x) (e x₀) + δ) (dist (e y) (e x₀) + δ)]
    have h2 : u + v ∈ K := by
      rw [Metric.mem_ball] at hu
      refine Metric.mem_closedBall.2 ((dist_triangle _ (e y) _).trans ?_)
      have h3 : dist (u + v) (e y) = dist u (e x) := by
        rw [dist_eq_norm, dist_eq_norm]; congr 1; simp only [v]; abel
      rw [h3]
      linarith [le_max_right (dist (e x) (e x₀) + δ) (dist (e y) (e x₀) + δ)]
    have h3 := (convex_closedBall (e x₀) r').add_smul_sub_mem h1 h2 hs
    rwa [add_sub_cancel_left] at h3
  set V := e.source ∩ e ⁻¹' Metric.ball (e x) δ
  have hVo : IsOpen V := hec.isOpen_inter_preimage hes Metric.isOpen_ball
  have hVK : ∀ z ∈ V, ∀ s ∈ Icc (0 : ℝ) 1, e z + s • v ∈ K := fun z hz => hin _ hz.2
  have hshift : ∀ z ∈ V, ∀ s ∈ Icc (0 : ℝ) 1, shift I x₀ v s z ∈ e.source ∧
      e (shift I x₀ v s z) = e z + s • v := fun z hz s hs =>
    ⟨e.map_target (hKt (hVK z hz s hs)), e.right_inv (hKt (hVK z hz s hs))⟩
  refine ⟨V, hVo, ⟨hx, Metric.mem_ball_self hδ⟩, shift I x₀ v, ?_⟩
  constructor
  · intro z hz
    change e.symm (e z + (0 : ℝ) • v) = z
    rw [zero_smul, add_zero, e.left_inv hz.1]
  · intro z hz
    refine hW1 _ (Metric.mem_ball.2 ?_)
    have h3 : dist (e z + (1 : ℝ) • v) (e y) = dist (e z) (e x) := by
      rw [dist_eq_norm, dist_eq_norm]; congr 1; simp only [v, one_smul]; abel
    exact (h3.trans_lt (Metric.mem_ball.1 hz.2)).trans_le hδ1
  · intro z hz
    exact ⟨∅, fun s t hs hst ht _ => contMDiffOn_line fun q hq =>
      hKt (hVK z hz q ⟨hs.trans hq.1, hq.2.trans ht⟩)⟩
  · refine hsc.comp (((hec.comp continuousOn_snd fun p hp => hp.2.1).add
      (continuousOn_fst.smul continuousOn_const))) fun p hp => ?_
    exact hKt (hVK p.2 hp.2 p.1 hp.1)
  · obtain ⟨C, hC, hcmp⟩ := exists_comparable hμ hν hK hKt
    refine ⟨C * C, ENNReal.mul_ne_top hC hC, fun s hs A hA => ?_⟩
    set A' : Set E3 := K ∩ e.symm ⁻¹' A
    have hA' : MeasurableSet A' := by
      have h1 : Measurable (K.restrict e.symm) := (hsc.mono hKt).restrict.measurable
      have h2 := (MeasurableEmbedding.subtype_coe
        hK.isClosed.measurableSet).measurableSet_image.2 (h1 hA)
      convert h2 using 1
      ext u
      simp only [A', mem_inter_iff, mem_preimage, mem_image, Subtype.exists, restrict_apply]
      constructor
      · rintro ⟨a, b⟩; exact ⟨u, a, b, rfl⟩
      · rintro ⟨w, a, b, rfl⟩; exact ⟨a, b⟩
    set B : Set E3 := K ∩ (fun u => u + s • v) ⁻¹' A'
    have hB : MeasurableSet B :=
      hK.isClosed.measurableSet.inter ((measurable_add_const _) hA')
    have h1 : V ∩ shift I x₀ v s ⁻¹' A ⊆ e.source ∩ e ⁻¹' B := fun z hz => by
      refine ⟨hz.1.1, ?_, hVK z hz.1 s hs, hz.2⟩
      have := hVK z hz.1 0 ⟨le_rfl, zero_le_one⟩
      simpa using this
    calc ν (V ∩ shift I x₀ v s ⁻¹' A) ≤ ν (e.source ∩ e ⁻¹' B) := measure_mono h1
      _ ≤ C * volume B := (hcmp B inter_subset_left hB).1
      _ ≤ C * volume A' := by
          refine mul_le_mul_right ?_ C
          refine (measure_mono (t := (fun u => u + s • v) ⁻¹' A') inter_subset_right).trans
              (le_of_eq ?_)
          exact measure_preimage_add_right (volume : Measure E3) (s • v) A'
      _ ≤ C * (C * ν (e.source ∩ e ⁻¹' A')) := by
          gcongr
          exact (hcmp A' inter_subset_left hA').2
      _ ≤ C * (C * ν A) := by
          gcongr
          rintro z ⟨hz, -, h3⟩
          rwa [mem_preimage, e.left_inv hz] at h3
      _ = C * C * ν A := (mul_assoc _ _ _).symm
  · intro b L hb
    have hKc : IsClosed (e.symm '' K) := (hK.image_of_continuousOn (hsc.mono hKt)).isClosed
    have key := null_of_near (ν := ν) (R := fun x p => x ∈ V ∧ ∃ s ∈ Icc (0 : ℝ) 1,
      shift I x₀ v s x = p) (fun b a c hb t₀ ht => ?_) hb
    · refine measure_mono_null (fun x hx => ?_) key
      obtain ⟨h1, s, hs, t, ht, h2⟩ := hx
      exact ⟨t, ht, h1, s, hs, h2⟩
    by_cases h0 : b t₀ ∈ e.symm '' K
    · have hbs : b t₀ ∈ e.source := by
        obtain ⟨u, hu, h1⟩ := h0
        rw [← h1]
        exact e.map_target (hKt hu)
      obtain ⟨C, U, hU, hL⟩ := exists_lipschitz_coord hb ht hbs
      refine ⟨U, hU, ?_⟩
      let f : ℝ × ℝ → E3 := fun p => e (b p.2) - p.1 • v
      have hf : LipschitzOnWith (C + ‖v‖₊) f (univ ×ˢ U) := by
        refine LipschitzOnWith.of_dist_le_mul fun p hp q hq => ?_
        have h1 : dist p.1 q.1 ≤ dist p q := le_max_left _ _
        have h2 : dist p.2 q.2 ≤ dist p q := le_max_right _ _
        have h3 := hL.dist_le_mul _ hp.2 _ hq.2
        have h4 : dist (p.1 • v) (q.1 • v) = ‖v‖ * dist p.1 q.1 := by
          rw [dist_eq_norm, ← sub_smul, norm_smul, mul_comm]; rfl
        refine (dist_sub_sub_le _ _ _ _).trans ?_
        rw [h4]
        push_cast
        rw [add_mul]
        exact add_le_add (h3.trans (mul_le_mul_of_nonneg_left h2 C.2))
          (mul_le_mul_of_nonneg_left h1 (norm_nonneg v))
      refine measure_mono_null (fun z hz => ?_) (chart_null hν x₀ (volume_lipschitz_image hf))
      obtain ⟨t, ht, hzV, s, hs, h1⟩ := hz
      refine ⟨hzV.1, (s, t), ⟨trivial, ht⟩, ?_⟩
      simp only [f]
      rw [← h1, (hshift z hzV s hs).2, add_sub_cancel_right]
    · refine ⟨Icc a c ∩ b ⁻¹' (e.symm '' K)ᶜ, ?_, ?_⟩
      · exact inter_mem self_mem_nhdsWithin
          ((hb.continuousOn t₀ ht).preimage_mem_nhdsWithin (hKc.isOpen_compl.mem_nhds h0))
      · refine measure_mono_null (t := ∅) ?_ measure_empty
        rintro z ⟨t, ht, hzV, s, hs, h1⟩
        exact ht.2 (h1 ▸ ⟨_, hVK z hzV s hs, rfl⟩)
  · intro G hG
    obtain ⟨C, hC0, hC⟩ := hG.on_compact hI hK fun u hu =>
      mem_of_superset (Metric.isOpen_ball.mem_nhds (Metric.closedBall_subset_ball hr'r hu)) hr
    refine ⟨C * ‖v‖, by positivity, fun z hz => Eventually.of_forall fun s hs => ?_⟩
    have h2 := (hasMFDerivAt_line (I := I) (x₀ := x₀) (u := e z) (v := v) (s := s)
      (mem_of_superset (Metric.isOpen_ball.mem_nhds
        (Metric.closedBall_subset_ball hr'r (hVK z hz s hs))) hr)).mfderiv
    have h3 : vel (I := I) (fun s => shift I x₀ v s z) s = chartVec x₀ (e z + s • v) v := by
      change (mfderiv 𝓘(ℝ, ℝ) I (fun s => e.symm (e z + s • v)) s) (1 : ℝ) = _
      rw [h2]
      change (1 : ℝ) • chartVec x₀ (e z + s • v) v = _
      rw [one_smul]
    rw [h3]
    exact hC _ (hVK z hz s hs) v

end

end MathlibExt.KhesinClosed
