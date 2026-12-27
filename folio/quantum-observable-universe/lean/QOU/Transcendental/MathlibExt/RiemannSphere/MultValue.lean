/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Differential
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.LocalForm
import QOU.Transcendental.MathlibExt.RiemannSphere.MeroMap

/-!
# The multiplicity of a meromorphic function at a point with a finite value

Where `F` has no pole, the multiplicity of `F` as a map to the sphere is the order of vanishing of
`F - F(x)` (`mult_value`).

Archimedean step: T3 mult_value
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface MathlibExt.RiemannHurwitzHolomorphic
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- The order of vanishing of an analytic function, from its order as a meromorphic function. -/
theorem natOrder_of_meromorphicOrder {g : ℂ → ℂ} {z : ℂ} {n : ℤ} (hg : AnalyticAt ℂ g z)
    (h : meromorphicOrderAt g z = (n : WithTop ℤ)) : (analyticOrderNatAt g z : ℤ) = n := by
  rw [hg.meromorphicOrderAt_eq] at h
  unfold analyticOrderNatAt
  cases h0 : analyticOrderAt g z with
  | top => rw [h0] at h; exact absurd h.symm (WithTop.coe_ne_top)
  | coe m =>
    rw [h0] at h
    exact WithTop.coe_injective h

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

theorem mult_value {F : Mero X} {x : X} (h : 0 ≤ ord x F)
    (hF : F - algebraMap ℂ _ (regular F x) ≠ 0) :
    (mult (meroMap F) x : ℤ) = ord x (F - algebraMap ℂ _ (regular F x)) := by
  rw [← order_regular_sub h hF]
  congr 1
  refine congrArg ENat.toNat (analyticOrderAt_congr ?_)
  have h5 : ∀ᶠ z in 𝓝 (chartAt ℂ x x), 0 ≤ ord ((chartAt ℂ x).symm z) F := by
    have := (chartAt ℂ x).continuousAt_symm (mem_chart_target ℂ x)
    rw [ContinuousAt, (chartAt ℂ x).left_inv (mem_chart_source ℂ x)] at this
    exact this.eventually (eventually_ord_nonneg h)
  filter_upwards [h5] with z hz
  rw [coord, meroMap_value h, chartAt_ofPlane, meroMap_value hz, chartZero_ofPlane,
    chartZero_ofPlane]

end MathlibExt.RiemannSphere
