import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Analysis.Complex.Basic
import MathlibExt.PeriodPolynomialPairing

/-!
# Complex conjugation of polynomial coefficients

Moved out of `QOU.Transcendental.Zeta.HaberlandPairing` by the per-theorem strangler (names
and namespace unchanged): the map `P ↦ conjPoly P`, its degree bound and involutivity, its compatibility with
evaluation and with the action of `S`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland

open Complex ComplexConjugate Polynomial

/-- Complex conjugation of the coefficients. -/
noncomputable def conjPoly (P : ℂ[X]) : ℂ[X] := P.map (starRingEnd ℂ)

lemma natDegree_conjPoly_le {P : ℂ[X]} {w : ℕ} (h : P.natDegree ≤ w) :
    (conjPoly P).natDegree ≤ w :=
  (natDegree_map_le).trans h

@[simp] lemma conjPoly_conjPoly (P : ℂ[X]) : conjPoly (conjPoly P) = P := by
  simp [conjPoly, Polynomial.map_map]

/-- Conjugation commutes with evaluation. -/
lemma conj_eval (P : ℂ[X]) (z : ℂ) : conj (P.eval z) = (conjPoly P).eval (conj z) := by
  rw [conjPoly, eval_map, eval₂_hom]

/-- Conjugation commutes with the action of `S`. -/
lemma slashS_conjPoly (w : ℕ) (P : ℂ[X]) :
    PeriodPolynomial.slashS w (conjPoly P) = conjPoly (PeriodPolynomial.slashS w P) := by
  simp [PeriodPolynomial.slashS, conjPoly, Polynomial.map_sum]

end QOU.Transcendental.Zeta.Haberland
