import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Group.Hom.Defs

/-!
# A covariant insertion with no off-diagonal entry has no `M`-term

Setting of `NucleonQEDCovariance`: on the proton-type `(2,1)` and neutron-type `(1,2)` weight
spaces of `(C²)^{⊗3}`, an insertion commutes with both crossing generators iff it is
`a • 1 + b • M` (`commutant_A_iff`, `commutant_B_iff`), and the `(1,2)` entry of `M` is `1`
(`M` is defined entry by entry there).

This file states the consequence in an arbitrary ring `A`, so that no basis is fixed:

* scalars enter through a ring hom `ι : R →+* A`;
* the off-diagonal coordinate is an additive map `e : A →+ R` that is `R`-linear on the left
  (`e (ι r * x) = r * e x`), kills scalars (`e (ι r) = 0`) and has `e M = 1`.

On the weight spaces `A` is the 3 × 3 matrices, `ι r = r • 1`, and `e` reads the `(1,2)` entry,
which is the amplitude that moves the odd flavour from position 3 to position 2.

* `Mcoeff_eq_offdiag`: the `M`-coefficient of `ι a + ι b * M` is its off-diagonal coordinate.
* `scalar_of_offdiag_zero`: a covariant insertion whose off-diagonal coordinate vanishes is the
  scalar `ι a`.

Every polynomial in the position charges `Q₁, Q₂, Q₃` is diagonal, so its off-diagonal
coordinate vanishes. With `commutant_A_iff`, a covariant charge-only insertion of any body order
(pairwise, `Q₁Q₂Q₃`, or higher) is a scalar: its `M`-coefficient is `0`. A nonzero `M`-term needs
an operator that moves flavour between positions. No numerical value enters.
-/

namespace QOU.BraidsAndKnots.ChargeDiagonalCovariantScalar

variable {R A : Type*} [CommRing R] [Ring A]

/-- The `M`-coefficient of `ι a + ι b * M` is its off-diagonal coordinate. -/
theorem Mcoeff_eq_offdiag (ι : R →+* A) (e : A →+ R) (M : A)
    (hscal : ∀ r : R, e (ι r) = 0) (hlin : ∀ (r : R) (x : A), e (ι r * x) = r * e x)
    (hM : e M = 1) (a b : R) :
    e (ι a + ι b * M) = b := by
  rw [map_add, hscal, hlin, hM, zero_add, mul_one]

/-- A covariant insertion `O = ι a + ι b * M` with vanishing off-diagonal coordinate has
`b = 0`, so it is the scalar `ι a`. -/
theorem scalar_of_offdiag_zero (ι : R →+* A) (e : A →+ R) (M O : A)
    (hscal : ∀ r : R, e (ι r) = 0) (hlin : ∀ (r : R) (x : A), e (ι r * x) = r * e x)
    (hM : e M = 1) (a b : R) (hO : O = ι a + ι b * M) (hdiag : e O = 0) :
    b = 0 ∧ O = ι a := by
  have hb : b = 0 := by
    rw [← Mcoeff_eq_offdiag ι e M hscal hlin hM a b, ← hO, hdiag]
  refine ⟨hb, ?_⟩
  rw [hO, hb, map_zero, zero_mul, add_zero]

end QOU.BraidsAndKnots.ChargeDiagonalCovariantScalar
