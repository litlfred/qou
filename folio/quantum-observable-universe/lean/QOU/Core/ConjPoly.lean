import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Analysis.Complex.Basic

/-!
# Complex conjugation of polynomial coefficients

Moved out of `QOU.Transcendental.Zeta.HaberlandPairing` by the per-theorem strangler (names
and namespace unchanged): the map `P ↦ conjPoly P`, its degree bound and involutivity.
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

end QOU.Transcendental.Zeta.Haberland
