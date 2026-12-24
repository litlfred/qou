---
# qou-rzug
$schema: bean/1.0.0
title: 'Formalise kassel1995 in Lean (prop:drinfeld-kohno-theorem, provedIn)'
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

`prop:drinfeld-kohno-theorem` (`folio/quantum-observable-universe/mass-endomorphism/drinfeld-kohno-theorem.ts`) is provedIn **kassel1995**: Thm. XIX.4.2 (after Kohno 1987 and Drinfeld 1990).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs KZ connection and monodromy types (no front yet). Tracked in bean rzug.

The block's caveat already says "Tracked in bean rzug", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement kassel1995 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-22 — scrapped as a duplicate of qou-86jb (thread "Probe lattice stiffness and anisotropy")
Same block and same cited source as qou-86jb; work continues there.
