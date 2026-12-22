import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import MathlibExt.BorelRank
import MathlibExt.RationalKGroup

/-!
# The statement of Borel's rank theorem

For a number field `F` with `r₁` real and `r₂` complex places, Borel proved that the rational
K-groups of the ring of integers are finite-dimensional, that `K_{2n}(𝓞 F)_ℚ = 0` for `n ≥ 1`,
and that for `n ≥ 2`

  `dim K_{2n-1}(𝓞 F)_ℚ = r₂` for `n` even, and `r₁ + r₂` for `n` odd.

This file gives that theorem as a proposition, `KTheory.BorelRankTheorem F`.  **It is a statement
and is not proved here**: the proof is cited (Borel 1974), and any result that uses it has to take
it as a hypothesis.  Degree `1` is excluded because its dimension is `r₁ + r₂ - 1`, by Dirichlet's
unit theorem.

The groups are the primitive parts of `H_m(GL(𝓞 F); ℚ)` (`KTheory.RationalK`), which is the form
in which Borel computes them; `MathlibExt.RationalKGroup` says how they relate to Quillen's groups.

References:
- Borel (1974), *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7, 235-272.
-/

open NumberField NumberField.InfinitePlace

namespace KTheory

/-- The proposition that Borel's rank theorem holds for the number field `F`.  A statement only:
its proof is cited, not formalised. -/
def BorelRankTheorem (F : Type) [Field F] [NumberField F] : Prop :=
  (∀ n : ℕ, 1 ≤ n → Subsingleton (RationalK (𝓞 F) (2 * n))) ∧
    ∀ n : ℕ, 2 ≤ n → Module.Finite ℚ (RationalK (𝓞 F) (2 * n - 1)) ∧
      Module.finrank ℚ (RationalK (𝓞 F) (2 * n - 1)) =
        BorelRank.borelRankPredicted n (nrRealPlaces F) (nrComplexPlaces F)

end KTheory
