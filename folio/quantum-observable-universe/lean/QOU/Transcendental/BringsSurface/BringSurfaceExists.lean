/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.BringSurfaceExists.SmoothAndConnectedBring

set_option autoImplicit false

/-!
# The Riemann surface of Bring's curve exists

The theorems of `SurfaceFunctionField` hold for every compact Riemann surface `X` with `IsCurve X bringEqs`. Here such an `X` is
constructed. In `QOU/BringsSurface/ReyesCaroccaWeierstrass.lean` its existence is the hypothesis `WeierstrassTheory.bring_exists`.

Archimedean step: T3 `exists_bring_surface`
-/

open MvPolynomial Topology ContDiff

namespace BringSurface

open ProjectiveZeros BringCyclicCoordinates QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- **The Riemann surface of Bring's curve exists.** There is a compact connected Riemann surface `X` with a holomorphic embedding in `ℙ⁴`
whose image is the curve `Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0`. It has exactly 120 biholomorphic maps to itself. -/
theorem exists_bring_surface : ∃ X : CompactRiemannSurface, IsCurve X bringEqs ∧ Nat.card (RiemannSurfaceField.biholo X.X) = 120 := by
  obtain ⟨X, hX⟩ := exists_surface (m := 3) bringFamily_homogeneous smooth_and_connected_bring.1 smooth_and_connected_bring.2
  rw [range_bringFamily] at hX
  exact ⟨X, hX, (RiemannSurfaceField.bring_orbits X hX).1⟩

end BringSurface
