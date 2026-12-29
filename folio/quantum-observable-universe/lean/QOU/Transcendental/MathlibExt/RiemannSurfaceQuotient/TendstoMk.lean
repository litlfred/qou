/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.QuotientProjection

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `tendsto_mk`

Archimedean step: T3 `tendsto_mk`
-/

open Filter Topology MulAction QOU.BringsSurface.QuotientRiemannSurface QOU.BringsSurface.QuotientProjection

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [T2Space X] [ConnectedSpace X] {G : Type*} [Group G] [Finite G] [MulAction G X]

omit [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X] [ConnectedSpace X] in
/-- Near `p`, only `p` is in the orbit of `p`. -/
theorem tendsto_mk (p : X) :
    Tendsto (Quotient.mk (orbitRel G X)) (𝓝[≠] p) (𝓝[≠] (Quotient.mk (orbitRel G X) p)) := by
  refine tendsto_nhdsWithin_iff.2 ⟨(continuous_quot_mk.tendsto p).mono_left nhdsWithin_le_nhds, ?_⟩
  have h1 : (orbit G p \ {p}).Finite := (Set.finite_range _).subset Set.diff_subset
  filter_upwards [nhdsWithin_le_nhds (h1.isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl), self_mem_nhdsWithin] with x hx hxp h
  exact hx ⟨orbitRel_apply.1 (Quotient.eq.1 h), hxp⟩

end RiemannSurfaceQuotient
