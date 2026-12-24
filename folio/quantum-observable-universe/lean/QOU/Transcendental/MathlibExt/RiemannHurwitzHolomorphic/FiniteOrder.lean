import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Topology.LocallyConstant.Basic
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.LocalForm

/-!
# A non-constant holomorphic map has finite multiplicities

A non-constant holomorphic map from a connected Riemann surface vanishes to finite order at each point,
relative to its value there (`order_ne_top`). This is the identity theorem: the points near which the
map is constant form an open and closed set.

Archimedean step: T3 order_ne_top
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold

/-- **A non-constant holomorphic map has finite order at each point.** -/
theorem order_ne_top {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y]
    [ChartedSpace ℂ Y] [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y] [PreconnectedSpace S] {π : S → Y}
    (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (hne : ∃ a b, π a ≠ π b) (x : S) :
    analyticOrderAt (coord π x) (chartAt ℂ x x) ≠ ⊤ := by
  intro htop
  let T : Set S := {q | ∀ᶠ z in 𝓝 q, π z = π q}
  have hTo : IsOpen T := by
    rw [isOpen_iff_eventually]
    intro q hq
    filter_upwards [hq, hq.eventually_nhds] with z hz hz'
    exact hz'.mono fun w hw => hw.trans hz.symm
  -- a chart ball around a point, inside the preimage of a chart
  have hball : ∀ q : S, ∃ r > 0, Metric.ball (chartAt ℂ q q) r ⊆
      (chartAt ℂ q).target ∩ (chartAt ℂ q).symm ⁻¹' (π ⁻¹' (chartAt ℂ (π q)).source) := fun q => by
    refine Metric.isOpen_iff.1 ((chartAt ℂ q).continuousOn_symm.isOpen_inter_preimage
      (chartAt ℂ q).open_target ((chartAt ℂ (π q)).open_source.preimage hπ.continuous)) _
      ⟨(chartAt ℂ q).map_source (mem_chart_source ℂ q), ?_⟩
    rw [mem_preimage, (chartAt ℂ q).left_inv (mem_chart_source ℂ q)]
    exact mem_chart_source ℂ (π q)
  -- if the map is constant in charts on the ball then the centre is in `T`
  have hconst : ∀ q r, 0 < r → Metric.ball (chartAt ℂ q q) r ⊆
      (chartAt ℂ q).target ∩ (chartAt ℂ q).symm ⁻¹' (π ⁻¹' (chartAt ℂ (π q)).source) →
      (∀ᶠ w in 𝓝 (chartAt ℂ q q), chartAt ℂ (π q) (π ((chartAt ℂ q).symm w)) =
        chartAt ℂ (π q) (π q)) → q ∈ T := by
    intro q r hr hB h
    have hqs := mem_chart_source ℂ q
    have := ((chartAt ℂ q).continuousAt hqs).eventually
      (h.and (Metric.ball_mem_nhds (chartAt ℂ q q) hr))
    filter_upwards [this, (chartAt ℂ q).open_source.mem_nhds hqs] with z hz hzs
    have h1 := hz.1
    have h2 := (hB hz.2).2
    rw [mem_preimage] at h2
    rw [(chartAt ℂ q).left_inv hzs] at h1 h2
    exact (chartAt ℂ (π q)).injOn h2 (mem_chart_source ℂ (π q)) h1
  have hTc : IsClosed T := by
    refine isClosed_of_closure_subset fun q hq => ?_
    obtain ⟨r, hr, hB⟩ := hball q
    set φ := chartAt ℂ q
    set ψ := chartAt ℂ (π q)
    have hqs : q ∈ φ.source := mem_chart_source ℂ q
    have hO : IsOpen (φ.source ∩ φ ⁻¹' Metric.ball (φ q) r) :=
      φ.continuousOn.isOpen_inter_preimage φ.open_source Metric.isOpen_ball
    obtain ⟨x, hxO, hxT⟩ := mem_closure_iff.1 hq _ hO ⟨hqs, Metric.mem_ball_self hr⟩
    have hF : AnalyticOnNhd ℂ (fun w => ψ (π (φ.symm w))) (Metric.ball (φ q) r) := fun w hw => by
      have := analyticAt_chart hπ q (π q) (φ.symm w) (φ.map_target (hB hw).1) (hB hw).2
      rwa [φ.right_inv (hB hw).1] at this
    have hx : (fun w => ψ (π (φ.symm w))) =ᶠ[𝓝 (φ x)] fun _ => ψ (π x) := by
      have hlim : Tendsto φ.symm (𝓝 (φ x)) (𝓝 x) := by
        have := (φ.continuousAt_symm (φ.map_source hxO.1)).tendsto
        rwa [φ.left_inv hxO.1] at this
      exact (hlim.eventually hxT).mono fun w hw => congrArg ψ hw
    have hEq := hF.eqOn_of_preconnected_of_eventuallyEq analyticOnNhd_const
      (convex_ball (φ q) r).isPreconnected hxO.2 hx
    refine hconst q r hr hB ?_
    have hq' := hEq (Metric.mem_ball_self hr)
    simp only [φ.left_inv hqs] at hq'
    filter_upwards [Metric.ball_mem_nhds (φ q) hr] with w hw
    exact (hEq hw).trans hq'.symm
  have hxT : x ∈ T := by
    obtain ⟨r, hr, hB⟩ := hball x
    exact hconst x r hr hB ((analyticOrderAt_eq_top.1 htop).mono fun w hw => sub_eq_zero.1 hw)
  have hT : T = univ := IsClopen.eq_univ ⟨hTc, hTo⟩ ⟨x, hxT⟩
  have hloc : IsLocallyConstant π := (IsLocallyConstant.iff_eventually_eq π).2 fun q =>
    (hT ▸ mem_univ q : q ∈ T)
  obtain ⟨a, b, hab⟩ := hne
  exact hab (hloc.apply_eq_of_preconnectedSpace a b)

end MathlibExt.RiemannHurwitzHolomorphic
