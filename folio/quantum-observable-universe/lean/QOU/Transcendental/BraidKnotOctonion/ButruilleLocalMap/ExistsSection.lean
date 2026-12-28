import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MetricAtCenter

/-!
# A submersion at a point has a smooth local section

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_section`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W] {N : Type} [TopologicalSpace N]
  [ChartedSpace E6 N] [IsManifold 𝓘(ℝ, E6) ∞ N]

/-- **A submersion at a point has a smooth local section.** -/
theorem exists_section {p : W → N} {y : N} (h0 : p 0 = y)
    (hp : ∀ᶠ a in 𝓝 (0 : W), ContMDiffAt 𝓘(ℝ, W) 𝓘(ℝ, E6) ∞ p a) {D : W →L[ℝ] E6}
    (hD : HasMFDerivAt 𝓘(ℝ, W) 𝓘(ℝ, E6) p 0 D) (hs : Function.Surjective D) :
    ∃ σ : N → W, σ y = 0 ∧
      ∀ᶠ z in 𝓝 y, ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, W) ∞ σ z ∧ p (σ z) = z := by
  obtain ⟨r', hr'⟩ := (D : W →ₗ[ℝ] E6).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr hs)
  let r : E6 →L[ℝ] W := r'.toContinuousLinearMap
  have hr (v : E6) : D (r v) = v := LinearMap.congr_fun hr' v
  have hys := mem_chart_source E6 y
  let P : E6 → E6 := chartAt E6 y ∘ p ∘ r
  have r0 : Tendsto r (𝓝 0) (𝓝 0) := by simpa using r.continuous.tendsto 0
  have pc : Tendsto p (𝓝 0) (𝓝 y) := by
    simpa only [h0] using hp.self_of_nhds.continuousAt.tendsto
  have hP : ∀ᶠ u in 𝓝 (0 : E6), ContDiffAt ℝ ∞ P u := by
    filter_upwards [r0.eventually hp,
      (pc.comp r0).eventually ((chartAt E6 y).open_source.mem_nhds hys)] with u h1 h2
    have h3 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 y) (p (r u)) :=
      contMDiffOn_chart.contMDiffAt ((chartAt E6 y).open_source.mem_nhds h2)
    have h4 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (p ∘ r) u :=
      ContMDiffAt.comp (I' := 𝓘(ℝ, W)) u h1 r.contDiff.contDiffAt.contMDiffAt
    exact (ContMDiffAt.comp u h3 h4).contDiffAt
  let C : E6 →L[ℝ] E6 := mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 y) y
  have hC : HasFDerivAt P C 0 := by
    have k1 : HasMFDerivAt 𝓘(ℝ, W) 𝓘(ℝ, E6) p (r 0) D := by rw [map_zero]; exact hD
    have k2 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 y) (p (r 0)) C := by
      rw [map_zero, h0]; exact ((mdiff_chart y).mdifferentiableAt hys).hasMFDerivAt
    have k3 := hasMFDerivAt_iff_hasFDerivAt.mp
      (k2.comp (0 : E6) (k1.comp (0 : E6) (hasMFDerivAt_iff_hasFDerivAt.mpr r.hasFDerivAt)))
    refine k3.congr_fderiv ?_
    ext1 v
    exact congrArg C (hr v)
  have inj : Function.Injective (C : E6 →ₗ[ℝ] E6) := by
    refine Function.LeftInverse.injective (g := dChartSymm y (chartAt E6 y y)) fun v => ?_
    exact dChartSymm_mfderiv hys v
  let L : E6 ≃L[ℝ] E6 := (LinearEquiv.ofInjectiveEndo _ inj).toContinuousLinearEquiv
  have hP0 := hP.self_of_nhds
  have hL : HasStrictFDerivAt P (L : E6 →L[ℝ] E6) 0 := hP0.hasStrictFDerivAt' hC (by simp)
  let φ := hL.toOpenPartialHomeomorph P
  have hφ0 : (0 : E6) ∈ φ.source := hL.mem_toOpenPartialHomeomorph_source
  have P0 : φ 0 = chartAt E6 y y := by
    change chartAt E6 y (p (r 0)) = _
    rw [map_zero, h0]
  have good : ∀ᶠ u in 𝓝 (0 : E6), ∃ L' : E6 ≃L[ℝ] E6, HasFDerivAt P (L' : E6 →L[ℝ] E6) u := by
    have k1 : ContinuousAt (fderiv ℝ P) 0 :=
      (hP0.fderiv_right (m := 0) (by simp)).continuousAt
    have k2 : Set.range ((↑) : (E6 ≃L[ℝ] E6) → E6 →L[ℝ] E6) ∈ 𝓝 (fderiv ℝ P 0) := by
      rw [hC.fderiv]; exact ContinuousLinearEquiv.nhds L
    filter_upwards [k1.eventually_mem k2, hP] with u ⟨L', h1⟩ h2
    exact ⟨L', h1 ▸ (h2.differentiableAt (by simp)).hasFDerivAt⟩
  have hyt : chartAt E6 y y ∈ φ.target := P0 ▸ φ.map_source hφ0
  have hs0 : φ.symm (chartAt E6 y y) = 0 := by rw [← P0, φ.left_inv hφ0]
  have cs : Tendsto (fun z => φ.symm (chartAt E6 y z)) (𝓝 y) (𝓝 0) := by
    have := (φ.symm.continuousAt hyt).comp ((chartAt E6 y).continuousAt hys)
    simpa only [ContinuousAt, Function.comp_apply, hs0] using this
  refine ⟨fun z => r (φ.symm (chartAt E6 y z)), by
    change r (φ.symm (chartAt E6 y y)) = 0
    rw [hs0, map_zero], ?_⟩
  filter_upwards [(chartAt E6 y).open_source.mem_nhds hys,
    ((chartAt E6 y).continuousAt hys).eventually_mem (φ.open_target.mem_nhds hyt),
    cs.eventually good, cs.eventually hP,
    (pc.comp (r0.comp cs)).eventually ((chartAt E6 y).open_source.mem_nhds hys)]
    with z h1 h2 ⟨L', h3⟩ h4 h5
  constructor
  · have k1 : ContDiffAt ℝ ∞ φ.symm (chartAt E6 y z) := φ.contDiffAt_symm h2 h3 h4
    have k2 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 y) z :=
      contMDiffOn_chart.contMDiffAt ((chartAt E6 y).open_source.mem_nhds h1)
    exact ContMDiffAt.comp (I' := 𝓘(ℝ, E6)) (g := r ∘ φ.symm) z
      (r.contDiff.contDiffAt.comp _ k1).contMDiffAt k2
  · exact (chartAt E6 y).injOn h5 h1 (φ.right_inv h2)

end QOU.Eightfold.ButruilleNK
