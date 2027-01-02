import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.HomothetyInChart
import QOU.Transcendental.MathlibExt.LocalIsometryUniqueForm

/-!
# Local homotheties of nearly Kähler 6-manifolds have unique continuation

Let `f` and `f'` be maps between nearly Kähler 6-manifolds that near a point `y` are local
homotheties with the same scale. If their germs agree at points arbitrarily close to `y`, then their
germs agree at `y` (`IsNKHomothetyNear.eq_of_frequently`).

In charts this is `MathlibExt.LocalAction.homothety_eq_of_frequently`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsNKHomothetyNear.eq_of_frequently`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- **Local homotheties of nearly Kähler 6-manifolds have unique continuation.** -/
theorem IsNKHomothetyNear.eq_of_frequently [IsManifold 𝓘(ℝ, E6) ∞ N] [IsManifold 𝓘(ℝ, E6) ∞ M]
    [T2Space M] {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} (hc : 0 < c) {f f' : N → M}
    {y : N} (hf : IsNKHomothetyNear SN SM c s f y) (hf' : IsNKHomothetyNear SN SM c s f' y)
    (h : ∃ᶠ z in 𝓝 y, f =ᶠ[𝓝 z] f') : f =ᶠ[𝓝 y] f' := by
  have cf := hf.self_of_nhds.1.continuousAt
  have cf' := hf'.self_of_nhds.1.continuousAt
  have h0 : f y = f' y := tendsto_nhds_unique_of_frequently_eq cf cf'
    (h.mono fun z hz => hz.eq_of_nhds)
  have hx := mem_chart_source E6 (f y)
  have hx' : f' y ∈ (chartAt E6 (f y)).source := by rw [← h0]; exact hx
  obtain ⟨a1, a2⟩ := homothety_in_chart hf hx
  obtain ⟨b1, b2⟩ := homothety_in_chart hf' hx'
  have hyt := mem_chart_target E6 y
  have hys := mem_chart_source E6 y
  have cy : ContinuousAt (chartAt E6 y) y := (chartAt E6 y).continuousAt hys
  have key := homothety_eq_of_frequently_form hc
    ((contDiffAt_metricAt SN y).of_le MathlibExt.two_le_infty) (metricAt_symm SN y)
    (fun v hv => by rw [metricAt_center]; exact SN.g_pos y v hv)
    (a1.of_le MathlibExt.two_le_infty) (b1.of_le MathlibExt.two_le_infty) a2 b2 (by
      have h1 := h.and_eventually ((chartAt E6 y).open_source.mem_nhds hys)
      refine cy.tendsto.frequently (h1.mono fun z hz => ?_)
      have h2 : ContinuousAt (chartAt E6 y).symm (chartAt E6 y z) :=
        (chartAt E6 y).symm.continuousAt ((chartAt E6 y).map_source hz.2)
      rw [ContinuousAt, (chartAt E6 y).left_inv hz.2] at h2
      filter_upwards [h2.eventually hz.1] with u hu
      simp only [Function.comp_apply, hu])
  filter_upwards [cy.eventually key, (chartAt E6 y).open_source.mem_nhds hys,
    cf.eventually_mem ((chartAt E6 (f y)).open_source.mem_nhds hx),
    cf'.eventually_mem ((chartAt E6 (f y)).open_source.mem_nhds hx')] with z h1 h2 h3 h4
  simp only [Function.comp_apply, (chartAt E6 y).left_inv h2] at h1
  exact (chartAt E6 (f y)).injOn h3 h4 h1

end QOU.Eightfold.ButruilleNK
