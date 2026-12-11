import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic
import QOU.Electromagnetism.DiscreteAmpere
import Mathlib.LinearAlgebra.BilinearForm.Properties


/-!
# QOU.Core.variational_equations — Three variational equations

The proved content of `prop:variational-equations`: the abelian finite gauge
equation (discrete Ampère, from the first variation of the abelian gauge action)
and the transport equation `D_∇ ψ = 0` (from a non-degenerate pairing). The
Einstein and non-abelian Yang–Mills readings are
`conj:variational-einstein-yang-mills`; the structures below only record their
shape and prove nothing about them.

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

/-- **Variational equations**: the three Euler–Lagrange equations
    from the unified categorical action S_q. -/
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
  /-- The aether parameter q. (Positivity `0 < q` is archimedean and
      not meaningful over `R_q`; it is imposed after the
      aether→archimedean specialisation `R_q → ℝ`.) -/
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

/-- All three equations emerge from a single variational principle. -/
-- Ref: [leitner2026] §1
structure UnifiedAction where
  /-- The aether parameter. (Positivity `0 < q` is archimedean and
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
theorem transport_of_variation {K M : Type*} [Field K] [AddCommGroup M] [Module K M]
    (B : LinearMap.BilinForm K M) (hB : B.Nondegenerate) (Dψ : M)
    (h : ∀ δ : M, B Dψ δ = 0) : Dψ = 0 :=
  hB Dψ h

/-- **`prop:variational-equations` (narrowed to the abelian finite case).**
Item 1 (gauge, abelian, finite): on a cochain complex with coboundary `d₁`, the
abelian gauge action `S(A) = ⟨d₁A, d₁A⟩ − 2⟨A, J⟩` satisfies
`S(A + t a) = S(A) + 2t⟨d₁ᵀd₁A − J, a⟩ + t²⟨d₁a, d₁a⟩`, so its first variation in
direction `a` is `2⟨d₁ᵀd₁A − J, a⟩`, and that vanishes in every direction iff
`d₁ᵀ d₁ A = J` (Ampère). Item 2 (matter): vanishing first variation
`δ ↦ ⟨D_∇ψ, δ⟩` under a non-degenerate pairing gives `D_∇ψ = 0`. The gravity
reading and the non-abelian categorical gauge reading are
`conj:variational-einstein-yang-mills`, not proved here. -/
theorem variational_equations {K : Type*} [Field K] {E F : Type*} [Fintype E] [Fintype F]
    [DecidableEq E] (d1 : Matrix F E K) (J A : E → K)
    {M : Type*} [AddCommGroup M] [Module K M] (B : LinearMap.BilinForm K M)
    (hB : B.Nondegenerate) (Dψ : M) :
    ((∀ (a : E → K) (t : K),
        QOU.Electromagnetism.DiscreteAmpere.gaugeAction d1 J (A + t • a) =
          QOU.Electromagnetism.DiscreteAmpere.gaugeAction d1 J A
            + 2 * t * ((d1.transpose.mulVec (d1.mulVec A) - J) ⬝ᵥ a)
            + t ^ 2 * ((d1.mulVec a) ⬝ᵥ (d1.mulVec a))) ∧
      ((∀ a : E → K, (d1.transpose.mulVec (d1.mulVec A) - J) ⬝ᵥ a = 0) ↔
        d1.transpose.mulVec (d1.mulVec A) = J)) ∧
      ((∀ δ : M, B Dψ δ = 0) → Dψ = 0) :=
  ⟨⟨fun a t => QOU.Electromagnetism.DiscreteAmpere.gaugeAction_expand d1 J A a t,
    QOU.Electromagnetism.DiscreteAmpere.ampere_euler_lagrange d1 J A⟩,
    transport_of_variation B hB Dψ⟩

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/variational-equations.ts
end QOU.VariationalEquations
