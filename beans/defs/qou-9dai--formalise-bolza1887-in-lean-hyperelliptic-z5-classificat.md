---
# qou-9dai
$schema: bean/1.0.0
title: Formalise bolza1887 in Lean (thm:hyperelliptic-z5-classification, provedIn)
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T12:34:17Z
parent: qou-pcit
---

`thm:hyperelliptic-z5-classification` (`folio/quantum-observable-universe/brings-surface/hyperelliptic-z5-classification.ts`) is provedIn **bolza1887**: §6, pp. 66–69 (classification of genus-2 hyperelliptic Riemann surfaces admitting an order-5 automorphism commuting with the hyperelliptic involution: unique isomorphism class y^2 = x^5 - 1, minimal genus g = 2 since hyperellipticity requires g ≥ 2).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:BraidKnotOctonion.minimal_z5_classification`
- Block caveat: The Lean declaration minimal_z5_classification takes $g = 2$ as a hypothesis and proves that the branch count $2g + 2$ is then $6$; the minimality of genus $2$ and the isomorphism with $y^2 = x^5 - 1$ are not formalised.

## Done when

Lean proves the statement bolza1887 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (evening): the minimal genus and the uniqueness of y^2 = x^5 - 1, through branch sets of six points stable under an order-5 Moebius map.
