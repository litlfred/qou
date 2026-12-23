import QOU.SpecialFunctions.QMehlerHeineTerm

/-!
# The basic hypergeometric series `₂φ₁` and `₁φ₁`

The terms of the two series, over every commutative ring; an inverse of a non-unit is `0`.
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

variable {R : Type*} [CommRing R]

/-- The `k`-th term of the basic hypergeometric series
`₂φ₁(A, B; C; q, z) = ∑ₖ (A; q)ₖ (B; q)ₖ / ((C; q)ₖ (q; q)ₖ) · zᵏ`. -/
noncomputable def phi21Term (A B C q z : R) (k : ℕ) : R :=
  qPoch A q k * qPoch B q k * Ring.inverse (qPoch C q k * qPoch q q k) * z ^ k

/-- The `k`-th term of the basic hypergeometric series
`₁φ₁(A; C; q, z) = ∑ₖ (A; q)ₖ / ((C; q)ₖ (q; q)ₖ) · (-1)ᵏ q^{k(k-1)/2} zᵏ`. -/
noncomputable def phi11Term (A C q z : R) (k : ℕ) : R :=
  qPoch A q k * Ring.inverse (qPoch C q k * qPoch q q k)
    * ((-1) ^ k * q ^ (k * (k - 1) / 2) * z ^ k)

end QOU.SpecialFunctions.QMehlerHeine
