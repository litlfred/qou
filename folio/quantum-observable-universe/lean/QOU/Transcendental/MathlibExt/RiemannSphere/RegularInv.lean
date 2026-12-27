/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.Values
import QOU.Transcendental.MathlibExt.CompactSurface.Lift
import QOU.Transcendental.MathlibExt.RiemannSphere.OrdInv

/-!
# The value of the inverse of a meromorphic function

Where neither `F` nor `1/F` has a pole, their values are inverse to each other (`regular_inv`).

Archimedean step: T3 regular_inv
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- Where neither has a pole, the values of `F` and `1/F` are inverse to each other. -/
theorem regular_inv {F : Mero X} (hF : F ≠ 0) {x : X} (h : ord x F = 0) :
    regular F x * regular F⁻¹ x = 1 := by
  have h' : ord x F⁻¹ = 0 := by rw [ord_inv hF, h, neg_zero]
  have h1 := (val_regular h.ge).mul (val_regular h'.ge)
  rw [mul_inv_cancel₀ hF] at h1
  have h2 := Val.const (X := X) x (1 : ℂ)
  rw [map_one] at h2
  exact h1.unique h2

end MathlibExt.RiemannSphere
