/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.LocalForm
import QOU.Transcendental.MathlibExt.RiemannSphere.MeroMapEventually
import QOU.Transcendental.MathlibExt.RiemannSphere.OrderRegularSub

/-!
# The multiplicity of a meromorphic function at a pole

At a pole of `F`, the multiplicity of `F` as a map to the sphere is the order of the pole
(`mult_pole`).

Archimedean step: T3 mult_pole
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface MathlibExt.RiemannHurwitzHolomorphic
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem mult_pole {F : Mero X} {x : X} (h : ord x F < 0) :
    (mult (meroMap F) x : ℤ) = -ord x F := by
  have hF : F ≠ 0 := by rintro rfl; rw [ord_zero] at h; exact lt_irrefl _ h
  have h1 : 0 < ord x F⁻¹ := by rw [ord_inv hF]; omega
  have h2 : regular F⁻¹ x = 0 :=
    (val_regular h1.le).unique (.inr (by rw [map_zero, sub_zero]; omega))
  have h3 : F⁻¹ - algebraMap ℂ _ (regular F⁻¹ x) = F⁻¹ := by rw [h2, map_zero, sub_zero]
  have h4 := order_regular_sub h1.le (by rw [h3]; exact inv_ne_zero hF)
  rw [h3, ord_inv hF] at h4
  rw [← h4]
  congr 1
  refine congrArg ENat.toNat (analyticOrderAt_congr ?_)
  have h5 : ∀ᶠ z in 𝓝 (chartAt ℂ x x), meroMap F ((chartAt ℂ x).symm z) =
      chartInfinity.symm (regular F⁻¹ ((chartAt ℂ x).symm z)) := by
    have := (chartAt ℂ x).continuousAt_symm (mem_chart_target ℂ x)
    rw [ContinuousAt, (chartAt ℂ x).left_inv (mem_chart_source ℂ x)] at this
    exact this.eventually (meroMap_eventually h)
  filter_upwards [h5] with z hz
  have hc : ∀ w, chartInfinity (chartInfinity.symm w) = w := fun w =>
    chartInfinity.right_inv (by rw [charts.2.2.2]; exact mem_univ w)
  have h6 : meroMap F x = infinity := (meroMap_eq _ _).1 h
  have h7 : infinity = chartInfinity.symm (0 : ℂ) := inversion_zero.symm
  rw [coord, h6, hz, h2]
  exact congrArg₂ _ (hc _) ((congrArg chartInfinity h7).trans (hc 0))

end MathlibExt.RiemannSphere
