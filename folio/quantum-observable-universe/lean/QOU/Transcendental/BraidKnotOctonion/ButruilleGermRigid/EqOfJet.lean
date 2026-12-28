import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.FderivInChart
import QOU.Transcendental.MathlibExt.LocalIsometryJetForm

/-!
# A local homothety of nearly Kähler 6-manifolds is determined by its first jet

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsNKHomothetyNear.eq_of_jet`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- **A local homothety of nearly Kähler 6-manifolds is determined by its first jet at a point.** -/
theorem IsNKHomothetyNear.eq_of_jet [IsManifold 𝓘(ℝ, E6) ∞ N] [IsManifold 𝓘(ℝ, E6) ∞ M]
    {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} (hc : 0 < c) {f f' : N → M}
    {y : N} (hf : IsNKHomothetyNear SN SM c s f y) (hf' : IsNKHomothetyNear SN SM c s f' y)
    (h0 : f y = f' y) (h1 : (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f y : E6 →L[ℝ] E6) =
      mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f' y) : f =ᶠ[𝓝 y] f' := by
  have cf := hf.self_of_nhds.1.continuousAt
  have cf' := hf'.self_of_nhds.1.continuousAt
  have hx := mem_chart_source E6 (f y)
  have hx' : f' y ∈ (chartAt E6 (f y)).source := by rw [← h0]; exact hx
  obtain ⟨a1, a2⟩ := homothety_in_chart hf hx
  obtain ⟨b1, b2⟩ := homothety_in_chart hf' hx'
  have hyt := mem_chart_target E6 y
  have hys := mem_chart_source E6 y
  have cy : ContinuousAt (chartAt E6 y) y := (chartAt E6 y).continuousAt hys
  have key := homothety_eq_of_jet_form hc
    ((contDiffAt_metricAt SN y).of_le MathlibExt.two_le_infty) (metricAt_symm SN y)
    (fun v hv => by rw [metricAt_center]; exact SN.g_pos y v hv)
    (a1.of_le MathlibExt.two_le_infty) (b1.of_le MathlibExt.two_le_infty) a2 b2
    (by simp only [Function.comp_apply, (chartAt E6 y).left_inv hys, h0]) (by
      rw [fderiv_in_chart hf.self_of_nhds.1 hx, fderiv_in_chart hf'.self_of_nhds.1 hx', h1, h0])
  filter_upwards [cy.eventually key, (chartAt E6 y).open_source.mem_nhds hys,
    cf.eventually_mem ((chartAt E6 (f y)).open_source.mem_nhds hx),
    cf'.eventually_mem ((chartAt E6 (f y)).open_source.mem_nhds hx')] with z h1 h2 h3 h4
  simp only [Function.comp_apply, (chartAt E6 y).left_inv h2] at h1
  exact (chartAt E6 (f y)).injOn h3 h4 h1

end QOU.Eightfold.ButruilleNK
