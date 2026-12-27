import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ExistsChartSign

/-!
# The sign of a chart, and small charts: `exists_inChart`

One step towards `a`; see `ChartSign.lean`.

Archimedean step: T2 exists_inChart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section

variable [IsManifold I ∞ M]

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

end

end MathlibExt.KhesinClosed
