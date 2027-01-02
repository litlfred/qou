/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringPolarizationForm
import QOU.Transcendental.BringsSurface.BringForms.JInvRatio
import QOU.Transcendental.BringsSurface.BringForms.NormalizedForms
import QOU.Transcendental.BringsSurface.BringOrientation.Clockwise
import QOU.Transcendental.BringsSurface.BringPeriods.PeriodLattice
import QOU.Transcendental.MathlibExt.BringPeriodOrbit
import QOU.Transcendental.MathlibExt.BringSchottkyZeros

/-!
# The period matrix of Bring's curve (Riera–Rodríguez, Theorem 2)

Archimedean step: T3 `exists_bring_period_matrix`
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

/-- **The period matrix of Bring's curve** is `τ P`, with `P = 5 - e eᵀ`, `e = (1, -1, -1, 1)`
(`polEnd`), and `j(τ) = -5 · 29³ / 2⁵`, `j(5τ) = -25/2`. The triangles `K` have the orientation of
the complex curve, the curves `A, B` are a symplectic basis, the forms `ω` are normalized on `A`,
and the integrals of `ω` along all closed paths through a point are the lattice `ℤ⁴ + τ P ℤ⁴`. The
two values of `j` determine `τ` modulo `Γ₀(5)` by `BringPeriodUnique.period_unique`.

Cited result: pjm-v154-n1-p09-s#theorem:2 (corrected: the source prints the two values of `j` in the
opposite order) -/
theorem exists_bring_period_matrix (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    ∃ (K : ChamberTriangulation X.X) (o : Bool) (A B : Fin 4 → (sides o).Curve)
      (ω : Module.Basis (Fin 4) ℂ (holomorphicForms X)) (τ : ℂ),
      K.IsClockwise o ∧ Sides.IsSymplecticBasis ℤ A B ∧ 0 < τ.im ∧
      jInv τ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ) = -25 / 2 ∧
      (∀ c k, HasIntegral (ω c).1 (K.path (A k)) (if c = k then 1 else 0) ∧
        HasIntegral (ω c).1 (K.path (B k)) ((τ • polEnd) (Pi.single c 1) k)) ∧
      ∀ (x : X.X) (v : Fin 4 → ℂ), (∃ γ : Path x x, ∀ c, HasIntegral (ω c).1 γ (v c)) ↔
        v ∈ jacLattice (k := 3) τ bringSigns := by
  obtain ⟨S⟩ := nonempty_bringSetup X hX
  obtain ⟨-, -, -, -, -, -, hfin, -⟩ := bring_forms_representation X hX
  obtain ⟨T, hT, hS0⟩ := S.exists_excluded
  obtain ⟨_, _, _, l, _, h4, u, hu, -⟩ := exists_elliptic_B S.emb S.res S.curve (S.hol _) hT hS0
  obtain ⟨I⟩ := S.nonempty_chamberIntegrals h4.isDiscreteGroup hu
  obtain ⟨hβ, o, τ, hτ, h1, h2, h3⟩ := I.jInv_ratio
  refine ⟨S.triangulation, o, fun k => (loop o false k).withSign (reversed k),
    fun k => (loop o true k).withSign (reversed k),
    S.normBasis hfin hβ, τ,
    I.isClockwise (by rw [← hτ]; exact h1), (isSymplecticBasis_loop o).signs reversed, h1, h2, h3,
    fun c k => ?_, fun x v => ?_⟩
  swap
  · simp only [S.normBasis_apply hfin hβ]
    exact SetLike.ext_iff.1 (I.periodSubgroup_eq h4.isDiscreteGroup hu hβ hτ h1 x) v
  rw [S.normBasis_apply hfin hβ]
  constructor
  · have h := I.hasIntegral_loop (normCoeff I.β⁻¹ c) (reversed k) o false k
    rw [if_neg Bool.false_ne_true, normCoeff_sub (mul_inv_cancel₀ hβ) c k] at h
    exact h
  · have h := I.hasIntegral_loop (normCoeff I.β⁻¹ c) (reversed k) o true k
    rw [if_pos rfl, mul_assoc, normCoeff_sum _ _ _ c k, ← div_eq_mul_inv] at h
    convert h using 1
    rw [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, hτ]

end RiemannSurfaceField
