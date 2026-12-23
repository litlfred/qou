import QOU.SpecialFunctions.QMehlerHeineTerm
import Mathlib.Topology.Algebra.InfiniteSum.Defs

/-!
# The basic hypergeometric series `₂φ₁` and `₁φ₁`

Both series are sums in a commutative topological ring; an inverse of a non-unit is `0`.
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset Filter Topology

variable {R : Type*} [CommRing R] [TopologicalSpace R]

/-- The basic hypergeometric series
`₂φ₁(A, B; C; q, z) = ∑ₖ (A; q)ₖ (B; q)ₖ / ((C; q)ₖ (q; q)ₖ) · zᵏ`. -/
noncomputable def phi21 (A B C q z : R) : R :=
  ∑' k, qPoch A q k * qPoch B q k * Ring.inverse (qPoch C q k * qPoch q q k) * z ^ k

/-- The basic hypergeometric series
`₁φ₁(A; C; q, z) = ∑ₖ (A; q)ₖ / ((C; q)ₖ (q; q)ₖ) · (-1)ᵏ q^{k(k-1)/2} zᵏ`. -/
noncomputable def phi11 (A C q z : R) : R :=
  ∑' k, qPoch A q k * Ring.inverse (qPoch C q k * qPoch q q k)
    * ((-1) ^ k * q ^ (k * (k - 1) / 2) * z ^ k)

end QOU.SpecialFunctions.QMehlerHeine
