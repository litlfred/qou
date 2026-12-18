---
# qou-uh9e
$schema: bean/1.0.0
title: 'Formalise in Lean: the minimum number of adjacent transpositions for pi in S_n equals inv(pi) (Bjorner-Brenti Prop. 1.5.2), for prop:sorting-color-energy item 3'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - citation-lean
created_at: 2026-12-11T12:00:00Z
updated_at: 2026-12-11T22:31:31Z
---

Citation-Lean bean from the 2026-12-11 result-completeness drain (owner 2026-12-11: "external citation counts as a proof.... but then needs bean to formalize in lean"). Item 3 of prop:sorting-color-energy uses that the minimum number of adjacent transpositions realising pi in S_n is the inversion count inv(pi), cited from Bjorner and Brenti, Combinatorics of Coxeter Groups (bjorner-brenti2005), Proposition 1.5.2. Lean today (BraidKnotOctonion/sorting_color_energy.lean) proves only that swapping an adjacent disordered pair lowers inversionCount by one (inversionCount_swap_adj).

## Done when

Lean proves, for lists of distinct naturals (or Equiv.Perm (Fin n)), that every adjacent swap changes the inversion count by exactly one and that a list with positive inversion count has an adjacent disordered pair, hence that inv(pi) is the minimum number of adjacent swaps that sort pi; and the citation in prf:sorting-color-energy gains the Lean reference.

## Fill-lean 2026-12-11 (qou PR #13691, branch claude/fill-lean-D1-2026-12-11)

Proved: inversionCount_isLeast_adjSwaps, inversionCount_adjSwap_of_nodup (BraidKnotOctonion/sorting_color_energy.lean); lean.ref of prop:sorting-color-energy is sorting_color_energy_full_statement.

- 2026-12-15: Lean done in PR #14837 (issue #14836): QOU.BraidKnot.inversionCount_eq_min_swaps; with merge steward. Complete when merged.
- 2026-12-15: PR merged; completed.
