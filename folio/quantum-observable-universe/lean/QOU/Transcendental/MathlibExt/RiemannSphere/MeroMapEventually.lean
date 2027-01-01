/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSphere.RegularInv
import QOU.Transcendental.MathlibExt.RiemannSphere.MeroMapEq

/-!
# The map of a meromorphic function near a pole

Near a pole of `F` the map to the sphere is the inverse of `1/F` (`meroMap_eventually`).

Archimedean step: T3 meroMap_eventually
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- Near a pole the map is the inverse of `1/F`. -/
theorem meroMap_eventually {F : Mero X} {x : X} (h : ord x F < 0) :
    ∀ᶠ y in 𝓝 x, meroMap F y = chartInfinity.symm (regular F⁻¹ y) := by
  have hF : F ≠ 0 := by rintro rfl; rw [ord_zero] at h; exact lt_irrefl _ h
  filter_upwards [eventually_nhdsWithin_iff.1 (eventually_ord_eq_zero hF x)] with y hy
  by_cases hyx : y = x
  · subst hyx
    have h1 : 0 < ord y F⁻¹ := by rw [ord_inv hF]; omega
    have h2 : regular F⁻¹ y = 0 := by
      have h3 := val_regular h1.le
      exact h3.unique (.inr (by rw [map_zero, sub_zero]; omega))
    rw [(meroMap_eq _ _).1 h, h2]
    exact inversion_zero.symm
  · have h1 := regular_inv hF (hy hyx)
    have h2 : regular F⁻¹ y ≠ 0 := right_ne_zero_of_mul_eq_one h1
    rw [(meroMap_eq _ _).2 (hy hyx).ge, eq_inv_of_mul_eq_one_left h1]
    exact (inversion_coe h2).symm

end MathlibExt.RiemannSphere
