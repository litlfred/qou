import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothApproximation

/-!
# Discs in general position

An edge is a `C¹` curve `γ : [0, 1] → ℝ³` in a chart `k`. `Crosses k γ G`: the disc `G` crosses it
transversally, and not at its ends. Let the boundary of `G` miss the edges. Then `G` can be moved
inside, so that it crosses a further edge transversally, and still crosses the others transversally
(`exists_perturb`). The move is `k G + θ p` in the chart of the further edge, where `θ` is a bump
function and `p` is small and not a critical value of `(w, t) ↦ γ t - k G w`.

Archimedean step: T2 critical values of a map of `ℝ³` form a null set
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The disc `G` crosses the edge `γ` transversally, and not at the ends. -/
def Crosses (k : OpenPartialHomeomorph M R3) (γ : ℝ → R3) (G : ℂ → M) : Prop :=
  ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t ∈ Icc (0 : ℝ) 1, G w = k.symm (γ t) →
    t ∈ Ioo (0 : ℝ) 1 ∧ det3 (fderiv ℝ (fun z => k (G z)) w 1)
      (fderiv ℝ (fun z => k (G z)) w Complex.I) (derivWithin γ (Icc 0 1) t) ≠ 0

/-- A family of moves of a disc, supported inside. -/
structure IsMove (I : ModelWithCorners ℝ KhesinCorrected.E3 H) (G : ℂ → M) (Γ : R3 → ℂ → M) :
    Prop where
  zero : ∀ w, Γ 0 w = G w
  smooth : ContMDiffOn 𝓘(ℝ, R3 × ℂ) I 1 (fun q : R3 × ℂ => Γ q.1 q.2)
    (univ ×ˢ Metric.ball 0 1)
  supp : ∃ K : Set ℂ, IsCompact K ∧ K ⊆ Metric.ball 0 1 ∧ ∀ p, ∀ w ∉ K, Γ p w = G w

lemma IsMove.isDisc {G : ℂ → M} {Γ : R3 → ℂ → M} (h : IsMove I G Γ) (hG : IsDisc I G) (p : R3) :
    IsDisc I (Γ p) ∧ ∀ w ∉ Metric.ball (0 : ℂ) 1, Γ p w = G w := by
  obtain ⟨K, hK, hKb, hs⟩ := h.supp
  have h1 : ∀ w ∉ Metric.ball (0 : ℂ) 1, Γ p w = G w := fun w hw => hs p w fun h => hw (hKb h)
  have h2 : ContMDiffOn 𝓘(ℝ, ℂ) I 1 (Γ p) (Metric.ball 0 1) := by
    have h3 : ContMDiff 𝓘(ℝ, ℂ) 𝓘(ℝ, R3 × ℂ) 1 fun w : ℂ => (p, w) :=
      contMDiff_iff_contDiff.2 (contDiff_const.prodMk contDiff_id)
    exact h.smooth.comp h3.contMDiffOn fun w hw => ⟨mem_univ _, hw⟩
  refine ⟨⟨fun w hw => ?_, h2, ?_⟩, h1⟩
  · by_cases hwb : w ∈ Metric.ball (0 : ℂ) 1
    · exact (h2.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds hwb)).continuousWithinAt
    · have h4 : Γ p =ᶠ[𝓝 w] G := by
        filter_upwards [hK.isClosed.isOpen_compl.mem_nhds fun h => hwb (hKb h)] with z hz
          using hs p z hz
      exact (hG.cont w hw).congr_of_eventuallyEq (h4.filter_mono nhdsWithin_le_nhds)
        h4.eq_of_nhds
  · obtain ⟨C, hC, hCd⟩ := hG.bdry
    refine ⟨C, hC, fun s hs' => ?_⟩
    have h5 : (fun s => Γ p (ring 0 1 s)) = fun s => G (ring 0 1 s) := funext fun s =>
      h1 _ fun h => by
        have h6 := norm_ring_sub (z := 0) zero_le_one s
        rw [sub_zero] at h6
        exact (mem_ball_zero_iff.1 h).ne h6
    rw [h5]; exact hCd s hs'

/-- **Transversality is an open condition.** -/
theorem IsMove.eventually_crosses [T2Space M] {G : ℂ → M} {Γ : R3 → ℂ → M} (h : IsMove I G Γ)
    (hG : IsDisc I G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {γ : ℝ → R3}
    (hγ : ContDiffOn ℝ 1 γ (Icc 0 1))
    (hb : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, w ∉ Metric.ball (0 : ℂ) 1 → ∀ t ∈ Icc (0 : ℝ) 1,
      G w ≠ k.symm (γ t)) (hc : Crosses k γ G) : ∀ᶠ p in 𝓝 (0 : R3), Crosses k γ (Γ p) := by
  obtain ⟨K, hK, hKb, hs⟩ := h.supp
  have hcomp : IsCompact (Metric.closedBall (0 : ℂ) 1 ×ˢ Icc (0 : ℝ) 1) :=
    (isCompact_closedBall _ _).prod isCompact_Icc
  let S : Set (R3 × ℂ × ℝ) := univ ×ˢ (Metric.closedBall (0 : ℂ) 1 ×ˢ Icc (0 : ℝ) 1)
  have key := hcomp.eventually_forall_of_forall_eventually (x₀ := (0 : R3))
    (P := fun p y => y ∈ Metric.closedBall (0 : ℂ) 1 ×ˢ Icc (0 : ℝ) 1 →
      Γ p y.1 = k.symm (γ y.2) → y.2 ∈ Ioo (0 : ℝ) 1 ∧
        det3 (fderiv ℝ (fun z => k (Γ p z)) y.1 1) (fderiv ℝ (fun z => k (Γ p z)) y.1 Complex.I)
          (derivWithin γ (Icc 0 1) y.2) ≠ 0) ?_
  · filter_upwards [key] with p hp w hw t ht hwt using hp (w, t) ⟨hw, ht⟩ ⟨hw, ht⟩ hwt
  rintro ⟨w₀, t₀⟩ ⟨hw₀, ht₀⟩
  have c1 : ContinuousWithinAt (fun z : R3 × ℂ × ℝ => z.2.1) S (0, w₀, t₀) :=
    (continuous_fst.comp continuous_snd).continuousWithinAt
  have c2 : ContinuousWithinAt (fun z : R3 × ℂ × ℝ => z.2.2) S (0, w₀, t₀) :=
    (continuous_snd.comp continuous_snd).continuousWithinAt
  have hproj : ContinuousAt (fun z : R3 × ℂ × ℝ => (z.1, z.2.1)) (0, w₀, t₀) := by fun_prop
  have hSm : (0, w₀, t₀) ∈ S := ⟨mem_univ _, hw₀, ht₀⟩
  -- the claim on the set `S`
  suffices H : ∀ᶠ z : R3 × ℂ × ℝ in 𝓝[S] (0, w₀, t₀), Γ z.1 z.2.1 = k.symm (γ z.2.2) →
      z.2.2 ∈ Ioo (0 : ℝ) 1 ∧ det3 (fderiv ℝ (fun x => k (Γ z.1 x)) z.2.1 1)
        (fderiv ℝ (fun x => k (Γ z.1 x)) z.2.1 Complex.I)
          (derivWithin γ (Icc 0 1) z.2.2) ≠ 0 by
    filter_upwards [eventually_nhdsWithin_iff.1 H] with z hz hzS using hz ⟨mem_univ _, hzS⟩
  have hγc : ContinuousWithinAt (fun z : R3 × ℂ × ℝ => γ z.2.2) S (0, w₀, t₀) :=
    ContinuousWithinAt.comp (g := γ) (hγ.continuousOn t₀ ht₀) c2 fun z hz => hz.2.2
  have hec : ContinuousWithinAt (fun z : R3 × ℂ × ℝ => k.symm (γ z.2.2)) S (0, w₀, t₀) :=
    hk.smooth_symm.continuous.continuousAt.comp_continuousWithinAt hγc
  have hΓc : ContinuousWithinAt (fun z : R3 × ℂ × ℝ => Γ z.1 z.2.1) S (0, w₀, t₀) := by
    by_cases hwb : w₀ ∈ Metric.ball (0 : ℂ) 1
    · have h1 : ContinuousAt (fun q : R3 × ℂ => Γ q.1 q.2) (0, w₀) :=
        h.smooth.continuousOn.continuousAt
          ((isOpen_univ.prod Metric.isOpen_ball).mem_nhds ⟨mem_univ _, hwb⟩)
      exact (ContinuousAt.comp (x := ((0 : R3), w₀, t₀))
        (f := fun z : R3 × ℂ × ℝ => (z.1, z.2.1)) h1 hproj).continuousWithinAt
    · have h1 : ContinuousWithinAt (fun z : R3 × ℂ × ℝ => G z.2.1) S (0, w₀, t₀) :=
        ContinuousWithinAt.comp (g := G) (hG.cont w₀ hw₀) c1 fun z hz => hz.2.1
      have h2 : ∀ᶠ z : R3 × ℂ × ℝ in 𝓝 (0, w₀, t₀), z.2.1 ∉ K := by
        have h3 : ContinuousAt (fun z : R3 × ℂ × ℝ => z.2.1) (0, w₀, t₀) := by fun_prop
        exact h3.eventually (hK.isClosed.isOpen_compl.mem_nhds fun h => hwb (hKb h))
      refine h1.congr_of_eventuallyEq ?_ (h.zero w₀)
      filter_upwards [nhdsWithin_le_nhds h2] with z hz using hs _ _ hz
  by_cases heq : G w₀ = k.symm (γ t₀)
  swap
  · have h1 := hΓc.prodMk hec
    have h2 : (Γ 0 w₀, k.symm (γ t₀)) ∈ (diagonal M)ᶜ := by rw [h.zero]; exact heq
    filter_upwards [h1.eventually (isClosed_diagonal.isOpen_compl.mem_nhds h2)] with z hz hz'
      using absurd hz' hz
  obtain ⟨htI, hdet⟩ := hc w₀ hw₀ t₀ ht₀ heq
  have hwb : w₀ ∈ Metric.ball (0 : ℂ) 1 := by_contra fun h => hb w₀ hw₀ h t₀ ht₀ heq
  -- the derivative depends continuously on the move
  let O : Set (R3 × ℂ) := (univ ×ˢ Metric.ball 0 1) ∩ (fun q : R3 × ℂ => Γ q.1 q.2) ⁻¹' k.source
  have hO : IsOpen O := h.smooth.continuousOn.isOpen_inter_preimage
    (isOpen_univ.prod Metric.isOpen_ball) k.open_source
  have hOm : ((0 : R3), w₀) ∈ O := ⟨⟨mem_univ _, hwb⟩, by
    change Γ 0 w₀ ∈ k.source
    rw [h.zero, heq]; exact hk.symm_mem _⟩
  have hf : ContDiffOn ℝ 1 (fun q : R3 × ℂ => k (Γ q.1 q.2)) O :=
    contMDiffOn_iff_contDiffOn.1
      (hk.smooth.comp (h.smooth.mono inter_subset_left) fun q hq => hq.2)
  have hpart : ∀ q ∈ O, ∀ v : ℂ, fderiv ℝ (fun x => k (Γ q.1 x)) q.2 v =
      fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2)) q (0, v) := fun q hq v => by
    have h1 : HasFDerivAt (fun q : R3 × ℂ => k (Γ q.1 q.2))
        (fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2)) q) (q.1, q.2) :=
      ((hf.contDiffAt (hO.mem_nhds hq)).differentiableAt le_rfl).hasFDerivAt
    have h2 := HasFDerivAt.comp q.2 h1 (hasFDerivAt_prodMk_right q.1 q.2)
    have h3 := congrArg (fun T => T v) h2.fderiv
    exact h3
  have hfc : ContinuousAt (fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2))) (0, w₀) :=
    (hf.continuousOn_fderiv_of_isOpen hO le_rfl).continuousAt (hO.mem_nhds hOm)
  have hfv : ∀ v : ℂ, ContinuousWithinAt (fun z : R3 × ℂ × ℝ =>
      fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2)) (z.1, z.2.1) (0, v)) S (0, w₀, t₀) := fun v =>
    ((ContinuousAt.comp (x := ((0 : R3), w₀, t₀))
      (f := fun z : R3 × ℂ × ℝ => (z.1, z.2.1)) hfc hproj).clm_apply
      continuousAt_const).continuousWithinAt
  have hdγ : ContinuousWithinAt (fun z : R3 × ℂ × ℝ => derivWithin γ (Icc 0 1) z.2.2) S
      (0, w₀, t₀) :=
    ContinuousWithinAt.comp (g := derivWithin γ (Icc 0 1))
      (hγ.continuousOn_derivWithin (uniqueDiffOn_Icc zero_lt_one) le_rfl t₀ ht₀) c2
      fun z hz => hz.2.2
  have hD : ContinuousWithinAt (fun z : R3 × ℂ × ℝ =>
      det3 (fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2)) (z.1, z.2.1) (0, 1))
        (fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2)) (z.1, z.2.1) (0, Complex.I))
        (derivWithin γ (Icc 0 1) z.2.2)) S (0, w₀, t₀) := by
    have hdc : Continuous fun v : R3 × R3 × R3 => det3 v.1 v.2.1 v.2.2 := by
      simp only [det3_expand]; fun_prop
    exact hdc.continuousAt.comp_continuousWithinAt ((hfv 1).prodMk ((hfv Complex.I).prodMk hdγ))
  have hD0 : det3 (fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2)) (0, w₀) (0, 1))
      (fderiv ℝ (fun q : R3 × ℂ => k (Γ q.1 q.2)) (0, w₀) (0, Complex.I))
        (derivWithin γ (Icc 0 1) t₀) ≠ 0 := by
    rw [← hpart _ hOm, ← hpart _ hOm]
    have h1 : (fun x => k (Γ 0 x)) = fun x => k (G x) := funext fun x => by rw [h.zero]
    simp only [h1]; exact hdet
  have hOz : ∀ᶠ z : R3 × ℂ × ℝ in 𝓝 (0, w₀, t₀), (z.1, z.2.1) ∈ O :=
    hproj.eventually (hO.mem_nhds hOm)
  have htz : ∀ᶠ z : R3 × ℂ × ℝ in 𝓝 (0, w₀, t₀), z.2.2 ∈ Ioo (0 : ℝ) 1 := by
    have h1 : ContinuousAt (fun z : R3 × ℂ × ℝ => z.2.2) (0, w₀, t₀) := by fun_prop
    exact h1.eventually (isOpen_Ioo.mem_nhds htI)
  filter_upwards [hD.eventually_ne hD0, nhdsWithin_le_nhds hOz, nhdsWithin_le_nhds htz]
    with z h1 h2 h3 _
  refine ⟨h3, ?_⟩
  rw [hpart _ h2, hpart _ h2]; exact h1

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
  obtain ⟨θ, θ0, θ1, -⟩ := exists_smooth_zero_one_of_isClosed 𝓘(ℝ, ℂ)
    (s := Vᶜ) (t := closure U) hV.isClosed_compl isClosed_closure
    (disjoint_left.2 fun z hz hz' => hz (hUV hz'))
  have hθ : ContDiff ℝ 1 θ := (contMDiff_iff_contDiff.1 θ.contMDiff).of_le (by simp)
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
        (((hγ j).differentiableOn le_rfl) x.2
          (Ioo_subset_Icc_self hx.1.2)).hasDerivWithinAt.hasDerivAt (Icc_mem_nhds hx.1.2.1 hx.1.2.2)
      have h2 : HasFDerivAt (fun x : ℂ × ℝ => γ j x.2) _ x :=
        HasFDerivAt.comp (g := γ j) (f := Prod.snd) x h1.hasFDerivAt hasFDerivAt_snd
      have h3 : HasFDerivAt (fun x : ℂ × ℝ => k (G x.1)) _ x :=
        HasFDerivAt.comp (g := fun z => k (G z)) (f := Prod.fst) x
          ((hgO.contDiffAt (hO.mem_nhds hx.1.1)).differentiableAt le_rfl).hasFDerivAt
          hasFDerivAt_fst
      have h4 := h2.sub h3
      refine HasFDerivAt.hasFDerivWithinAt ?_
      convert h4 using 1
    · have h5 := hx.2
      rw [det3_expand] at h5 ⊢
      simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.comp_apply,
        ContinuousLinearMap.coe_fst', ContinuousLinearMap.smulRight_apply,
        ContinuousLinearMap.coe_snd', zero_smul, zero_sub, map_zero, sub_zero, one_smul,
        Pi.neg_apply]
      linear_combination h5
  have g4 : ∀ t, volume ((fun w : ℂ => γ j t - k (G w)) '' O) = 0 := fun t =>
    volume_plane fun w hw => ((differentiableAt_const _).sub
      ((hgO.contDiffAt (hO.mem_nhds hw)).differentiableAt le_rfl)).differentiableWithinAt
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

/-- **A disc that crosses finitely many edges transversally**, with a given boundary. -/
theorem exists_crosses_all [T2Space M] {G : ℂ → M} (hG : IsDisc I G) {ι : Type*} [Finite ι]
    {κ : ι → OpenPartialHomeomorph M R3} (hκ : ∀ i, SmoothChart I (κ i)) {γ : ι → ℝ → R3}
    (hγ : ∀ i, ContDiffOn ℝ 1 (γ i) (Icc 0 1))
    (hb : ∀ i, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, w ∉ Metric.ball (0 : ℂ) 1 →
      ∀ t ∈ Icc (0 : ℝ) 1, G w ≠ (κ i).symm (γ i t)) :
    ∃ G', IsDisc I G' ∧ (∀ w ∉ Metric.ball (0 : ℂ) 1, G' w = G w) ∧
      ∀ i, Crosses (κ i) (γ i) G' := by
  obtain ⟨n, ⟨f⟩⟩ := Finite.exists_equiv_fin ι
  haveI : Fintype ι := Fintype.ofEquiv _ f.symm
  have key : ∀ s : Finset ι, ∃ G', IsDisc I G' ∧ (∀ w ∉ Metric.ball (0 : ℂ) 1, G' w = G w) ∧
      ∀ i ∈ s, Crosses (κ i) (γ i) G' := fun s => by
    induction s using Finset.cons_induction with
    | empty => exact ⟨G, hG, fun _ _ => rfl, fun i hi => absurd hi (Finset.notMem_empty i)⟩
    | cons j s _ ih =>
      obtain ⟨G₁, h1, h2, h3⟩ := ih
      obtain ⟨G₂, h4, h5, h6, h7⟩ := exists_perturb h1 s hκ hγ
        (fun i w hw hwb t ht => by rw [h2 w hwb]; exact hb i w hw hwb t ht) h3 j
      refine ⟨G₂, h4, fun w hw => (h5 w hw).trans (h2 w hw), fun i hi => ?_⟩
      rcases Finset.mem_cons.1 hi with rfl | hi
      · exact h6
      · exact h7 i hi
  obtain ⟨G', h1, h2, h3⟩ := key Finset.univ
  exact ⟨G', h1, h2, fun i => h3 i (Finset.mem_univ i)⟩

end MathlibExt.KhesinClosed
