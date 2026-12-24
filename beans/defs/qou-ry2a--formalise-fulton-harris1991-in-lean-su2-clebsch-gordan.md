---
# qou-ry2a
$schema: bean/1.0.0
title: 'Formalise fulton-harris1991 in Lean (prop:su2-clebsch-gordan, provedIn)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-21T22:40:00Z
parent: qou-pcit
---

`prop:su2-clebsch-gordan` (`folio/quantum-observable-universe/quantum-observable-universes/su2-clebsch-gordan.ts`) is provedIn **fulton-harris1991**: Lecture 11, §11.2.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs the $\mathcal{U}_q(\mathfrak{sl}_2)$ Clebsch--Gordan matrix model (F15). Tracked in bean ry2a.

The block's caveat already says "Tracked in bean ry2a", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement fulton-harris1991 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Already met on main 2ac0bf9141 (read from the block, its authorNotes and the Lean source; not recompiled here). lean.ref `qou:Sl2Mod.su2_clebsch_gordan`; caveat reads "Resolved 2026-12-15 for the classical statement".
