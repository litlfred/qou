---
# qou-bk8c
$schema: bean/1.0.0
title: 'Formalise in Lean the converse of Theorem 8 (Buchberger) of unital-groebner-bases (conj:buchberger-converse)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - unital-groebner-bases
created_at: 2026-12-18T17:00:00Z
updated_at: 2026-12-22T14:08:00Z
parent: qou-pcit
---

Block `conj:buchberger-converse` (folio/unital-groebner-bases/unital-groebner-bases-chapter/buchberger-converse.ts) carries `tracking: ["qou-bk8c"]`. It is the converse direction of Leitner & Pawloski, arXiv:math/0409565v2, Theorem 8: for a unital set G generating an ideal I in an R-algebra A free over a commutative ring R with an admissible system, if all S-polynomials for G have zero remainder under the division algorithm then G is a Gröbner basis (Def. 5.1).

Split on 2026-12-18 (fix14 thread f5, owner's "Fix all 14 (standing rule)" card): thm:buchberger now states and proves only the forward direction (Lean `UGB.UnitalGroebner.Buchberger.buchberger_forward`). The source's printed proof of this direction is kept verbatim in rem:buchberger-converse-source-argument.

Route: over `UGB.UnitalGroebner.Defs`, `NormalFormsRing.isGroebnerBasis_iff_isCompl_of_unital` reduces Def. 5.1 to Disjointness of `idealOf b G` and the normal-word span (codisjointness is `codisjoint_normal`). Formalise "S-polynomials reduce to zero" as: every S-polynomial (Def. 5.3) has a standard representation in `lowSpan b G (LM S)`; then prove by well-founded induction on the top leading monomial that every element of the ideal lies in `lowSpan b G (LM h)`, using `Errata.sum_eq_sPoly_combination` for the telescoping of the top terms. Points to settle: monotonicity in the outer factors (Def. 3.4 as formalised gives it only for the middle factor), and that the S-polynomials of the sandwiches LM(h_i)·g_i·LM(h'_i) are S-polynomials about g_i, g_j in the sense of Def. 5.3 (which compares LT(u·LT(g)·v)).

## Done when

A sorry-free, ring-first Lean theorem states the converse as conj:buchberger-converse states it (lean-direct exit 0 with -DautoImplicit=false), and the two directions are recombined into thm:buchberger with the paper's equivalence (owner to confirm the recombination). Or: the owner rules otherwise and the bean is closed with that ruling quoted.

## Claimed 2026-12-22 (Bragg/FCC thread)

Route: S-polynomials of pairs of sandwiches u.g.v, u'.g'.v' with equal leading monomial have a standard representation (lowSpan below their LM) => Def. 5.1, by well-founded induction on the top monomial of a representation. Relation to Def. 5.3 (LT(u.LT(g).v)) needs a no-quasi-zeros hypothesis; stated separately. Owner card before any PR.

## Completed 2026-12-22: PR #17269 merged. thm:buchberger restored as the equivalence (lean.ref isGroebnerBasis_iff_sPolysReduce); S-polynomials and the division test use LT(u.g.v), correcting Defs. 3.6/5.3 as printed (counterexamples in the block); conj:buchberger-converse retired to fsh-guts. Owner card "Restore Theorem 8 as the iff".
