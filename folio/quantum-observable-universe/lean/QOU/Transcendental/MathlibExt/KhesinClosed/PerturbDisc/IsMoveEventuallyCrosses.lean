import QOU.Transcendental.MathlibExt.KhesinClosed.PerturbDisc.IsMoveIsDisc

/-!
# Discs in general position: `IsMove.eventually_crosses`

One step towards `exists_crosses_all`; see `PerturbDisc.lean`.

Archimedean step: T2 IsMove.eventually_crosses
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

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
      ((hf.contDiffAt (hO.mem_nhds hq)).differentiableAt one_ne_zero).hasFDerivAt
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

end MathlibExt.KhesinClosed
