import QOU.Transcendental.MathlibExt.KhesinClosed.PerturbDisc.IsMoveEventuallyCrosses

/-!
# Discs in general position: `exists_perturb`

One step towards `exists_crosses_all`; see `PerturbDisc.lean`.

Archimedean step: T2 exists_perturb
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- **One more edge.** -/
theorem exists_perturb [T2Space M] {G : ℂ → M} (hG : IsDisc I G) {ι : Type*} (s : Finset ι)
    {κ : ι → OpenPartialHomeomorph M R3} (hκ : ∀ i, SmoothChart I (κ i)) {γ : ι → ℝ → R3}
    (hγ : ∀ i, ContDiffOn ℝ 1 (γ i) (Icc 0 1))
    (hb : ∀ i, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, w ∉ Metric.ball (0 : ℂ) 1 →
      ∀ t ∈ Icc (0 : ℝ) 1, G w ≠ (κ i).symm (γ i t))
    (hs : ∀ i ∈ s, Crosses (κ i) (γ i) G) (j : ι) :
    ∃ G', IsDisc I G' ∧ (∀ w ∉ Metric.ball (0 : ℂ) 1, G' w = G w) ∧ Crosses (κ j) (γ j) G' ∧
      ∀ i ∈ s, Crosses (κ i) (γ i) G' := by
  let k := κ j
  have hk : SmoothChart I k := hκ j
  let e : ℝ → M := fun t => k.symm (γ j t)
  have he : ContinuousOn e (Icc 0 1) := hk.smooth_symm.continuous.comp_continuousOn
    (hγ j).continuousOn
  let A : Set ℂ := {w ∈ Metric.closedBall (0 : ℂ) 1 | G w ∈ e '' Icc 0 1}
  have hAc : IsClosed A := hG.cont.preimage_isClosed_of_isClosed Metric.isClosed_closedBall
    (isCompact_Icc.image_of_continuousOn he).isClosed
  let O : Set ℂ := Metric.ball 0 1 ∩ G ⁻¹' k.source
  have hO : IsOpen O := (hG.cont.mono Metric.ball_subset_closedBall).isOpen_inter_preimage
    Metric.isOpen_ball k.open_source
  have hAO : A ⊆ O := by
    rintro w ⟨hw, t, ht, h⟩
    refine ⟨by_contra fun hwb => hb j w hw hwb t ht h.symm, ?_⟩
    change G w ∈ k.source
    rw [← h]; exact hk.symm_mem _
  obtain ⟨V, hV, hAV, hVO⟩ := normal_exists_closure_subset hAc hO hAO
  obtain ⟨U, hU, hAU, hUV⟩ := normal_exists_closure_subset hAc hV hAV
  obtain ⟨θ, θ0, θ1, -⟩ := exists_contMDiffMap_zero_one_of_isClosed 𝓘(ℝ, ℂ)
    (s := Vᶜ) (t := closure U) hV.isClosed_compl isClosed_closure
    (disjoint_left.2 fun z hz hz' => hz (hUV hz'))
  have hθ : ContDiff ℝ 1 θ := contMDiff_iff_contDiff.1 θ.contMDiff
  have hVK : IsCompact (closure V) := (isCompact_closedBall (0 : ℂ) 1).of_isClosed_subset
    isClosed_closure fun z hz => Metric.ball_subset_closedBall (hVO hz).1
  have hex : ∀ (p : R3) (w : ℂ), ∃ x : M, (w ∈ O → x = k.symm (k (G w) + θ w • p)) ∧
      (w ∉ closure V → x = G w) := fun p w => by
    by_cases hw : w ∈ O
    · refine ⟨_, fun _ => rfl, fun h => ?_⟩
      have : θ w = 0 := θ0 fun h' => h (subset_closure h')
      rw [this, zero_smul, add_zero, k.left_inv hw.2]
    · exact ⟨G w, fun h => absurd h hw, fun _ => rfl⟩
  choose Γ Γ1 Γ2 using hex
  have hgO : ContDiffOn ℝ 1 (fun w => k (G w)) O := contMDiffOn_iff_contDiffOn.1
    (hk.smooth.comp (hG.smooth.mono inter_subset_left) fun w hw => hw.2)
  have hmove : IsMove I G Γ := by
    refine ⟨fun w => ?_, fun q hq => ContMDiffAt.contMDiffWithinAt ?_, closure V, hVK,
      fun z hz => (hVO hz).1, fun p w hw => Γ2 p w hw⟩
    · by_cases hw : w ∈ O
      · rw [Γ1 0 w hw, smul_zero, add_zero, k.left_inv hw.2]
      · exact Γ2 0 w fun h => hw (hVO h)
    · by_cases hw : q.2 ∈ O
      · have h1 : ContDiffAt ℝ 1 (fun q : R3 × ℂ => k (G q.2) + θ q.2 • q.1) q :=
          ((hgO.contDiffAt (hO.mem_nhds hw)).comp q contDiffAt_snd).add
            ((hθ.contDiffAt.comp q contDiffAt_snd).smul contDiffAt_fst)
        refine (hk.smooth_symm.contMDiffAt.comp q
          (contMDiffAt_iff_contDiffAt.2 h1)).congr_of_eventuallyEq ?_
        filter_upwards [continuousAt_snd.eventually (hO.mem_nhds hw)] with z hz using Γ1 _ _ hz
      · have h1 : ContMDiffAt 𝓘(ℝ, R3 × ℂ) I 1 (fun q : R3 × ℂ => G q.2) q :=
          (hG.smooth.contMDiffAt (Metric.isOpen_ball.mem_nhds hq.2)).comp q
            (contMDiffAt_iff_contDiffAt.2 contDiffAt_snd)
        refine h1.congr_of_eventuallyEq ?_
        filter_upwards [continuousAt_snd.eventually (isClosed_closure.isOpen_compl.mem_nhds
          fun h => hw (hVO h))] with z hz using Γ2 _ _ hz
  -- the good parameters
  have g1 : ∀ᶠ p in 𝓝 (0 : R3), ∀ i ∈ s, Crosses (κ i) (γ i) (Γ p) :=
    (Finset.eventually_all s).2 fun i hi =>
      hmove.eventually_crosses hG (hκ i) (hγ i) (hb i) (hs i hi)
  have g2 : ∀ᶠ p in 𝓝 (0 : R3), ∀ w ∈ Metric.closedBall (0 : ℂ) 1 \ U, w ∈ closure V →
      ∀ t ∈ Icc (0 : ℝ) 1, Γ p w ≠ e t := by
    have hKc : IsCompact ((Metric.closedBall (0 : ℂ) 1 \ U) ∩ closure V) :=
      ((isCompact_closedBall _ _).diff hU).inter_right isClosed_closure
    have h1 := hKc.eventually_forall_of_forall_eventually (x₀ := (0 : R3))
      (P := fun p w => Γ p w ∉ e '' Icc 0 1) fun w hw => by
        have hwO := hVO hw.2
        have h2 : ContinuousAt (fun q : R3 × ℂ => Γ q.1 q.2) (0, w) :=
          hmove.smooth.continuousOn.continuousAt
            ((isOpen_univ.prod Metric.isOpen_ball).mem_nhds ⟨mem_univ _, hwO.1⟩)
        refine h2.eventually
          ((isCompact_Icc.image_of_continuousOn he).isClosed.isOpen_compl.mem_nhds ?_)
        change Γ 0 w ∉ e '' Icc 0 1
        rw [hmove.zero]
        exact fun h => hw.1.2 (hAU ⟨hw.1.1, h⟩)
    filter_upwards [h1] with p hp w hw hwV t ht h using hp w ⟨hw, hwV⟩ ⟨t, ht, h.symm⟩
  let S : Set (ℂ × ℝ) := {x | (x.1 ∈ O ∧ x.2 ∈ Ioo (0 : ℝ) 1) ∧
    det3 (fderiv ℝ (fun z => k (G z)) x.1 1) (fderiv ℝ (fun z => k (G z)) x.1 Complex.I)
      (derivWithin (γ j) (Icc 0 1) x.2) = 0}
  have g3 : volume ((fun x : ℂ × ℝ => γ j x.2 - k (G x.1)) '' S) = 0 := by
    refine volume_critical (f' := fun x => (ContinuousLinearMap.snd ℝ ℂ ℝ).smulRight
      (derivWithin (γ j) (Icc 0 1) x.2) - (fderiv ℝ (fun z => k (G z)) x.1).comp
        (ContinuousLinearMap.fst ℝ ℂ ℝ)) (fun x hx => ?_) fun x hx => ?_
    · have h1 : HasDerivAt (γ j) (derivWithin (γ j) (Icc 0 1) x.2) x.2 :=
        (((hγ j).differentiableOn one_ne_zero) x.2
          (Ioo_subset_Icc_self hx.1.2)).hasDerivWithinAt.hasDerivAt (Icc_mem_nhds hx.1.2.1 hx.1.2.2)
      have h2 : HasFDerivAt (fun x : ℂ × ℝ => γ j x.2) _ x :=
        HasFDerivAt.comp (g := γ j) (f := Prod.snd) x h1.hasFDerivAt hasFDerivAt_snd
      have h3 : HasFDerivAt (fun x : ℂ × ℝ => k (G x.1)) _ x :=
        HasFDerivAt.comp (g := fun z => k (G z)) (f := Prod.fst) x
          ((hgO.contDiffAt (hO.mem_nhds hx.1.1)).differentiableAt one_ne_zero).hasFDerivAt
          hasFDerivAt_fst
      have h4 := h2.sub h3
      refine HasFDerivAt.hasFDerivWithinAt ?_
      refine h4.congr_fderiv ?_
      refine congrArg (· - _) (ContinuousLinearMap.ext fun z => ?_)
      rfl
    · have h5 := hx.2
      rw [det3_expand] at h5 ⊢
      simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.comp_apply,
        ContinuousLinearMap.coe_fst', ContinuousLinearMap.smulRight_apply,
        ContinuousLinearMap.coe_snd', zero_smul, zero_sub, map_zero, sub_zero, one_smul,
        Pi.neg_apply]
      linear_combination h5
  have g4 : ∀ t, volume ((fun w : ℂ => γ j t - k (G w)) '' O) = 0 := fun t =>
    volume_plane fun w hw => ((differentiableAt_const _).sub
      ((hgO.contDiffAt (hO.mem_nhds hw)).differentiableAt one_ne_zero)).differentiableWithinAt
  have hae : ∀ᵐ p : R3, p ∉ (fun x : ℂ × ℝ => γ j x.2 - k (G x.1)) '' S ∧
      p ∉ (fun w : ℂ => γ j 0 - k (G w)) '' O ∧ p ∉ (fun w : ℂ => γ j 1 - k (G w)) '' O := by
    filter_upwards [measure_eq_zero_iff_ae_notMem.1 g3, measure_eq_zero_iff_ae_notMem.1 (g4 0),
      measure_eq_zero_iff_ae_notMem.1 (g4 1)] with p h1 h2 h3 using ⟨h1, h2, h3⟩
  obtain ⟨p, ⟨p1, p2⟩, p3, p4, p5⟩ := mem_closure_iff_nhds.1
    (Measure.dense_of_ae hae 0) _ (g1.and g2)
  obtain ⟨d1, d2⟩ := hmove.isDisc hG p
  refine ⟨Γ p, d1, d2, fun w hw t ht h => ?_, p1⟩
  have hwV : w ∈ closure V := by
    by_contra hwV
    rw [Γ2 p w hwV] at h
    exact hwV (subset_closure (hAV ⟨hw, t, ht, h.symm⟩))
  have hwU : w ∈ U := by_contra fun hwU => p2 w ⟨hw, hwU⟩ hwV t ht h
  have hwO := hVO hwV
  have h1 : ∀ z ∈ U, k (Γ p z) = k (G z) + p := fun z hz => by
    have hzO : z ∈ O := hVO (subset_closure (hUV (subset_closure hz)))
    have : θ z = 1 := θ1 (subset_closure hz)
    rw [Γ1 p z hzO, hk.right_inv, this, one_smul]
  have h2 : p = γ j t - k (G w) := by
    have h3 := h1 w hwU
    rw [h] at h3
    have h4 : k ((κ j).symm (γ j t)) = γ j t := hk.right_inv _
    rw [h4] at h3
    rw [h3, add_sub_cancel_left]
  have t0 : t ≠ 0 := by rintro rfl; exact p4 ⟨w, hwO, h2.symm⟩
  have t1 : t ≠ 1 := by rintro rfl; exact p5 ⟨w, hwO, h2.symm⟩
  have htI : t ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne ht.1 t0.symm, lt_of_le_of_ne ht.2 t1⟩
  refine ⟨htI, fun hdet => p3 ⟨(w, t), ⟨⟨hwO, htI⟩, ?_⟩, h2.symm⟩⟩
  have h5 : fderiv ℝ (fun z => k (Γ p z)) w = fderiv ℝ (fun z => k (G z)) w := by
    have h6 : (fun z => k (Γ p z)) =ᶠ[𝓝 w] fun z => k (G z) + p := by
      filter_upwards [hU.mem_nhds hwU] with z hz using h1 z hz
    rw [h6.fderiv_eq, fderiv_add_const]
  change det3 (fderiv ℝ (fun z => k (G z)) w 1) (fderiv ℝ (fun z => k (G z)) w Complex.I) _ = 0
  rw [← h5]; exact hdet

end MathlibExt.KhesinClosed
