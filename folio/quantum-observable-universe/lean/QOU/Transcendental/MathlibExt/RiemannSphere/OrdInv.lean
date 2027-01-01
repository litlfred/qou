/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField

/-!
# The order of the inverse of a meromorphic function

The order of `1/F` at a point is the negative of the order of `F` (`ord_inv`).

Archimedean step: T3 ord_inv
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.RiemannSphere

open Set Topology Filter CompactSurface
open scoped Manifold

universe u

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- The order of `1/F` is the negative of the order of `F`. -/
theorem ord_inv {F : Mero X} (hF : F ≠ 0) (x : X) : ord x F⁻¹ = -ord x F := by
  have h1 := ord_mul x hF (inv_ne_zero hF)
  have h2 : ord x (1 : Mero X) = 0 := by
    have := ord_mul x (one_ne_zero (α := Mero X)) one_ne_zero
    rw [mul_one] at this
    omega
  rw [mul_inv_cancel₀ hF, h2] at h1
  omega

end MathlibExt.RiemannSphere
