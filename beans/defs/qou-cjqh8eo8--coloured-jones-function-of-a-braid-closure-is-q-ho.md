---
# qou-cjqh8eo8
$schema: bean/1.0.0
title: Coloured Jones function of a braid closure is q-holonomic (Garoufalidis-Le Thm 1)
status: completed
type: task
priority: high
created_at: 2026-12-22T23:26:55Z
updated_at: 2026-12-23T03:32:44Z
---

**Goal.** Prove Garoufalidis and Lê (2005), Theorem 1, in Lean for the closure of any braid: the coloured Jones function n -> J(n) of a braid closure satisfies a nonzero linear q-difference equation. Block: prop:coloured-jones-q-holonomic (still `provedIn`). Earlier beans qou-2820 and qou-c7bo were closed with the unknot and the trefoil only.

**Route.**
- [ ] Elimination by counting: a proper q-hypergeometric F(n, k_1..k_r) (products of (u q; q)_l to integer powers with l an integer linear form, times q^quadratic) satisfies a nonzero recurrence whose coefficients do not contain q^{k_i}.
- [ ] Boundaries: deform each factor by u = 1 + ..., get the recurrence over K(eps), clear and specialise at eps = 0. A step function is the limit of (u q)_i / (u' q)_i with u = 1 + eps, u' = 1 + eps^2.
- [ ] Summation: for F of finite support in k, E_{k_i} - 1 is injective, so the recurrence can be divided until setting E_{k_i} = 1 leaves it nonzero; then sum.
- [ ] The R-matrix of U_q(sl_2) on V_n (x) V_n as such a term, the state sum of a braid closure, and the theorem.
- [ ] For a knot diagram that is not a braid closure: Alexander's theorem, held by the knot-theory layer (qou-1js9).

Owner direction 2026-12-22: results are to be fully proved in Lean and not cited.


## 2026-12-22, backlog lane 2 (evening)

2026-12-22: proved in Lean for every link diagram code, over Z[q,q^-1]: QOU.Mass.QuantumSl2.StateSumHolonomic.cj_qDifference (values: cj_spec, Reidemeister invariance: cj_eq); general multisum theorem QHolonomic.IsProper.sum_isQHolonomic. No braid presentation and no Alexander theorem needed. Branch lane2-wave9 c4fb431cec; waits for the owner's card.


## 2026-12-23, backlog lane 2 (evening)

PR 17877 merged into main 2026-12-23T03:24Z (fc83e4a171). On main: `QOU.Mass.QuantumSl2.StateSumHolonomic.cj_qDifference`, for every link diagram code over Z[q, q^-1].
