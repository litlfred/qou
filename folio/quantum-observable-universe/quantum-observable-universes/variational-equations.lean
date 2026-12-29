import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import QOU.Electromagnetism.DiscreteAmpere
import Mathlib.LinearAlgebra.BilinearForm.Properties


/-!
# QOU.Core.variational_equations — Variational equations of the action

The theorem `QOU.VariationalEquations.variational_equations` derives two equations from the action:

1. Matter: `D_∇ ψ = 0` (transport), from the variation of `ψ*`.
2. Gauge, abelian and on a finite cochain complex: `d₁ᵀ d₁ A = J` (discrete Ampère law), from the
   variation of the potential.

The gravity equation is not derived here. The structures `GravitationalEquation`, `GaugeEquation`,
`MatterEquation` and `UnifiedAction` only record data for three equations; they prove nothing about
an action.

LaTeX label: `prop:variational-equations`

## References

- [leitner2026] §1-quantum-observable-universe/variational-equations

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

namespace QOU

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. -/
abbrev R_q := LaurentPolynomial ℤ

/-- The canonical indeterminate `q` of `R_q`. -/
def q_param : R_q := LaurentPolynomial.T 1

/-- The inverse indeterminate `q⁻¹` of `R_q`. -/
def q_inv_param : R_q := LaurentPolynomial.T (-1)

/-- Labels for the three kinds of equation. They carry no derivation from an action. -/
-- Ref: [leitner2026] §1
inductive VariationalEquationType
  | gravity    -- Einstein field equation
  | gauge      -- Yang–Mills equation
  | matter     -- Transport/Dirac equation

/-- **Variational equation data**: each equation relates a
    left-hand side (kinematic) to a right-hand side (source). -/
-- Ref: [leitner2026] §1
structure VariationalEquation where
  /-- The type of variational equation. -/
  eqType : VariationalEquationType
  /-- The substrate parameter q. (Positivity `0 < q` is archimedean and
      not meaningful over `R_q`; it is imposed after the
      substrate→archimedean specialisation `R_q → ℝ`.) -/
  q : R_q
  /-- The kinematic side (LHS). -/
  kinematic : R_q
  /-- The source side (RHS). -/
  source : R_q
  /-- The equation holds: LHS = RHS. -/
  equation : kinematic = source

/-- **The gravitational equation**: Einstein's equation with
    q-deformed stress-energy tensor. -/
-- Ref: [leitner2026] §1
structure GravitationalEquation extends VariationalEquation where
  /-- The Ricci curvature scalar. -/
  ricciScalar : R_q
  /-- The stress-energy trace. -/
  stressEnergyTrace : R_q
  /-- This is a gravity equation. -/
  is_gravity : eqType = .gravity

/-- **The gauge equation**: Yang–Mills with q-deformed nonlinear term. -/
-- Ref: [leitner2026] §1
structure GaugeEquation extends VariationalEquation where
  /-- The covariant divergence of the curvature. -/
  covDiv : R_q
  /-- A correction term; zero in the degree-consistent statement `d_∇ ⋆_q F = ⋆_q J`. -/
  qCorrection : R_q
  /-- This is a gauge equation. -/
  is_gauge : eqType = .gauge

/-- **The matter equation**: parallel transport D_∇ ψ = 0. -/
-- Ref: [leitner2026] §1
structure MatterEquation extends VariationalEquation where
  /-- The matter field norm. -/
  fieldNorm : R_q
  /-- Source vanishes: the matter equation is D_∇ ψ = 0. -/
  source_zero : source = 0
  /-- This is a matter equation. -/
  is_matter : eqType = .matter

/-- The matter equation is purely kinematic (zero source). -/
-- Ref: [leitner2026] §1
theorem matter_eq_zero_source (m : MatterEquation) :
    m.kinematic = 0 := by
  rw [m.equation, m.source_zero]

/-- Data for a gravity, a gauge and a matter equation with the same parameter `q`. This is a record;
    it does not say that the three equations follow from one action. In this file the matter equation
    and the abelian gauge equation are derived (`variational_equations`), and the gravity equation is
    not. -/
-- Ref: [leitner2026] §1
structure UnifiedAction where
  /-- The substrate parameter. (Positivity `0 < q` is archimedean and
      not meaningful over `R_q`; imposed after `R_q → ℝ`.) -/
  q : R_q
  /-- The three equations. -/
  gravity : GravitationalEquation
  gauge : GaugeEquation
  matter : MatterEquation
  /-- All share the same q. -/
  shared_q : gravity.q = q ∧ gauge.q = q ∧ matter.q = q

end

end QOU

namespace QOU.VariationalEquations

/-- **Item (3), the transport equation.** If the first variation
`δ ↦ ⟨D_∇ψ, δ⟩` of the matter term vanishes in every direction and the
pairing is non-degenerate, then `D_∇ψ = 0`. -/
theorem transport_of_variation {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M]
    (B : LinearMap.BilinForm K M) (hB : B.Nondegenerate) (Dψ : M)
    (h : ∀ δ : M, B Dψ δ = 0) : Dψ = 0 :=
  hB.1 Dψ h

/-- **First variation of the matter term.** The matter term `ψ* ↦ ⟨D_∇ψ, ψ*⟩` is linear in
`ψ*`, so its change under `ψ* ↦ ψ* + δ` is `⟨D_∇ψ, δ⟩`; if that change is zero for every `δ`
and the pairing is non-degenerate, then `D_∇ψ = 0`. -/
theorem transport_of_first_variation {K M : Type*} [CommRing K] [AddCommGroup M] [Module K M]
    (B : LinearMap.BilinForm K M) (hB : B.Nondegenerate) (Dψ ψs : M)
    (h : ∀ δ : M, B Dψ (ψs + δ) - B Dψ ψs = 0) : Dψ = 0 :=
  transport_of_variation B hB Dψ (fun δ => by
    have := h δ
    rwa [map_add, add_sub_cancel_left] at this)

open QOU.Electromagnetism.DiscreteAmpere in
/-- **The variational equations, every item, over a commutative ring `K`.**

1. `A` is a `K`-algebra with a functional `φ = ∫_A` and an additive map `star` such that `(x, y) ↦ φ(x* y)` is non-degenerate. The
   action is `S(∇, ψ, p) = Sg ∇ + φ(p · D ∇ ψ)`, where `p` stands for `ψ*` and is varied independently. The change under
   `ψ* ↦ ψ* + (δψ)*` is exactly `φ((δψ)* · D ∇ ψ)`, and it is `0` for every `δψ` exactly when `D ∇ ψ = 0`.
2. On a finite cochain complex, `S(A) = ‖d₁ A‖² - 2⟨A, J⟩` has the displayed expansion along `A + t a`. The pairing in the
   coefficient of `2t` is `0` for every `a` exactly when `d₁ᵀ d₁ A = J`. If `2` is not a zero divisor, the same holds for the
   coefficient of `t`. -/
theorem variational_equations {K : Type*} [CommRing K]
    {A Conn : Type*} [Ring A] [Algebra K A] (φ : A →ₗ[K] K) (star : A →+ A)
    (hφ : ∀ y : A, (∀ x : A, φ (star x * y) = 0) → y = 0) (D : Conn → A → A) (Sg : Conn → K)
    {E F : Type*} [Fintype E] [Fintype F] [DecidableEq E] (d1 : Matrix F E K) (J : E → K) :
    (∀ (nabla : Conn) (ψ p δψ : A),
      (Sg nabla + φ ((p + star δψ) * D nabla ψ)) - (Sg nabla + φ (p * D nabla ψ)) = φ (star δψ * D nabla ψ)) ∧
    (∀ (nabla : Conn) (ψ p : A),
      (∀ δψ, Sg nabla + φ ((p + star δψ) * D nabla ψ) = Sg nabla + φ (p * D nabla ψ)) ↔ D nabla ψ = 0) ∧
    (∀ (a P : E → K) (t : K), gaugeAction d1 J (P + t • a) =
      gaugeAction d1 J P + 2 * t * ((d1.transpose.mulVec (d1.mulVec P) - J) ⬝ᵥ a)
        + t ^ 2 * ((d1.mulVec a) ⬝ᵥ (d1.mulVec a))) ∧
    (∀ P : E → K, (∀ a : E → K, (d1.transpose.mulVec (d1.mulVec P) - J) ⬝ᵥ a = 0) ↔
      d1.transpose.mulVec (d1.mulVec P) = J) ∧
    ((∀ x : K, 2 * x = 0 → x = 0) → ∀ P : E → K,
      (∀ a : E → K, 2 * ((d1.transpose.mulVec (d1.mulVec P) - J) ⬝ᵥ a) = 0) ↔ d1.transpose.mulVec (d1.mulVec P) = J) := by
  have h1 : ∀ (nabla : Conn) (ψ p δψ : A),
      (Sg nabla + φ ((p + star δψ) * D nabla ψ)) - (Sg nabla + φ (p * D nabla ψ)) = φ (star δψ * D nabla ψ) :=
    fun nabla ψ p δψ => by rw [add_mul, map_add]; ring
  refine ⟨h1, fun nabla ψ p => ⟨fun h => hφ _ fun x => ?_, fun h δψ => ?_⟩, fun a P t => gaugeAction_expand d1 J P a t,
    fun P => ampere_euler_lagrange d1 J P, fun h2 P => ⟨fun h => ?_, fun h a => ?_⟩⟩
  · rw [← h1 nabla ψ p x, h x, sub_self]
  · rw [h, mul_zero, mul_zero]
  · exact (ampere_euler_lagrange d1 J P).1 fun a => h2 _ (h a)
  · rw [(ampere_euler_lagrange d1 J P).2 h a, mul_zero]

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/variational-equations.ts
end QOU.VariationalEquations
