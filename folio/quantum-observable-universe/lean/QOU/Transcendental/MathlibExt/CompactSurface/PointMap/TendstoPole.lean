import QOU.Transcendental.MathlibExt.CompactSurface.PointMap.RegularTransport

/-!
# A field automorphism gives a holomorphic map of the surface: `tendsto_pole`

One step towards `mdifferentiable_pointMap`; see `PointMap.lean`.

Archimedean step: T3 tendsto_pole
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]
variable {φ : X → X} {σ : Mero X ≃ₐ[ℂ] Mero X} (h : ∀ x H, ord (φ x) H = ord x (σ H))
include h

/-- At a pole the regular representative is unbounded. -/
theorem tendsto_pole {F : Mero X} {x : X} (hF : ord x F < 0) :
    Tendsto (fun y => ‖regular F y‖) (𝓝[≠] x) atTop := by
  have h0 : F ≠ 0 := fun h0 => by rw [h0, ord_zero] at hF; exact lt_irrefl _ hF
  have h1 : Tendsto (rep F : X → ℂ) (𝓝[≠] x) (Bornology.cobounded ℂ) := by
    have h2 := (tendsto_cobounded_iff_meromorphicOrderAt_neg ((rep F).2 x)).2 (by
      rw [show meromorphicOrderAt _ _ = _ from ordAt_eq_of_mk (mk_rep F) h0 x]
      exact_mod_cast hF)
    refine (h2.comp (tendsto_coordinate (mem_chart_source ℂ x))).congr' ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds
      ((chartAt ℂ x).open_source.mem_nhds (mem_chart_source ℂ x))] with y hy
    simp only [Function.comp_apply, (chartAt ℂ x).left_inv hy]
  refine (tendsto_norm_cobounded_atTop.comp h1).congr' ?_
  filter_upwards [(regular_spec F (mk_rep F) x).1] with y hy
  rw [Function.comp_apply, hy]

end CompactSurface
