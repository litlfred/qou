---
# qou-7vxl
$schema: bean/1.0.0
title: 'Formalise lickorish1997 in Lean (prop:connected-sum-multiplicativity, provedIn)'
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

`prop:connected-sum-multiplicativity` (`folio/quantum-observable-universe/braids-and-knots/connected-sum-multiplicativity.ts`) is provedIn **lickorish1997**: Ch. 15, Prop. 15.3 (and Ch. 3 for the Jones specialisation).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs braid-closure and Markov-move types (F14) with connected sum on the link carrier and the HOMFLY-PT skein evaluation. Tracked in bean 7vxl.

The block's caveat already says "Tracked in bean 7vxl", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement lickorish1997 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-22 — closed as a duplicate (thread "Probe lattice stiffness and anisotropy")
Same block `prop:connected-sum-multiplicativity` and same source as qou-4r3o, which is completed. On main 25651c4f38 the block's lean.ref is ref: "qou:QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.connected_sum_multiplicativity_homfly_and_jones" with validation "leanok". Nothing left for this twin.
