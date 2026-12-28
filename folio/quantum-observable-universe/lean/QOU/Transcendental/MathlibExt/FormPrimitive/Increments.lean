/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# The increments of two primitives near a point

Let `W` and `W₁` be primitives of two holomorphic forms near a point `p`, with the ratio `ρ` of the
forms at `p`, and the second form nonzero at `p`. Then `W x - W y` is `ρ (W₁ x - W₁ y)` up to a
smaller error, for `x, y` near `p`, and `W₁` is injective near `p`.

Archimedean step: T2 `IsPrim.increments`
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

theorem IsPrim.isBigO_chart (h : IsPrim ω W p)
    (ha : ω p = (a • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) (h0 : a ≠ 0) :
    (fun q : X × X => chartAt ℂ p q.1 - chartAt ℂ p q.2) =O[𝓝 (p, p)] fun q => W q.1 - W q.2 := by
  have h2 : (fun q : X × X => a * (chartAt ℂ p q.1 - chartAt ℂ p q.2)) ~[𝓝 (p, p)]
      fun q => W q.1 - W q.2 :=
    IsEquivalent.symm ((h.isLittleO ha).trans_isBigO (isBigO_self_const_mul h0 _ _))
  exact (isBigO_self_const_mul h0 _ _).trans h2.isBigO

theorem IsPrim.increments (h : IsPrim ω W p) (h₁ : IsPrim ω₁ W₁ p)
    (ha : ω₁ p = (a • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) (h0 : a ≠ 0)
    (hρ : ω p = ((ρ * a) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) :
    (fun q : X × X => W q.1 - W q.2 - ρ * (W₁ q.1 - W₁ q.2)) =o[𝓝 (p, p)]
      (fun q => W₁ q.1 - W₁ q.2) ∧ ∃ U ∈ 𝓝 p, Set.InjOn W₁ U := by
  have hO := h₁.isBigO_chart ha h0
  constructor
  · refine (((h.isLittleO hρ).sub ((h₁.isLittleO ha).const_mul_left ρ)).trans_isBigO hO).congr_left
      fun q => ?_
    ring
  · obtain ⟨C, hC⟩ := hO.bound
    have h3 := hC.and ((((chartAt ℂ p).open_source.prod (chartAt ℂ p).open_source).mem_nhds
      ⟨mem_chart_source ℂ p, mem_chart_source ℂ p⟩ : _ ∈ 𝓝 (p, p)))
    rw [nhds_prod_eq] at h3
    obtain ⟨U, hU, h4⟩ := (𝓝 p).basis_sets.prod_self.eventually_iff.1 h3
    refine ⟨U, hU, fun x hx y hy e => ?_⟩
    obtain ⟨h5, h6⟩ := h4 (show (x, y) ∈ U ×ˢ U from ⟨hx, hy⟩)
    rw [e, sub_self, norm_zero, mul_zero] at h5
    exact (chartAt ℂ p).injOn h6.1 h6.2 (sub_eq_zero.1 (norm_le_zero_iff.1 h5))

end MathlibExt.FormPrimitive
