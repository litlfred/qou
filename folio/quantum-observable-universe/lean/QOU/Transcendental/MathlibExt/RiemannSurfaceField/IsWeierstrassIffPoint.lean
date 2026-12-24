/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsCanonicalIsPrincipalSub

set_option autoImplicit false

/-!
# Divisors on a compact Riemann surface: `isWeierstrass_iff_point`

Archimedean step: T3 `isWeierstrass_iff_point`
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
theorem isWeierstrass_iff_point {g : ℕ} {p : X} : IsWeierstrass g p ↔ IsWeierstrassPoint ℂ g (pt p).1 := by
  refine exists_congr fun f => and_congr_right fun _ => and_congr (by rw [hpt]) ⟨fun h ν hν hne => ?_, fun h q hq => ?_⟩
  · have := h (pt.symm ⟨ν, hν⟩) fun e => hne (by rw [← e, pt.apply_symm_apply])
    rwa [← hpt, pt.apply_symm_apply] at this
  · rw [← hpt]
    exact h _ (pt q).2 fun e => hq (pt.injective (Subtype.ext e))

end divisors

end RiemannSurfaceField
