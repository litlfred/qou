import Leitner2005.Thesis.Basic
import Leitner2005.Algebra.Lie.SkewedPoisson

/-!
# Thesis statements whose proofs are pending

Statements of numbered results of F. C. Leitner's 2005 thesis that are **formalised but not
proved**. Each proof is `sorry`, and the block that points here says "statement formalized, proof
pending". Nothing in this file is claimed proved; `#print axioms` on it shows `sorryAx`.

* `prop_2_2_5`: Proposition 2.2.5. `½{ , }` integrates to order `n` iff `π_<` does. The intended
  proof (erratum E2.9, the thesis gives none) transports a deformation along
  `f = id − λφ`, with `φ` from `PoissonAlgebra.skewedBracket_cohomologous`. It needs the inverse of `f` modulo `λⁿ⁺¹` and the
  transported coefficient maps, which are not yet written.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 2.2.5.
-/

namespace Leitner2005.Thesis

open MvPolynomial

variable {σ : Type*} [Fintype σ] [LinearOrder σ] {k : Type*} [CommRing k]

/-- **Proposition 2.2.5** (statement formalized, proof pending). For an alternating bracket and
`2` invertible in `k`, the infinitesimal `½{ , }` lifts to a deformation of order `n` of `S𝔤` iff
the infinitesimal `π_<` does. -/
theorem prop_2_2_5 [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k)
    (hskew : ∀ α β, br β α = -br α β) (n : ℕ∞) :
    (∃ D : Deformation k (MvPolynomial σ k) n, D.star 1 = (⅟2 : k) • PoissonAlgebra.kksBracketBilin br) ↔
      (∃ E : Deformation k (MvPolynomial σ k) n, E.star 1 = PoissonAlgebra.skewedBracketBilin br) := by
  -- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 2.2.5 (no proof printed; erratum E2.9)
  sorry

end Leitner2005.Thesis
