import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart

/-!
# The sign of a chart, and small charts

The density of a volume form in a chart onto `ℝ³` is continuous and has no zeros, so it has one
sign (`exists_chart_sign`). Every neighbourhood of an interior point contains the domain of such a
chart around the point (`exists_smoothChart`).

Archimedean step: T2 a continuous function without zeros on a connected space has one sign
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The two ways to write a vector of `ℝ³`. -/
noncomputable def toR3 : KhesinCorrected.E3 ≃L[ℝ] R3 := EuclideanSpace.equiv (Fin 3) ℝ

lemma toR3_symm_single (i : Fin 3) : toR3.symm (Pi.single i 1) = EuclideanSpace.single i 1 := rfl

section

variable [IsManifold I ∞ M]

/-- The derivative of the inverse chart, in the chart at `x₀`. -/
lemma mfderiv_symm_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (x₀ : M) {z : R3}
    (hz : k.symm z ∈ (extChartAt I x₀).source) (v : R3) :
    mfderiv 𝓘(ℝ, R3) I k.symm z v = mfderivWithin 𝓘(ℝ, KhesinCorrected.E3) I
      (extChartAt I x₀).symm (range I) (extChartAt I x₀ (k.symm z))
        (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v) := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  have h1 : MDifferentiableAt I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z) :=
    mdifferentiableAt_extChartAt (by rwa [extChartAt_source] at hz)
  have h2 := mfderiv_comp z h1 (hk.mdiff_symm z)
  have h3 : fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v =
      mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z)
        (mfderiv 𝓘(ℝ, R3) I k.symm z v) := by
    rw [← mfderiv_eq_fderiv]
    exact congrArg (fun T => T v) h2
  rw [h3]
  exact (congrArg (fun T => T (mfderiv 𝓘(ℝ, R3) I k.symm z v))
    (mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' hz)).symm

lemma chartDensity_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (μ : ThreeForm I M)
    (x₀ : M) {z : R3} (hz : k.symm z ∈ (extChartAt I x₀).source) :
    chartDensity μ k z = det3
      (toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single 0 1)))
      (toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single 1 1)))
      (toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single 2 1))) *
        density μ x₀ (extChartAt I x₀ (k.symm z)) := by
  have key : ∀ y (hy : y = (extChartAt I x₀).symm (extChartAt I x₀ (k.symm z)))
      (a b c : KhesinCorrected.E3),
      (μ y : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] =
        (μ ((extChartAt I x₀).symm (extChartAt I x₀ (k.symm z))) :
          KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c] := by
    rintro y rfl a b c; rfl
  let N : KhesinCorrected.E3 →L[ℝ] KhesinCorrected.E3 := mfderivWithin 𝓘(ℝ, KhesinCorrected.E3) I
      (extChartAt I x₀).symm (range I) (extChartAt I x₀ (k.symm z))
  let ψ := fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z
  have h2 := alternating_eq_det (V := KhesinCorrected.E3)
    (μ ((extChartAt I x₀).symm (extChartAt I x₀ (k.symm z))))
    (N.comp (toR3.symm : R3 →L[ℝ] KhesinCorrected.E3)) (toR3 (ψ (Pi.single 0 1)))
    (toR3 (ψ (Pi.single 1 1))) (toR3 (ψ (Pi.single 2 1)))
  have h3 : ∀ i, (N.comp (toR3.symm : R3 →L[ℝ] KhesinCorrected.E3)) (toR3 (ψ (Pi.single i 1))) =
      mfderiv 𝓘(ℝ, R3) I k.symm z (Pi.single i 1) := fun i => by
    rw [mfderiv_symm_eq hk x₀ hz]
    exact congrArg N (toR3.symm_apply_apply _)
  rw [h3, h3, h3] at h2
  exact (key _ ((extChartAt I x₀).left_inv hz).symm _ _ _).trans h2

/-- The density of a volume form in the chart is continuous. -/
lemma continuous_chartDensity {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) : Continuous (chartDensity μ k) := by
  refine continuous_iff_continuousAt.2 fun z₀ => ?_
  let x₀ := k.symm z₀
  have hC : ContDiffAt ℝ 1 (fun z => extChartAt I x₀ (k.symm z)) z₀ := by
    have h1 := (contMDiffAt_iff.1 (hk.smooth_symm z₀)).2
    simpa [Function.comp_def] using h1
  have hs : ∀ᶠ z in 𝓝 z₀, k.symm z ∈ (extChartAt I x₀).source :=
    hk.smooth_symm.continuous.continuousAt.eventually
      ((isOpen_extChartAt_source x₀).mem_nhds (mem_extChartAt_source x₀))
  have hq : ContinuousAt (fun z => density μ x₀ (extChartAt I x₀ (k.symm z))) z₀ := by
    have h1 : ContinuousOn (density μ x₀) (extChartAt I x₀).target :=
      (hμ.smooth x₀ _ _ _).continuousOn
    have h2 := (h1 _ (mem_extChartAt_target x₀)).comp_of_eq (t := (extChartAt I x₀).target)
      (s := {z | k.symm z ∈ (extChartAt I x₀).source}) (f := fun z => extChartAt I x₀ (k.symm z))
      hC.continuousAt.continuousWithinAt (fun z hz => (extChartAt I x₀).map_source hz) rfl
    exact h2.continuousAt hs
  have hd : ∀ i, ContinuousAt (fun z => toR3
      (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z (Pi.single i 1))) z₀ := fun i =>
    toR3.continuous.continuousAt.comp ((hC.fderiv_right (m := 0) le_rfl).continuousAt.clm_apply
      continuousAt_const)
  have hdet : Continuous fun p : R3 × R3 × R3 => det3 p.1 p.2.1 p.2.2 := by
    simp only [det3_expand]; fun_prop
  refine ((hdet.continuousAt.comp ((hd 0).prodMk ((hd 1).prodMk (hd 2)))).mul hq).congr ?_
  filter_upwards [hs] with z hz using (chartDensity_eq hk μ x₀ hz).symm

/-- **The sign of a chart.** -/
theorem exists_chart_sign {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) :
    ∃ σ : SignType, σ ≠ 0 ∧ ∀ z, SignType.sign (chartDensity μ k z) = σ := by
  have h0 := chartDensity_ne_zero hk hμ.ne_zero
  have hc : Continuous fun z => SignType.sign (chartDensity μ k z) :=
    continuous_iff_continuousAt.2 fun z =>
      (continuousAt_sign_of_ne_zero (h0 z)).comp (continuous_chartDensity hk hμ).continuousAt
  exact ⟨_, sign_ne_zero.2 (h0 0), fun z =>
    isPreconnected_univ.constant hc.continuousOn (mem_univ z) (mem_univ 0)⟩

/-! ### Small charts -/

variable (I) in
/-- The chart `k` lies in the domain of the chart at `x₀`, and differs from it by a smooth map. -/
structure InChart (k : OpenPartialHomeomorph M R3) (x₀ : M) : Prop where
  mem : ∀ z, k.symm z ∈ (extChartAt I x₀).source
  smooth_top : ContDiff ℝ ∞ fun z => extChartAt I x₀ (k.symm z)
  nhds : ∀ z, (extChartAt I x₀).target ∈ 𝓝 (extChartAt I x₀ (k.symm z))

omit [IsManifold I ∞ M] in
lemma InChart.smooth {k : OpenPartialHomeomorph M R3} {x₀ : M} (h : InChart I k x₀) :
    ContDiff ℝ 2 fun z => extChartAt I x₀ (k.symm z) :=
  h.smooth_top.of_le (WithTop.coe_le_coe.2 le_top)

/-- Small charts onto `ℝ³` around an interior point, inside the chart at the point. -/
theorem exists_inChart {x₀ : M} (hx : extChartAt I x₀ x₀ ∈ interior (range I)) {O : Set M}
    (hO : O ∈ 𝓝 x₀) : ∃ k : OpenPartialHomeomorph M R3,
      SmoothChart I k ∧ x₀ ∈ k.source ∧ k.source ⊆ O ∧ InChart I k x₀ := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let φ := extChartAt I x₀
  have h1 : φ.target ∩ φ.symm ⁻¹' O ∈ 𝓝 (φ x₀) := by
    refine inter_mem (target_mem_nhds hx) ?_
    have h2 := continuousAt_extChartAt_symm (I := I) x₀
    exact h2.preimage_mem_nhds (by rw [extChartAt_to_inv]; exact hO)
  obtain ⟨r, hr, hrO⟩ := Metric.mem_nhds_iff.1 h1
  let B := OpenPartialHomeomorph.univBall (φ x₀) r
  have hBs : B.source = univ := OpenPartialHomeomorph.univBall_source _ _
  have hBt : B.target = Metric.ball (φ x₀) r := OpenPartialHomeomorph.univBall_target _ hr
  have hBm : ∀ w, B w ∈ Metric.ball (φ x₀) r := fun w => by
    rw [← hBt]; exact B.map_source (by rw [hBs]; exact mem_univ _)
  have hop : IsOpen (φ.source ∩ φ ⁻¹' Metric.ball (φ x₀) r) := by
    have := isOpen_extChartAt_preimage' (I := I) x₀ (Metric.isOpen_ball (x := φ x₀) (ε := r))
    exact this
  have hinv : ContMDiff 𝓘(ℝ, R3) I 1 fun z => φ.symm (B (toR3.symm z)) := by
    have h3 : ContMDiffOn 𝓘(ℝ, KhesinCorrected.E3) I 1 φ.symm φ.target :=
      contMDiffOn_extChartAt_symm x₀
    have h4 : ContDiff ℝ 1 fun z : R3 => B (toR3.symm z) :=
      OpenPartialHomeomorph.contDiff_univBall.comp toR3.symm.contDiff
    exact h3.comp_contMDiff h4.contMDiff fun z => (hrO (hBm _)).1
  have hsm : ContMDiffOn I 𝓘(ℝ, R3) 1 (fun x => toR3 (B.symm (φ x)))
      (φ.source ∩ φ ⁻¹' Metric.ball (φ x₀) r) := by
    have h3 : ContMDiffOn I 𝓘(ℝ, KhesinCorrected.E3) 1 φ φ.source := by
      have := contMDiffOn_extChartAt (I := I) (n := 1) (x := x₀)
      rwa [← extChartAt_source I] at this
    have h4 : ContDiffOn ℝ 1 (fun u => toR3 (B.symm u)) (Metric.ball (φ x₀) r) :=
      toR3.contDiff.comp_contDiffOn OpenPartialHomeomorph.contDiffOn_univBall_symm
    exact h4.contMDiffOn.comp (h3.mono inter_subset_left) fun x hx => hx.2
  let k : OpenPartialHomeomorph M R3 :=
    { toFun := fun x => toR3 (B.symm (φ x))
      invFun := fun z => φ.symm (B (toR3.symm z))
      source := φ.source ∩ φ ⁻¹' Metric.ball (φ x₀) r
      target := univ
      map_source' := fun _ _ => mem_univ _
      map_target' := fun z _ => by
        have h5 := (hrO (hBm (toR3.symm z))).1
        refine ⟨φ.map_target h5, ?_⟩
        change φ (φ.symm _) ∈ Metric.ball (φ x₀) r
        rw [φ.right_inv h5]; exact hBm _
      left_inv' := fun x hx => by
        rw [toR3.symm_apply_apply, B.right_inv (by rw [hBt]; exact hx.2), φ.left_inv hx.1]
      right_inv' := fun z _ => by
        rw [φ.right_inv (hrO (hBm (toR3.symm z))).1, B.left_inv (by rw [hBs]; exact mem_univ _),
          toR3.apply_symm_apply]
      open_source := hop
      open_target := isOpen_univ
      continuousOn_toFun := hsm.continuousOn
      continuousOn_invFun := hinv.continuous.continuousOn }
  refine ⟨k, ⟨rfl, hsm, hinv⟩, ⟨mem_extChartAt_source x₀, Metric.mem_ball_self hr⟩, fun x hx => ?_,
    fun z => φ.map_target (hrO (hBm _)).1, ?_, fun z => ?_⟩
  · have h5 := (hrO hx.2).2
    rwa [mem_preimage, φ.left_inv hx.1] at h5
  · have h6 : (fun z => φ (k.symm z)) = fun z => B (toR3.symm z) := funext fun z =>
      φ.right_inv (hrO (hBm _)).1
    change ContDiff ℝ ∞ fun z => φ (k.symm z)
    rw [h6]
    exact OpenPartialHomeomorph.contDiff_univBall.comp toR3.symm.contDiff
  · change φ.target ∈ 𝓝 (φ (φ.symm (B (toR3.symm z))))
    rw [φ.right_inv (hrO (hBm _)).1]
    exact mem_of_superset (Metric.isOpen_ball.mem_nhds (hBm _)) fun u hu => (hrO hu).1

/-- **Small charts onto `ℝ³` around an interior point.** -/
theorem exists_smoothChart {x₀ : M} (hx : extChartAt I x₀ x₀ ∈ interior (range I)) {O : Set M}
    (hO : O ∈ 𝓝 x₀) :
    ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧ x₀ ∈ k.source ∧ k.source ⊆ O := by
  obtain ⟨k, h1, h2, h3, -⟩ := exists_inChart hx hO
  exact ⟨k, h1, h2, h3⟩

end

end MathlibExt.KhesinClosed
