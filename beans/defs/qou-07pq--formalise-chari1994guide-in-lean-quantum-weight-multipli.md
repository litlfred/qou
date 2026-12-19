---
# qou-07pq
$schema: bean/1.0.0
title: 'Formalise chari1994guide in Lean (prop:quantum-weight-multiplicities, provedIn)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-19T18:58:00Z
parent: qou-pcit
---

`prop:quantum-weight-multiplicities` (`folio/quantum-observable-universe/eightfold-way/quantum-weight-multiplicities.ts`) is provedIn **chari1994guide**: Ch. 10, §10.1 (generic q; after Lusztig and Rosso 1988, Thm 2).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs highest-weight module types for $\mathcal{U}_q(\mathfrak{g})$ (Verma modules and their integrable quotients); no front yet. Tracked in bean 07pq.

The block's caveat already says "Tracked in bean 07pq", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement chari1994guide gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-19 18:58Z claimed
Claimed by thread "Finish library ingests and translations" (coordinator assignment). First step: read chari1994guide Ch. 10 locator and check what Mathlib has for U_q(g) highest-weight modules.
