import QOU.Core.ConjectureCutForms
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# QOU.Core.MonomialAlgebraicCut — "this Laurent monomial in cuts is algebraic", on cuts

Bean `qou-tnz2`; owner rulings 2026-12-04 (21:01Z conjectures on cuts; 21:56Z
algebraic relations as solutions of polynomial equations). Family: Gamma
(Rohrlich–Lang) and Periods.

For a tuple of cuts `c` (e.g. `π, Γ(a₁), …, Γ(aₖ)`) and integer exponents `f`,
the Laurent monomial `x = ∏ cⱼ^{fⱼ}` is `A/B` with `A = ∏ cⱼ^{fⱼ⁺}`,
`B = ∏ cⱼ^{fⱼ⁻}`. "`x` is algebraic" is "`P(A/B) = 0` for some nonzero
`P ∈ ℚ[X]`", i.e. the homogenised polynomial `Σᵢ pᵢ AⁱB^{d−i}` vanishes. On cuts
this is `MonomialAlgebraicCut f c`: for some nonzero `P` the homogenised
polynomial is **not** apart from `0` at `c`. No division, no `ℝ`.

The realisation (`Realisation/MonomialAlgebraicRealisation.lean`) proves it is
`IsAlgebraic ℚ (∏ xⱼ^{fⱼ})` when the real points are nonzero.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.MonomialAlgebraicCut

open QOU.Core.LawvereCut QOU.Core.ConjectureCutForms

variable {n : ℕ}

/-- Positive part of an exponent. -/
def pos (f : Fin n → ℤ) (j : Fin n) : ℕ := (f j).toNat

/-- Negative part of an exponent. -/
def neg (f : Fin n → ℤ) (j : Fin n) : ℕ := (-f j).toNat

/-- The homogenised polynomial `Σᵢ pᵢ AⁱB^{d−i}`, `d = deg P`. -/
noncomputable def homog (f : Fin n → ℤ) (P : Polynomial ℚ) : MvPolynomial (Fin n) ℚ :=
  ∑ i ∈ Finset.range (P.natDegree + 1), MvPolynomial.C (P.coeff i) *
    ∏ j, MvPolynomial.X j ^ (i * pos f j + (P.natDegree - i) * neg f j)

/-- **The Laurent monomial `∏ cⱼ^{fⱼ}` is algebraic, on cuts.** -/
def MonomialAlgebraicCut (f : Fin n → ℤ) (c : Fin n → Cut ℚ) : Prop :=
  ∃ P : Polynomial ℚ, P ≠ 0 ∧ ¬ PolyApart (homog f P) c

end QOU.Core.MonomialAlgebraicCut
