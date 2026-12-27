/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Lift
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.LocalForm
import QOU.Transcendental.MathlibExt.RiemannSphere.MeroMapEq
import QOU.Transcendental.MathlibExt.RiemannSphere.OrderRegularSub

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

/-- The multiplicity at a point with a finite value is the order of `F - F(x)`. -/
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
  rw [coord, (meroMap_eq _ _).2 h, (meroMap_eq _ _).2 hz]
  exact congrArg₂ _ (charts.2.1 _) (charts.2.1 _)

end MathlibExt.RiemannSphere
