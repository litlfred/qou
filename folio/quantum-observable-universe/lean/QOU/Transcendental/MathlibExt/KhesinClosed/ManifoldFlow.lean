import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.FlowAddManifold

/-!
# The flow of a field near a point of a 3-manifold

`g` is the flow of a field `ξ` with a potential, on a `3`-manifold without boundary points. Integral
curves of `ξ` are unique (`curve_eq`), so `g` has the group law (`IsFlow.add`). Near each point `g`
is, for short times, the local flow in the chart (`exists_flow_box`).

Archimedean step: T2 exists_flow_box of integral curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
variable {μ : ThreeForm I M} {ξ : Field I M}

/-- **A flow box.** On the open set `V` around `x₀`, and for times shorter than `ε`, the flow is the
local flow in the chart. -/
theorem exists_flow_box [T2Space M] (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
    (x₀ : M) : ∃ r Y K Ξ G w, IsChartFlow μ ξ x₀ r Y K Ξ G w ∧ ∃ V : Set M, IsOpen V ∧ x₀ ∈ V ∧
      V ⊆ (extChartAt I x₀).source ∧ ∃ ε > 0, ∀ y ∈ V, ∀ s, |s| < ε →
        g s y ∈ (extChartAt I x₀).source ∧ extChartAt I x₀ (g s y) = G s (extChartAt I x₀ y) ∧
          G s (extChartAt I x₀ y) ∈ Metric.ball (extChartAt I x₀ x₀) r := by
  obtain ⟨r, Y, K, Ξ, G, w, F⟩ := h.exists_chartFlow x₀
  have hr := F.pos
  have hΞ : 0 ≤ Ξ := (norm_nonneg _).trans (F.flow.bound 0)
  set e := extChartAt I x₀
  have hV : IsOpen (e.source ∩ e ⁻¹' Metric.ball (e x₀) (r / 2)) :=
    (continuousOn_extChartAt x₀).isOpen_inter_preimage (isOpen_extChartAt_source x₀)
      Metric.isOpen_ball
  refine ⟨r, Y, K, Ξ, G, w, F, _, hV,
      ⟨mem_extChartAt_source x₀, Metric.mem_ball_self (by linarith)⟩,
    inter_subset_left, r / (2 * (Ξ + 1)), by positivity, fun y hy => ?_⟩
  set ε := r / (2 * (Ξ + 1))
  have hε : 0 < ε := by positivity
  have hin : ∀ s, |s| < ε → G s (e y) ∈ Metric.ball (e x₀) r := fun s hs => by
    have h1 := (lipschitz_time F.flow.deriv F.flow.bound (e y)).dist_le_mul s 0
    simp only [F.flow.zero, Real.coe_toNNReal _ hΞ, Real.dist_eq, sub_zero] at h1
    have h2 : Ξ * |s| ≤ r / 2 := by
      have h3 : (Ξ + 1) * ε = r / 2 := by simp only [ε]; field_simp
      nlinarith [abs_nonneg s]
    have h4 : dist (e y) (e x₀) < r / 2 := hy.2
    exact Metric.mem_ball.2 ((dist_triangle _ _ _).trans_lt (by linarith))
  let S : Set ℝ := {s | g s y ∈ e.source ∧ e (g s y) = G s (e y)}
  have hcy := isCurve_flow hg y
  have hGc : Continuous fun s => G s (e y) :=
    continuous_iff_continuousAt.2 fun s => (F.flow.deriv (e y) s).continuousAt
  have hsub : Ioo (-ε) ε ⊆ S := by
    refine (isPreconnected_Ioo).subset_of_closure_inter_subset (u := interior S) isOpen_interior
      ⟨0, ⟨by linarith, hε⟩, ?_⟩ ?_ |>.trans interior_subset
    · have h0 : g 0 y = y := hg.zero y
      have hG0 : G 0 (e y) = e y := F.flow.zero _
      have h1 := hin 0 (by simpa using hε)
      have := F.eventually_eq hcy (t := 0) (show g 0 y ∈ e.source by rw [h0]; exact hy.1)
        (show e (g 0 y) ∈ Metric.ball (e x₀) r by rw [h0, ← hG0]; exact h1) (F.flow.deriv (e y))
        (show G 0 (e y) = e (g 0 y) by rw [h0, hG0])
      exact mem_interior_iff_mem_nhds.2 this
    · rintro s ⟨hs, hs'⟩
      have hsb := hin s (abs_lt.2 hs')
      have h1 : g s y = e.symm (G s (e y)) := by
        have hcw : ContinuousWithinAt (fun s => e.symm (G s (e y))) (interior S) s := by
          have : ContinuousAt e.symm (G s (e y)) := (continuousOn_extChartAt_symm x₀).continuousAt
            (mem_of_superset (Metric.isOpen_ball.mem_nhds hsb) F.ball)
          exact (ContinuousAt.comp (f := fun s => G s (e y)) this
            hGc.continuousAt).continuousWithinAt
        haveI : (𝓝[interior S] s).NeBot := mem_closure_iff_nhdsWithin_neBot.1 hs
        refine tendsto_nhds_unique (hcy.continuous.continuousAt.continuousWithinAt
          (s := interior S)) (hcw.congr' ?_)
        filter_upwards [self_mem_nhdsWithin] with z hz
        have hz' := interior_subset hz
        rw [← hz'.2, e.left_inv hz'.1]
      have h2 : g s y ∈ e.source := by rw [h1]; exact e.map_target (F.ball hsb)
      have h3 : e (g s y) = G s (e y) := by rw [h1, e.right_inv (F.ball hsb)]
      exact mem_interior_iff_mem_nhds.2 (F.eventually_eq hcy h2 (by rw [h3]; exact hsb)
        (F.flow.deriv (e y)) h3.symm)
  exact fun s hs => ⟨(hsub (abs_lt.1 hs)).1, (hsub (abs_lt.1 hs)).2, hin s hs⟩

end

end MathlibExt.KhesinClosed
