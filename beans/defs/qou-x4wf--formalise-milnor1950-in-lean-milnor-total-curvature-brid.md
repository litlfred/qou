---
# qou-x4wf
$schema: bean/1.0.0
title: Formalise milnor1950 in Lean (prop:milnor-total-curvature-bridge, provedIn)
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-23T00:14:39Z
parent: qou-pcit
---

`prop:milnor-total-curvature-bridge` (`folio/quantum-observable-universe/mass-theory/milnor-total-curvature-bridge.ts`) is provedIn **milnor1950**: §3–§4, Thm. 3.3 and Cor..

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs braid-closure and Markov-move types (F14) together with total curvature of space curves and the bridge number. Tracked in bean x4wf.

The block's caveat already says "Tracked in bean x4wf", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement milnor1950 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-22 — scrapped as a duplicate of qou-63xn (thread "Probe lattice stiffness and anisotropy")
Same block and same cited source as qou-63xn; work continues there.


## 2026-12-23, backlog lane 2 (evening)

Proved on branch lane2-wave9, see qou-63xn; waits for a reading and the owner's card.
