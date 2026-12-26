/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HomeoCodiscrete

set_option autoImplicit false

/-!
# Biholomorphic maps and the field of meromorphic functions: `MeroAt.comp_biholo`

Archimedean step: T3 `MeroAt.comp_biholo`
-/

open Filter Topology RiemannRoch

open scoped Manifold

namespace RiemannSurfaceField

section pull

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]

/-- A meromorphic function composed with a biholomorphic map is meromorphic. -/
theorem MeroAt.comp_biholo [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {φ : X ≃ₜ Y} (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) {f : Y → ℂ} {p : X}
    (hf : MeroAt f (φ p)) : MeroAt (f ∘ φ) p := by
  have hp := mem_chart_target ℂ p
  have hq := mem_chart_source ℂ (φ p)
  set g : ℂ → ℂ := fun z => chartAt ℂ (φ p) (φ ((chartAt ℂ p).symm z))
  have hsymm : Tendsto (chartAt ℂ p).symm (𝓝 (chartAt ℂ p p)) (𝓝 p) := by
    have := ((chartAt ℂ p).continuousAt_symm hp).tendsto
    rwa [(chartAt ℂ p).left_inv (mem_chart_source ℂ p)] at this
  have hs : ∀ᶠ z in 𝓝 (chartAt ℂ p p), φ ((chartAt ℂ p).symm z) ∈ (chartAt ℂ (φ p)).source :=
    (φ.continuous.continuousAt.tendsto.comp hsymm).eventually ((chartAt ℂ (φ p)).open_source.mem_nhds hq)
  have hg : AnalyticAt ℂ g (chartAt ℂ p p) := by
    refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
    filter_upwards [hs, (chartAt ℂ p).open_target.mem_nhds hp] with z hz hz'
    exact mdifferentiableAt_iff_differentiableAt.1 ((mdifferentiableAt_atlas (I := 𝓘(ℂ)) (chart_mem_atlas ℂ (φ p)) hz).comp z
      ((hφ _).comp z (mdifferentiableAt_atlas_symm (I := 𝓘(ℂ)) (chart_mem_atlas ℂ p) hz')))
  have hg0 : g (chartAt ℂ p p) = chartAt ℂ (φ p) (φ p) :=
    congrArg (fun x => chartAt ℂ (φ p) (φ x)) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))
  have h1 : MeromorphicAt (coordFun (φ p) f ∘ g) (chartAt ℂ p p) := by
    refine MeromorphicAt.comp_analyticAt ?_ hg
    rw [hg0]; exact hf
  refine h1.congr (nhdsWithin_le_nhds ?_)
  filter_upwards [hs] with z hz
  exact congrArg f ((chartAt ℂ (φ p)).left_inv hz)

end pull

end RiemannSurfaceField
