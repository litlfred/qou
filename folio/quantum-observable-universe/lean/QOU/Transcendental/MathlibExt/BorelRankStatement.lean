import MathlibExt.BorelStableGenerators
import MathlibExt.ComplexHoms

/-!
# The statement of Borel's rank theorem

For a commutative ring `R` let `r₁` be the number of ring homomorphisms `R → ℂ` with real values,
and `r₂` the number of pairs of complex conjugate ones without
(`ComplexHoms.realCount`, `ComplexHoms.pairCount`). `KTheory.BorelRankTheorem R` is the statement
that `K_{2n}(R)_ℚ = 0` for `n ≥ 1`, and that for `n ≥ 2` the space `K_{2n-1}(R)_ℚ` has finite dimension

  `r₂` for `n` even, and `r₁ + r₂` for `n` odd.

Borel proved it for the ring of integers of a number field, where `r₁` and `r₂` are the numbers of
real and of complex places (`ComplexHoms.counts_eq`). `QOU.MathlibExt.BorelRankTheorem` proves it for
every domain of characteristic zero that is finite over `ℤ`, and for its field of fractions. Degree
`1` is excluded because the formula fails there: `K_1(𝓞 F) = (𝓞 F)ˣ` (Bass, Milnor and Serre), of rank
`r₁ + r₂ - 1` by Dirichlet's unit theorem.

The groups are the primitive parts of `H_m(GL(R); ℚ)` (`KTheory.RationalK`), which is the form in which
Borel computes them; `MathlibExt.RationalKGroup` says how they relate to Quillen's groups.

References:
- Borel (1974), *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7, 235-272.
-/

namespace KTheory

/-- The proposition that Borel's rank formula holds for the commutative ring `R`. -/
def BorelRankTheorem (R : Type) [CommRing R] : Prop :=
  HasBorelRanks R (ComplexHoms.realCount R) (ComplexHoms.pairCount R)

end KTheory
