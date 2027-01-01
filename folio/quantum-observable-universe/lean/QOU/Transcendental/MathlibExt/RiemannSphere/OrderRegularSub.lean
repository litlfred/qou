/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Points
import QOU.Transcendental.MathlibExt.RiemannSphere.NatOrder

/-!
# The order of a function less its value at a point

Where `F` has no pole, the holomorphic representative less its value vanishes to the order of
`F - F(x)` (`order_regular_sub`).

Archimedean step: T3 order_regular_sub
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- The order of vanishing of the holomorphic representative at a point, less its value there. -/
theorem order_regular_sub {F : Mero X} {x : X} (h : 0 ≤ ord x F)
    (hF : F - algebraMap ℂ _ (regular F x) ≠ 0) :
    (analyticOrderNatAt (fun z => regular F ((chartAt ℂ x).symm z) - regular F x)
      (chartAt ℂ x x) : ℤ) = ord x (F - algebraMap ℂ _ (regular F x)) := by
  refine natOrder_of_meromorphicOrder
    (((regular_spec F (mk_rep F) x).2 h).sub analyticAt_const) ?_
  have h1 : mk (rep F - algebraMap ℂ (merFun X) (regular F x)) =
      F - algebraMap ℂ _ (regular F x) := by rw [map_sub, mk_rep, mk.commutes]
  rw [← ordAt_eq_of_mk h1 hF x]
  refine meromorphicOrderAt_congr ?_
  have h2 := (eventually_coordinate (mem_chart_source ℂ x)).2 (regular_spec F (mk_rep F) x).1
  filter_upwards [h2] with z hz
  rw [hz]
  rfl

end MathlibExt.RiemannSphere
