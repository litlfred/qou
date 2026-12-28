import QOU.QuantumGroup.HaarConsecutiveDegrees

set_option autoImplicit false

/-!
# "One strand per cycle" of Bring's surface does not give the indices 9 and 10

The Haar form of the coupling (`HaarConsecutiveDegrees`) needs coefficients of degrees 8 and 9. The
first homology of Bring's surface has rank 8. The rule "one strand for each cycle" gives the same
number, eight, to each of the two genus-4 knots. `eight_strands_each` shows that the two Haar
weights then multiply to `1/[9]²`, not to `q⁻¹/([9][10])`.

That eight such cycles cannot be chosen symmetrically either is
`MathlibExt.BringCycleBasis.no_signed_basis_h1`.
-/

namespace QOU.BringsSurface.OneStrandPerCycle

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.QuantumPlaneCoactionSpectrum QOU.QuantumGroup.QuantumPlaneSchurOrthogonality
open QOU.QuantumGroup.QuantumPlaneSchurPairing QOU.QuantumGroup.HaarConsecutiveDegrees

/-- **Eight strands for both knots give `1/[9]²`.** -/
theorem eight_strands_each {R : Type*} [CommRing R] (q : Rˣ) {h : OqSU2 R q → R}
    (hh : IsInvariant q h) (hmom : ∀ m, qSqNum q m * h (zetaB q ^ m) = (-(q : R)) ^ m)
    (hu : IsUnit (qsqFact q 8)) (hs : IsUnit (symFact q 8)) :
    sym (q : R) ((q⁻¹ : Rˣ) : R) 9 ^ 2 *
      (h (δ q ^ 8 * α q ^ 8) * h (α q ^ 8 * δ q ^ 8)) = 1 := by
  have a := haar_backward q hh hmom hu hs
  have b := haar_forward q hh hmom hu
  calc _ = (sym (q : R) ((q⁻¹ : Rˣ) : R) (8 + 1) * h (δ q ^ 8 * α q ^ 8)) *
        (sym (q : R) ((q⁻¹ : Rˣ) : R) (8 + 1) * h (α q ^ 8 * δ q ^ 8)) := by ring
    _ = 1 := by rw [a, b, pow_mul_qi_pow]

end QOU.BringsSurface.OneStrandPerCycle
