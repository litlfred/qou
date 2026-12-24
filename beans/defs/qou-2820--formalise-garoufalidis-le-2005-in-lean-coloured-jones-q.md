---
# qou-2820
$schema: bean/1.0.0
title: 'Formalise garoufalidis-le-2005 in Lean (prop:coloured-jones-q-holonomic, provedIn)'
status: completed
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

`prop:coloured-jones-q-holonomic` (`folio/quantum-observable-universe/mass-theory/coloured-jones-q-holonomic.ts`) is provedIn **garoufalidis-le-2005**: Thm 1.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Proved in the cited paper (Garoufalidis and Le 2005, Theorem 1). A Lean statement needs $q$-holonomic sequence types (no front yet). Tracked in bean 2820.

The block's caveat already says "Tracked in bean 2820", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement garoufalidis-le-2005 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-22 — closed as a duplicate (thread "Probe lattice stiffness and anisotropy")
Same block `prop:coloured-jones-q-holonomic` and same source as qou-c7bo, which is completed. On main 25651c4f38 the block's lean.ref is ref: "qou:QOU.MassTheory.ColouredJonesQHolonomic.garoufalidis_le_coloured_jones_q_holonomic" with validation "leanok". Nothing left for this twin.
