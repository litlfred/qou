import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartGeometry
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartHom
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.OfChart
import QOU.Transcendental.MathlibExt.InvariantFrames.UniformHomothety

/-!
# Germs of homotheties to a homogeneous nearly Kähler 6-manifold extend to a uniform domain

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_uniform_germ`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.InvariantFrames

variable {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]
  {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [IsManifold 𝓘(ℝ, E6) ∞ N]
  [TopologicalSpace M] [ChartedSpace E6 M] [IsManifold 𝓘(ℝ, E6) ∞ M]

/-- **Germs of homotheties to a homogeneous nearly Kähler 6-manifold extend to a uniform domain.**
This is `Geometry.exists_uniform_homothety` in the charts at `o` and `x`. -/
theorem exists_uniform_germ {SN : NKStructure N} {SM : NKStructure M}
    (hSM : ∀ x y : M, ∃ φ : M ≃ₜ M, IsNKAut SM φ ∧ φ x = y) {o : N} {x : M}
    {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt SM x) (endoAt SM x) Γ)
    {q : W → E6 × (E6 →L[ℝ] E6)} {s : E6 → W}
    (hq : IsFrameFamily (metricAt SN o) (endoAt SN o) (chartAt E6 o o) (fun v w => SN.g o v w)
      (SN.J o) q s)
    {Θ : W → W →L[ℝ] E6 × (E6 →L[ℝ] E6)} (hΘ : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ Θ a)
    (hΘL : ∀ᶠ a in 𝓝 0, ∀ h, Θ a h ∈
      stab (frameField Γ) (invariants (chartAt E6 x).target (metricAt SM x) (endoAt SM x))
        (chartAt E6 x x, ContinuousLinearMap.id ℝ E6))
    (mc : ∀ᶠ a in 𝓝 0, ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -structureFn (frameField Γ) (chartAt E6 x x, ContinuousLinearMap.id ℝ E6) (Θ a h) (Θ a k))
    {U : E6 →L[ℝ] E6}
    (hU : ∀ᶠ a in 𝓝 0, ∀ h v, (fderiv ℝ q a h).1 = (q a).2 v → (Θ a h).1 = U v)
    {c r : ℝ} (hc : 0 < c) (hr : r ≠ 0) (hUg : ∀ v w, SM.g x (U v) (U w) = c * SN.g o v w)
    (hUJ : ∀ v, U (SN.J o v) = r • SM.J x (U v)) :
    ∃ V : Set N, IsOpen V ∧ o ∈ V ∧ (∃ f, ∀ y ∈ V, IsNKHomothetyNear SN SM c r f y) ∧
      ∀ y₁ ∈ V, ∀ f, IsNKHomothetyNear SN SM c r f y₁ → f y₁ = x →
        ∃ f', (∀ y ∈ V, IsNKHomothetyNear SN SM c r f' y) ∧ f' =ᶠ[𝓝 y₁] f := by
  obtain ⟨Γ', G'⟩ := exists_chartGeometry SN o
  have hoT := mem_chart_target E6 o
  have hg0 : metricAt SM x (chartAt E6 x x) = SM.g x := by
    ext v w; exact metricAt_center SM x v w
  have hJ0 : endoAt SM x (chartAt E6 x x) = SM.J x := by
    ext1 v; exact endoAt_center SM x v
  have nT := G'.isOpen.mem_nhds hoT
  obtain ⟨V, hV, hoV, ⟨h₀, hh₀⟩, H⟩ := G.exists_uniform_homothety (chart_homogeneous hSM x)
    (mem_chart_target E6 x)
    (eventually_of_mem nT fun y hy =>
      (G'.metric.contDiffAt (G'.isOpen.mem_nhds hy)).of_le MathlibExt.two_le_infty)
    (metricAt_symm SN o) (eventually_of_mem nT G'.pos) hq hΘ hΘL mc hU hc hr
    (by rw [hg0]; exact hUg) (by rw [hJ0]; exact hUJ)
  let V' : Set N := (chartAt E6 o).source ∩ chartAt E6 o ⁻¹' V
  refine ⟨V', (chartAt E6 o).isOpen_inter_preimage hV, ⟨mem_chart_source E6 o, hoV⟩,
    ⟨_, fun y hy => isNKHomothetyNear_of_chart hy.1 (hh₀ _ hy.2)⟩, fun y₁ hy₁ f hf hfx => ?_⟩
  have hx : f y₁ ∈ (chartAt E6 x).source := by rw [hfx]; exact mem_chart_source E6 x
  have h1 : IsHomothetyAt (metricAt SN o) (endoAt SN o) (chartAt E6 x).target (metricAt SM x)
      (endoAt SM x) c r (inChart o x f) (chartAt E6 o y₁) := by
    filter_upwards [hf.in_chart hy₁.1 hx] with u hu
    exact ⟨(chartAt E6 x).map_source hu.2.1, hu.2.2.1, hu.2.2.2.1, hu.2.2.2.2.1⟩
  obtain ⟨h', h2, h3⟩ := H _ hy₁.2 _ h1 (by
    simp only [inChart, Function.comp_apply, (chartAt E6 o).left_inv hy₁.1, hfx])
  refine ⟨_, fun y hy => isNKHomothetyNear_of_chart hy.1 (h2 _ hy.2), ?_⟩
  filter_upwards [((chartAt E6 o).continuousAt hy₁.1).eventually h3,
    (chartAt E6 o).open_source.mem_nhds hy₁.1,
    hf.self_of_nhds.1.continuousAt.eventually_mem ((chartAt E6 x).open_source.mem_nhds hx)]
    with y k1 k2 k3
  simp only [Function.comp_apply, k1, inChart, (chartAt E6 o).left_inv k2,
    (chartAt E6 x).left_inv k3]

end QOU.Eightfold.ButruilleNK
