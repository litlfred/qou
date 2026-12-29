/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsProjection
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.ExistsIsCanonicalQuotient
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.FixesIff

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `exists_quotient_surface`

Archimedean step: T3 `exists_quotient_surface`
-/

set_option synthInstance.maxHeartbeats 400000

open Filter Topology RiemannSurfaceField MulAction RiemannRoch Polynomial
open QOU.BringsSurface.ReyesCaroccaWeierstrass

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

/-- **The quotient of a compact Riemann surface by a finite group, with its genus.** Let the functions on `X` be a finite separable
extension of `ℂ(x)`, let `pt` identify the points of `X` with the points of that field, and let `Ψ` be the action of the biholomorphic maps
on the functions. Then the quotient `Y` of `exists_projection`, which exists for every compact Riemann surface, has these properties:
its functions are the functions on `X` that `H` leaves invariant under `Ψ`, and its genus is the number `g'` of `IsQuotientGenus`, that is,
the formula of Riemann and Roch holds on `Y` with `g'`. -/
theorem exists_quotient_surface (X : CompactRiemannSurface) [Algebra ℂ[X] (MeroFun X.X)]
    [Algebra (RatFunc ℂ) (MeroFun X.X)] [IsScalarTower ℂ[X] (RatFunc ℂ) (MeroFun X.X)] [IsScalarTower ℂ ℂ[X] (MeroFun X.X)]
    [IsScalarTower ℂ (RatFunc ℂ) (MeroFun X.X)] [FiniteDimensional (RatFunc ℂ) (MeroFun X.X)]
    [Algebra.IsSeparable (RatFunc ℂ) (MeroFun X.X)]
    {pt : X.X ≃ curvePoints ℂ (MeroFun X.X)} (hpt : ∀ p, (pt p).1 = MeroFun.ordAt p)
    {Ψ : biholo X.X ≃* (MeroFun X.X ≃ₐ[ℂ] MeroFun X.X)} (hΨ : ∀ φ p, pt (φ • p) = Ψ φ • pt p)
    (H : Subgroup (biholo X.X)) [Finite H] {g' : ℕ} (hq : IsQuotientGenus ℂ (H.map Ψ.toMonoidHom) (genus ℂ (MeroFun X.X)) g') :
    ∃ (Y : CompactRiemannSurface) (π : X.X → Y.X) (Θ : MeroFun Y.X →ₐ[ℂ] MeroFun X.X),
      MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π ∧ Function.Surjective π ∧ (∀ p p', π p = π p' ↔ p ∈ orbit H p') ∧
      (∀ f, f ∈ Set.range Θ ↔ ∀ φ ∈ H, Ψ φ f = f) ∧
      (∀ p f, f ≠ 0 → MeroFun.ordAt p (Θ f) = Nat.card (stabilizer H p) * MeroFun.ordAt (π p) f) ∧
      ∃ W : Y.X →₀ ℤ, IsCanonical g' W := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨Y, π, Θ, h1, h2, h3, h4, h5⟩ := exists_projection X H
  have hord : ∀ (φ : biholo X.X) p f, MeroFun.ordAt (φ • p) (Ψ φ f) = MeroFun.ordAt p f := fun φ p f => by
    rw [← hpt, ← hpt, hΨ, RiemannRoch.smul_apply, AlgEquiv.symm_apply_apply]
  have h6 : ∀ f, f ∈ Set.range Θ ↔ ∀ φ ∈ H, Ψ φ f = f := fun f =>
    (h4 f).trans (forall₂_congr fun φ _ => (fixes_iff φ (Ψ φ) (hord φ) f).symm)
  exact ⟨Y, π, Θ, h1, h2, h3, h6, h5, exists_isCanonical_quotient hpt hΨ hq h2 h3 Θ h6 h5⟩

end RiemannSurfaceQuotient
