---
# qou-nsgm
$schema: bean/1.0.0
title: 'Formalise thurston1978 in Lean (lem:nucleon-borromean-topology, provedIn)'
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

`lem:nucleon-borromean-topology` (`folio/quantum-observable-universe/mass-theory/nucleon-borromean-topology.ts`) is provedIn **thurston1978**: Ch. 6: the Gromov norm, hence the hyperbolic volume, of a Seifert-fibred link complement such as the Hopf link's is 0.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.MassTheory.nucleon_borromean_topology`

## Done when

Lean proves the statement thurston1978 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): duplicate of qou-xx66: the same block `lem:nucleon-borromean-topology`, the same source (thurston1978 Ch. 6) and the same Done-when; the block's `tracking` names qou-xx66, which stays open.
