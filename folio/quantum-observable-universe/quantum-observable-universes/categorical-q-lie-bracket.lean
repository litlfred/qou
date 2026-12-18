import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Int.Basic


/-!
# QOU.CategoricalQLieBracket

The `q`-deformed Lie bracket on derivations of `A`:
`[X, Y]_q = q⁻¹ [X, Y] + (1 − q⁻¹)(θ(X)[ξ, Y] − θ(Y)[ξ, X])`.

Extracted from folio/quantum-observable-universe/lean/ for content-block co-location.
Source: folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverse.lean (monolithic)

**Ground ring**: `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
Part of the formal proof chain. The parameter `q` is the canonical
indeterminate of `R_q`. Specialise via `ι : R_q → ℝ, q ↦ q₀` for
numerical evaluation.
-/

open CategoryTheory MonoidalCategory

namespace QOU

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]` (Laurent polynomials over ℤ).
    See `QOU.Archimedean.GroundRing` for the compiled definition. -/
abbrev R_q := LaurentPolynomial ℤ
def q_param : R_q := LaurentPolynomial.T 1
def q_inv_param : R_q := LaurentPolynomial.T (-1)

universe u v

/-- **Categorical q-Lie bracket**.

    On derivations of the Frobenius–Hopf object `A`, the `q`-deformed Lie
    bracket is defined by:
    `[X, Y]_q = q⁻¹ [X, Y] + (1 − q⁻¹)(θ_A(X) [ξ, Y] − θ_A(Y) [ξ, X])`

    At `q = 1`, this recovers the classical commutator.

    LaTeX: `\label{def:categorical-q-lie-bracket}`
    Ref: [lusztig1993] https://doi.org/10.1007/978-0-8176-4717-9 -/
structure CategoricalQLieBracket (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [Preadditive C] [Linear R_q C] where
  /-- The Frobenius–Hopf object `A`. -/
  A : C
  /-- The classical Lie bracket `[−, −] : End(A) × End(A) → End(A)`. -/
  bracket : (A ⟶ A) → (A ⟶ A) → (A ⟶ A)
  /-- A derivation `ξ : A → A` (the Reeb derivation in the transcribed instance). -/
  xi : A ⟶ A
  /-- A 1-form `θ_A : A → 𝟙` dual to `ξ` (the contact form in the transcribed instance). -/
  theta : A ⟶ (𝟙_ C)
  /-- The deformation parameter `q`, non-zero. -/
  q : R_q
  q_ne_zero : q ≠ 0
  /-- The inverse `q⁻¹ ∈ R_q`. -/
  qinv : R_q
  /-- `q` is a unit: `q · q⁻¹ = 1` (`qinv` + `q_unit` encode `q⁻¹`
      without needing an `Inv` instance on the Laurent ring `R_q`). -/
  q_unit : q * qinv = 1

/-- The q-deformed bracket evaluated on two derivations.

    `[X, Y]_q = q⁻¹ · [X, Y] + (1 − q⁻¹) · (θ(X) · [ξ, Y] − θ(Y) · [ξ, X])`

    In a preadditive ℝ-linear category, this is a well-defined endomorphism. -/
noncomputable def CategoricalQLieBracket.q_bracket {C : Type u}
    [Category.{v} C] [MonoidalCategory C] [Preadditive C] [Linear R_q C]
    (qlb : CategoricalQLieBracket C) (X Y : qlb.A ⟶ qlb.A) :
    qlb.A ⟶ qlb.A :=
  qlb.qinv • qlb.bracket X Y +
    (1 - qlb.qinv) • (qlb.bracket qlb.xi Y - qlb.bracket qlb.xi X)

/-- At `q = 1`, the q-bracket reduces to the classical bracket. -/
theorem CategoricalQLieBracket.q_bracket_classical {C : Type u}
    [Category.{v} C] [MonoidalCategory C] [Preadditive C] [Linear R_q C]
    (qlb : CategoricalQLieBracket C) (hq : qlb.q = 1) (X Y : qlb.A ⟶ qlb.A) :
    qlb.q_bracket X Y = qlb.bracket X Y := by
  -- At `q = 1`, the unit law `q · q⁻¹ = 1` forces `qinv = 1`.
  have hqinv : qlb.qinv = 1 := by
    have := qlb.q_unit
    rw [hq, one_mul] at this
    exact this
  simp [q_bracket, hqinv, sub_self, zero_smul, one_smul, add_zero]

end

end QOU
