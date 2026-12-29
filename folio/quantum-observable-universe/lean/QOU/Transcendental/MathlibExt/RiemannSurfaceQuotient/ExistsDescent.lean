/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.MeroAtOfComp
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.TendstoMk

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `exists_descent`

Archimedean step: T3 `exists_descent`
-/

open Filter Topology RiemannSurfaceField MulAction QOU.BringsSurface.QuotientRiemannSurface QOU.BringsSurface.QuotientProjection

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [T2Space X] [ConnectedSpace X] {G : Type*} [Group G] [Finite G] [MulAction G X]

variable [FaithfulSMul G X]

/-- **The meromorphic functions on `X / G` are the invariant meromorphic functions on `X`**: descent. -/
theorem exists_descent (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : X => g • x)) {f : X → ℂ} (hf : ∀ p, MeroAt f p)
    (hG : ∀ (g : G) (p : X), (fun x => f (g • x)) =ᶠ[𝓝[≠] p] f) :
    letI := chartedSpace hhol
    ∃ F : orbitRel.Quotient G X → ℂ, (∀ q, MeroAt F q) ∧ ∀ p, F ∘ Quotient.mk (orbitRel G X) =ᶠ[𝓝[≠] p] f := by
  letI := chartedSpace hhol
  haveI : IsManifold 𝓘(ℂ) 1 (orbitRel.Quotient G X) := (isManifold_quotient hhol).of_le le_top
  have h1 : ∀ p, (fun q : orbitRel.Quotient G X => f q.out) ∘ Quotient.mk (orbitRel G X) =ᶠ[𝓝[≠] p] f := fun p => by
    filter_upwards [eventually_all.2 fun g => hG g p] with x hx
    obtain ⟨g, hg⟩ := orbitRel_apply.1 (Quotient.mk_out (s := orbitRel G X) x)
    exact (congrArg f hg).symm.trans (hx g)
  refine ⟨fun q => f q.out, fun q => ?_, h1⟩
  obtain ⟨p, rfl⟩ := Quotient.mk_surjective q
  exact meroAt_of_comp (mdifferentiable_mk hhol) (tendsto_mk p) (hf p) (h1 p)

end RiemannSurfaceQuotient
