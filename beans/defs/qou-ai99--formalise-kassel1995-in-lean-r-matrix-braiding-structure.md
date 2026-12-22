---
# qou-ai99
$schema: bean/1.0.0
title: 'Formalise kassel1995 in Lean (prop:r-matrix-braiding-structure, provedIn)'
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-11T14:40:00Z
parent: qou-pcit
---

`prop:r-matrix-braiding-structure` (`folio/quantum-observable-universe/quantum-observable-universes/r-matrix-braiding-structure.ts`) is provedIn **kassel1995**: §VIII.2 (Yang–Baxter equation for a universal R-matrix, braid-group action on tensor products); Ch. XVII (universal R-matrix of U_h(sl2)).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:BraidKnotOctonion.r_matrix_braiding_structure`

Beans the block already names: qou-x60n (completed), qou-z9ws (completed); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement kassel1995 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-22 — scrapped as a duplicate of qou-saiv (same block prop:r-matrix-braiding-structure, same source kassel1995); work continues there.
