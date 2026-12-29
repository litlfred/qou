/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.QuotientProjection

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `t2Space_quotient`

Archimedean step: T3 `t2Space_quotient`
-/

open Filter Topology MulAction QOU.BringsSurface.QuotientRiemannSurface QOU.BringsSurface.QuotientProjection

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [T2Space X] [ConnectedSpace X] {G : Type*} [Group G] [Finite G] [MulAction G X]

variable [FaithfulSMul G X]

omit [IsManifold 𝓘(ℂ) 1 X] [ConnectedSpace X] [FaithfulSMul G X] in
/-- The quotient of a compact surface by a finite group is a Hausdorff space. -/
theorem t2Space_quotient [CompactSpace X] (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : X => g • x)) :
    T2Space (orbitRel.Quotient G X) := by
  haveI : ContinuousConstSMul G X := ⟨fun g => (hhol g).continuous⟩
  exact inferInstanceAs (T2Space (Quotient (orbitRel G X)))

end RiemannSurfaceQuotient
