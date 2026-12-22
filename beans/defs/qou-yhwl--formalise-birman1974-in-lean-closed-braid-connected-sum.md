---
# qou-yhwl
$schema: bean/1.0.0
title: Formalise birman1974 in Lean (prop:closed-braid-connected-sum, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T11:34:54Z
parent: qou-pcit
---

`prop:closed-braid-connected-sum` (`folio/quantum-observable-universe/braids-and-knots/closed-braid-connected-sum.ts`) is provedIn **birman1974**: Ch. 2 (closed-braid connected sum along a shared strand).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs braid-closure and Markov-move types (F14) with a geometric link carrier carrying connected sum. Tracked in bean yhwl.

The block's caveat already says "Tracked in bean yhwl", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement birman1974 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Checked, still open: the closure is the class of a braid under Markov moves; the connected sum of links in the 3-sphere is not defined.

## 2026-12-22 — closed as a duplicate (thread "Probe lattice stiffness and anisotropy")
Same block `prop:closed-braid-connected-sum` and same source as qou-dme6, which is completed. On main 25651c4f38 the block's lean.ref is ref: "qou:QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.closed_braid_connected_sum_complete" with validation "leanok". Nothing left for this twin.
