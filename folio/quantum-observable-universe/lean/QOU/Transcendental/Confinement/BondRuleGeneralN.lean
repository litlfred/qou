/-
  The bond rule beyond three particles: what holds for every chain length,
  and why the three-particle rule cannot extend.

  Setting (thread "Prove the bond rule for any number of particles").  A chain
  of `N` particles carries window words `V_i^{k_i}` and bond words `B_i^{m_i}`
  in the Hecke algebra `H_{3N}`; reading 3 of the confinement ILP asks that
  every two-row block character of the chain word be non-negative.  At three
  particles the feasible bond words are exactly those in which one of every
  adjacent pair `(m_i, m_{i+1})` equals `2` (`ChainLocalDP.bondPair`).

  This file proves the pieces of the three-particle argument that are valid
  for every `N`, and proves that no adjacent-pair rule at all can describe a
  feasible set containing three particular four-particle words.

  1. *Window correction.*  At `q = 1` a window with `k ≡ 0 (mod 3)` is the
     identity and its first `h²`-correction is proportional to
     `χ(c π) - χ(c² π)`, with `c` the window 3-cycle and `π` the bond
     permutation.  For any class function invariant under inversion this
     vanishes whenever `π` is an involution (`window_term_eq_of_involution`),
     so the correction is independent of `k ∈ {3, 6}`.  A product of pairwise
     commuting involutions is an involution (`list_prod_involution`), which
     covers bond words with no two adjacent odd bonds.
  2. *Sign at `q → 1⁺`.*  A polynomial in `x = h²` that vanishes at `0` with
     negative first coefficient is negative on some `(0, ε)`
     (`exists_neg_of_eval_zero_of_deriv_neg`); one that is positive at `0` is
     positive on some `[0, ε)` (`exists_pos_of_eval_pos`).
  3. *No adjacent-pair rule.*  If a set of bond words contains `[1,1,1]` and
     `[2,1,3]` but not `[1,1,3]`, it is not cut out by any site predicate and
     pair predicate (`not_twoLocal_of_witnesses`).  The four-particle feasible
     set at `q₀` has this shape: exact Laurent-polynomial characters give
     `[1,1,1]` positive in all seven two-row blocks of `H_{12}` and `[1,1,3]`
     negative in block `(8,4)`.  Those values are computed data, recorded in
     `/mnt/project-files/bond-rule-general-n-2026-11-29/`; they enter no proof
     here.  The theorem is about finite sets only.

  General mathematics only: no measured number enters any statement.

  All of it is algebra over an ordered commutative ring or a group, so the proofs are in
  `QOU.Core.BondRuleGeneralN`, including the sign of a polynomial just above `0`
  (item 2), where the range of `x` is explicit. This module re-exports them.

  Ref: [leitner2026] thread "Prove the bond rule for any number of particles";
  builds on `QOU.Confinement.ChainLocalDP` (thread "Try polytope methods for
  three particles", PR #10243).
-/
import QOU.Core.BondRuleGeneralN
