/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# A primitive has a strict derivative in the chart

Archimedean step: T2 `IsPrim.isLittleO`
-/

set_option autoImplicit false

open Filter Topology Asymptotics

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  {ω ω₁ : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {W W₁ : X → ℂ} {p : X} {a ρ : ℂ}

/-- A primitive has a strict derivative in the chart. -/
theorem IsPrim.isLittleO (h : IsPrim ω W p) (ha : ω p = (a • ContinuousLinearMap.id ℂ ℂ :
    ℂ →L[ℂ] ℂ)) :
    (fun q : X × X => W q.1 - W q.2 - a * (chartAt ℂ p q.1 - chartAt ℂ p q.2)) =o[𝓝 (p, p)]
      fun q => chartAt ℂ p q.1 - chartAt ℂ p q.2 := by
  set c := chartAt ℂ p with hc
  have hp : p ∈ c.source := mem_chart_source ℂ p
  have hs : Tendsto c.symm (𝓝 (c p)) (𝓝 p) := by
    have := (c.continuousAt_symm (c.map_source hp)).tendsto
    rwa [c.left_inv hp] at this
  have han : AnalyticAt ℂ (fun z => W (c.symm z)) (c p) := by
    refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
    filter_upwards [hs.eventually h, c.open_target.mem_nhds (c.map_source hp)] with z h1 h2
    have h3 := ((mdifferentiable_chart (I := 𝓘(ℂ)) p).mdifferentiableAt_symm h2).hasMFDerivAt
    exact (h1.comp z h3).hasFDerivAt.differentiableAt
  have hd : HasDerivAt (fun z => W (c.symm z)) a (c p) := by
    have h1 := h.self_of_nhds
    rw [ha] at h1
    have h2 := h1.2
    simp only [writtenInExtChartAt, extChartAt, mfld_simps, hasFDerivWithinAt_univ] at h2
    have h3 : HasDerivAt (fun z => W (c.symm z)) ((a • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) 1)
        (c p) :=
      HasFDerivAt.hasDerivAt h2
    simpa using h3
  have h1 := han.hasStrictFDerivAt
  rw [hd.hasFDerivAt.fderiv] at h1
  have h2 := (hasStrictFDerivAt_iff_isLittleO.1 h1).comp_tendsto
    ((c.continuousAt hp).prodMap' (c.continuousAt hp)).tendsto
  have h3 : ∀ᶠ q : X × X in 𝓝 (p, p), q.1 ∈ c.source ∧ q.2 ∈ c.source := by
    rw [nhds_prod_eq]
    exact (eventually_mem_set.2 (c.open_source.mem_nhds hp)).prod_mk
      (eventually_mem_set.2 (c.open_source.mem_nhds hp))
  refine h2.congr' ?_ (Eventually.of_forall fun _ => rfl)
  filter_upwards [h3] with q hq
  simp only [Function.comp_apply, Prod.map, c.left_inv hq.1, c.left_inv hq.2,
    ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.one_apply, smul_eq_mul]
  ring

end MathlibExt.FormPrimitive
