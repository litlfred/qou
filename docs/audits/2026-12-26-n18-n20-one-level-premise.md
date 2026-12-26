# N18's slot clause and N20's clause B rest on one premise: levels exchange by a scalar flip

**Date:** 2026-12-26. **Rows:** named choices N18 (extensivity, slot clause) and N20 (totality, clause B
of the reopened row). No block, count, production value or q₀ changes. No measured value is used.
Evidence: the preregistered probe `computations/probes/n18_braided_fock_levels/` (PR 19844) and the
Lean file `MathlibExt/SlotLevelSkewExterior.lean` (branch `claude/n18-skew-exterior-levels-lean`, no PR
until the owner's card).

## Literature

Berenstein and Zwicknagl, "Braided symmetric and exterior algebras" (arXiv:math/0504155), define the
braided exterior algebra Λ_σ V = T(V)/⟨S²_σ V⟩ of a module over a quantum group and show that for
simple U_q(sl₂)-modules V_ℓ it loses the classical size: Λ⁴_σ V_ℓ = 0 for ℓ ≥ 3. Zwicknagl
(arXiv:1009.2931) studies the symmetric side for U_q(sl₂). Nothing found there on Verma modules or on
direct sums of level lines.

## The two clauses

- **N18, slot clause** (register): "on a slot the parts are its levels, and the cost of a set of levels is
  one function of their joint factor" ∏_m (1 + x K_m). `SlotFockTrace` proves the factorisation once the
  slot's exclusion algebra has a basis indexed by all sets of distinct levels.
- **N20, clause B** (`docs/audits/2026-12-25-n20-noncircular-level-algebra-audit.md`, route 2): the
  extension of the exclusion premise N36 to slot modes, giving the exterior factor 1 + x K_m on each
  level and their product.

## What the exact checks show

1. **With the slot module's own braiding the subset basis fails.** For the Verma module M(−1) whose
   weights are the slot levels K_m = q^{−(2m+1)}, Λ_σ M(−1) agrees with the classical exterior algebra
   in degree 2 at every depth up to 12, and its degree-3 and degree-4 parts vanish at every depth up to
   12 (exact, q = 2 and q = 3). Its character is 1 + e₁ + e₂, with e_k the k-th elementary symmetric
   function of the x K_m: at most two occupied levels. For the finite modules V_ℓ the subset basis
   survives only for ℓ ≤ 2.
2. **That truncated model passes the other route-2 premises.** It is rank-1 polarised (no double
   occupation of a level: the degree-2 count is the number of pairs of distinct levels), and its
   character is a sum of non-negative terms, finite for x ≥ 0 and q > 1, so totality in the fugacity does
   not exclude it. Core totality concerns the chart orientation and is untouched. So "N36 extended to
   slot modes" is not N36 applied to the slot module through its braiding.
3. **With a scalar flip between distinct levels the subset basis holds** (Lean, over any commutative
   ring): structure constants e_S e_T = μ(S,T) e_{S∪T} are associative, e_m e_m = 0,
   e_j e_i = ε_{ij} e_i e_j, and the weighted trace over the basis is ∏ (1 + x K_m). This gives N18's
   joint factor and N20's product of exterior factors at once.

## Conclusion

The clause that N18 chooses on a slot and the extension that route 2 of N20 needs are the same
algebraic premise: distinct levels of a slot exchange by a scalar flip, rather than by the braiding of
the module they belong to. It is a premise, not a theorem: the module braiding gives a different,
equally positive model (point 2). Whether the register should name it once, under N18 or N20, is a
content decision for the owner.

**Not proved:** that Λ³_σ M(−1) vanishes beyond depth 12. `computations/probes/n18_braided_fock_levels/results.md`
reduces this to a full-rank condition on blocks of the Verma q-6j matrix at every depth.
