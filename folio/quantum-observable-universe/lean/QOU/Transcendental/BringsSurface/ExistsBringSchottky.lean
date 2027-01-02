/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.ExistsBringRiemannMatrix

/-!
# The Schottky relation and Bring's curve (Riera–Rodríguez, Theorem 3)

Archimedean step: T3 `exists_bring_schottky`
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

/-- **The Schottky relation on Bring's half-plane** is an equation `√r₁ = √r₂ + √r₃` between
products of theta constants of `τ` and `5τ`. It is not an identity, and it holds exactly at the
periods of Bring's curve: at the images under `Γ₀(5)` of the number `τ₀` for which `ℤ⁴ + τ₀ P ℤ⁴` is
the lattice of the integrals of a basis of the holomorphic forms along the closed paths.

Cited result: pjm-v154-n1-p09-s#theorem:3 -/
theorem exists_bring_schottky (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    ∃ (ω : Module.Basis (Fin 4) ℂ (holomorphicForms X)) (τ₀ : ℂ), 0 < τ₀.im ∧
      (∀ (x : X.X) (v : Fin 4 → ℂ), (∃ γ : Path x x, ∀ c, HasIntegral (ω c).1 γ (v c)) ↔
        v ∈ jacLattice (k := 3) τ₀ bringSigns) ∧
      (∃ τ : ℂ, 0 < τ.im ∧
        norm3 (prodP ![0, 0, 0, 0] 0 τ) (prodP ![0, 0, 0, 1] 0 τ) (prodP ![0, 0, 0, 0] 1 τ) ≠ 0) ∧
      ∀ τ : ℂ, 0 < τ.im →
        ((∃ x y z : ℂ, x ^ 2 = prodP ![0, 0, 0, 0] 0 τ ∧ y ^ 2 = prodP ![0, 0, 0, 1] 0 τ ∧
          z ^ 2 = prodP ![0, 0, 0, 0] 1 τ ∧ x = y + z) ↔
        ∃ a b c d : ℤ, a * d - 5 * b * c = 1 ∧ τ * (5 * c * τ₀ + d) = a * τ₀ + b) := by
  obtain ⟨-, -, -, -, ω, τ₀, -, -, h1, h2, h3, -, h4⟩ := exists_bring_period_matrix X hX
  obtain ⟨_, t1, t2, t3, t4⟩ := MathlibExt.BringSchottkyZeros.schottky_zeros
  refine ⟨ω, τ₀, h1, h4, MathlibExt.BringSchottkyZeros.schottky_ne, fun τ hτ =>
    (t4 τ hτ).trans ((gamma_iff t1 t2 t3 hτ).trans (gamma_iff h1 h2 h3 hτ).symm)⟩

end RiemannSurfaceField
