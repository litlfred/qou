import QOU.Transcendental.MathlibExt.CompactSurface.Points
import QOU.MathlibExt.RiemannHurwitz.PointValues

/-!
# Zeros, poles and values: `eventually_ord_eq_zero`

One step towards `hasValues`; see `Values.lean`.

Archimedean step: T3 eventually_ord_eq_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- A nonzero function has order zero at all points near a given point. -/
theorem eventually_ord_eq_zero {F : Mero X} (hF : F ≠ 0) (x : X) :
    ∀ᶠ y in 𝓝[≠] x, ord y F = 0 := by
  obtain ⟨f, rfl⟩ := mk_surjective F
  have hx : x ∈ (chartAt ℂ x).source := mem_chart_source ℂ x
  refine (eventually_coordinate hx).1 ?_
  have h1 : ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x), (f : X → ℂ) ((chartAt ℂ x).symm w) ≠ 0 :=
    (eventually_coordinate hx (p := fun y => (f : X → ℂ) y ≠ 0)).2
      (eventually_ne_zero (fun h => hF (mk_eq_zero.2 h)) x)
  filter_upwards [(f.2 x).eventually_analyticAt, h1,
    mem_nhdsWithin_of_mem_nhds ((chartAt ℂ x).open_target.mem_nhds ((chartAt ℂ x).map_source hx))]
    with w h2 h3 hwt
  have hs := (chartAt ℂ x).map_target hwt
  have h4 : AnalyticAt ℂ (fun w => (f : X → ℂ) ((chartAt ℂ x).symm w))
      (chartAt ℂ x ((chartAt ℂ x).symm w)) := by rwa [(chartAt ℂ x).right_inv hwt]
  have h5 : ordAt (chartAt ℂ x) f ((chartAt ℂ x).symm w) = 0 := by
    refine h4.meromorphicOrderAt_eq.trans ?_
    rw [h4.analyticOrderAt_eq_zero.2 (by rwa [(chartAt ℂ x).right_inv hwt])]; rfl
  have h6 := ordAt_eq (mdifferentiable_chart ((chartAt ℂ x).symm w)) (mdifferentiable_chart x)
    (mem_chart_source ℂ _) hs h4.meromorphicAt
  rw [ord_mk, h6.2, h5]; rfl

end CompactSurface
