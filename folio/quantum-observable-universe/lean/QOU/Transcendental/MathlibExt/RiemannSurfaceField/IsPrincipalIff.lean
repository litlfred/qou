/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsWeierstrassIffPoint

set_option autoImplicit false

/-!
# Divisors on a compact Riemann surface: `isPrincipal_iff`

Archimedean step: T3 `isPrincipal_iff`
-/

open Filter Topology RiemannRoch

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section divisors

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

variable [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X]

variable {pt : X ≃ curvePoints ℂ (MeroFun X)} (hpt : ∀ p, (pt p).1 = MeroFun.ordAt p)

include hpt

omit [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X] in
theorem isPrincipal_iff {D : X →₀ ℤ} : IsPrincipal D ↔ Finsupp.domCongr pt D ∈ principal ℂ (MeroFun X) := by
  refine exists_congr fun f => and_congr_right fun _ => ⟨fun h ν => ?_, fun h p => ?_⟩
  · obtain ⟨p, rfl⟩ := pt.surjective ν
    rw [hpt, h]
    simp [Finsupp.domCongr]
  · have := h (pt p)
    rw [hpt] at this
    rw [this]
    simp [Finsupp.domCongr]

end divisors

end RiemannSurfaceField
