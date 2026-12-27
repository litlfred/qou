/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsDescent
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.OrderAtMk
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.T2SpaceQuotient
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.PullbackOfMap
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunCoeOrdAt

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `exists_pullback`

Archimedean step: T3 `exists_pullback`
-/

open Filter Topology RiemannSurfaceField MulAction QOU.BringsSurface.QuotientRiemannSurface QOU.BringsSurface.QuotientProjection

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [T2Space X] [ConnectedSpace X] {G : Type*} [Group G] [Finite G] [MulAction G X]

variable [FaithfulSMul G X]

/-- **The field of the quotient.** The composition with the projection maps the meromorphic functions on `X / G` isomorphically to the
meromorphic functions on `X` that `G` leaves invariant, and multiplies the order at a point by a positive number. -/
theorem exists_pullback [CompactSpace X] (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : X => g • x)) :
    letI := chartedSpace hhol
    ∃ Θ : MeroFun (orbitRel.Quotient G X) →ₐ[ℂ] MeroFun X,
      (∀ f : X → ℂ, ∀ hf, MeroFun.ofMap f hf ∈ Set.range Θ ↔ ∀ (g : G) (p : X), (fun x => f (g • x)) =ᶠ[𝓝[≠] p] f) ∧
      ∀ p f, f ≠ 0 → Θ f ≠ 0 ∧ MeroFun.ordAt p (Θ f) = Nat.card (stabilizer G p) * MeroFun.ordAt (Quotient.mk (orbitRel G X) p) f := by
  letI := chartedSpace hhol
  haveI : IsManifold 𝓘(ℂ) 1 (orbitRel.Quotient G X) := (isManifold_quotient hhol).of_le le_top
  have hπ := mdifferentiable_mk hhol
  refine ⟨pullback hπ tendsto_mk, fun f hf => ⟨?_, fun h => ?_⟩, fun p f hf0 => ?_⟩
  · rintro ⟨F, hF⟩ g p
    obtain ⟨F, hF', rfl⟩ := F.exists_ofMap
    rw [pullback_ofMap, MeroFun.ofMap_eq] at hF
    have h1 : Tendsto (fun x => g • x) (𝓝[≠] p) (𝓝[≠] (g • p)) := tendsto_nhdsWithin_iff.2
      ⟨((hhol g).continuous.tendsto p).mono_left nhdsWithin_le_nhds, eventually_mem_nhdsWithin.mono fun x hx e => hx (MulAction.injective g e)⟩
    filter_upwards [hF p, h1.eventually (hF (g • p))] with x h2 h3
    rw [← h2, ← h3]
    exact congrArg F (Quotient.sound (orbitRel_apply.2 ⟨g, rfl⟩))
  · obtain ⟨F, hF, h1⟩ := exists_descent hhol hf h
    exact ⟨MeroFun.ofMap F hF, by rw [pullback_ofMap, MeroFun.ofMap_eq]; exact h1⟩
  · obtain ⟨F, hF, rfl⟩ := f.exists_ofMap
    have h2 := orderAt_mk hhol p (hF (Quotient.mk (orbitRel G X) p))
    haveI := t2Space_quotient hhol
    have h3 : pullback hπ tendsto_mk (MeroFun.ofMap F hF) ≠ 0 := fun h0 => hf0 ((map_eq_zero _).1 h0)
    refine ⟨h3, ?_⟩
    rw [pullback_ofMap] at h3 ⊢
    have h4 := MeroFun.coe_ordAt h3 p
    rw [h2, ← MeroFun.coe_ordAt hf0] at h4
    exact_mod_cast h4

end RiemannSurfaceQuotient
