/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.PolesLEEq

set_option autoImplicit false

/-!
# Divisors on a compact Riemann surface: `isCanonical_iff`

Archimedean step: T3 `isCanonical_iff`
-/

open Filter Topology RiemannRoch

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section divisors

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

variable [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X]

variable {pt : X ≃ curvePoints ℂ (MeroFun X)} (hpt : ∀ p, (pt p).1 = MeroFun.ordAt p)

include hpt

theorem isCanonical_iff {g : ℕ} {W : X →₀ ℤ} : IsCanonical g W ↔ IsCanonicalDivisor ℂ g (Finsupp.domCongr pt W) := by
  refine ⟨fun h D => ?_, fun h D => ?_⟩
  · have := h ((Finsupp.domCongr pt).symm D)
    rw [polesLE_eq hpt, polesLE_eq hpt, map_sub, AddEquiv.apply_symm_apply] at this
    rw [this, ← EquivariantBijection.degree_congr pt, AddEquiv.apply_symm_apply]
  · have := h (Finsupp.domCongr pt D)
    rw [← map_sub, ← polesLE_eq hpt, ← polesLE_eq hpt] at this
    rw [this, EquivariantBijection.degree_congr]

end divisors

end RiemannSurfaceField
