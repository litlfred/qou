/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.ExistsBringPeriodMatrix

/-!
# The Riemann matrices of Bring's curve (Riera–Rodríguez, Theorem 1)

Archimedean step: T3 `exists_bring_riemann_matrix`
-/

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 400000

open Finset

open scoped Manifold ComplexOrder

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.ChamberTable QOU.Core.AngledGluing MathlibExt.FormPrimitive

open MathlibExt.ModularInvariantOrbits BringPolarizationForm BringJacobianIsogeny
    BringJacobianProduct

open SiegelUpperHalfSpace BringSiegelFixedLine BringLineStabilizer MathlibExt.BringPeriodStabilizer

open BringSchottkyRelation (norm3)

open MathlibExt.BringSchottkyZeros (prodP)

open MathlibExt.SingularModuli (jInv)

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- **Riera–Rodríguez, Theorem 1, for the curve.** The period matrix `τ₀ P` of Bring's curve is in
Bring's half-plane. Let `τ₁ P` be a Riemann matrix of the curve, that is, the image of `τ₀ P` under
a change `N` of the symplectic basis. Then `τ₁` has the same values of `j`, and each element of
`Sp(8, ℤ)` that maps `τ₁ P` into the half-plane is in `S₅ · Γ₀(5)` and stabilizes the half-plane.
The half-plane and its stabilizer are `mem_halfPlane_iff` and `stabilizer_iff`.

Cited result: pjm-v154-n1-p09-s#theorem:1 -/
theorem exists_bring_riemann_matrix (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    ∃ (K : ChamberTriangulation X.X) (o : Bool) (A B : Fin 4 → (sides o).Curve)
      (ω : Module.Basis (Fin 4) ℂ (holomorphicForms X)) (τ₀ : ℂ),
      K.IsClockwise o ∧ Sides.IsSymplecticBasis ℤ A B ∧
      (∀ c k, HasIntegral (ω c).1 (K.path (A k)) (if c = k then 1 else 0) ∧
        HasIntegral (ω c).1 (K.path (B k)) ((τ₀ • polEnd) (Pi.single c 1) k)) ∧
      τ₀ • polEnd ∈ halfPlane Complex.I ∧
      ∀ (N : Blocks E) (τ₁ : ℂ), IsSymplecticFor stdS N → 0 < τ₁.im →
        act (bc N) (τ₀ • polEnd) = τ₁ • (polEnd : Module.End ℂ (Fin 4 → ℂ)) →
        jInv τ₁ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ₁) = -25 / 2 ∧
        ∀ M : Blocks E, IsSymplecticFor stdS M → act (bc M) (τ₁ • polEnd) ∈ halfPlane Complex.I →
          (∃ (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ), a * d - 5 * b * c = 1 ∧ M = sE σ *
              gE a b c d) ∧
            ∀ Z ∈ halfPlane Complex.I, act (bc M) Z ∈ halfPlane Complex.I := by
  obtain ⟨K, o, A, B, ω, τ, h0, hs, h1, h2, h3, h4, -⟩ := exists_bring_period_matrix X hX
  exact ⟨K, o, A, B, ω, τ, h0, hs, h4, smul_polEnd_mem_halfPlane_iff.2 h1,
    fun N τ₁ hN h5 e => riemann_matrix_values h1 h2 h3 hN e h5⟩

end RiemannSurfaceField
