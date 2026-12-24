/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsPolarIff

set_option autoImplicit false

/-!
# Divisors on a compact Riemann surface: `polesLE_eq`

Archimedean step: T3 `polesLE_eq`
-/

open Filter Topology RiemannRoch

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section divisors

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

variable [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X]

variable {pt : X ≃ curvePoints ℂ (MeroFun X)} (hpt : ∀ p, (pt p).1 = MeroFun.ordAt p)

include hpt

theorem polesLE_eq (D : X →₀ ℤ) : polesLE D = riemannSpace (Finsupp.domCongr pt D) := by
  ext f
  refine ⟨fun h ν => ?_, fun h p => ?_⟩
  · obtain ⟨p, rfl⟩ := pt.surjective ν
    rw [hpt]
    simpa [Finsupp.domCongr, Near] using h p
  · have := h (pt p)
    rw [hpt] at this
    simpa [Finsupp.domCongr, Near] using this

end divisors

end RiemannSurfaceField
