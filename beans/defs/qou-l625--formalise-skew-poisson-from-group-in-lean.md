---
# qou-l625
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:skew-poisson-from-group (provedIn leitner2005)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-15T18:00:00Z
updated_at: 2026-12-22T15:20:00Z
---

Block `prop:skew-poisson-from-group` (folio/leitner2005-formal-groups/commutative-approximation/skew-poisson-from-group.ts) is provedIn `leitner2005` (§6.2, Prop. 6.2.5). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit (cross-referenced with `qou-y5ov`); the block carries `tracking: ["qou-l625", "qou-y5ov"]`.

## Done when

A ring-first Lean theorem in `Leitner2005/Thesis/` (over a commutative $\mathbb{F}_p$-algebra, no `sorryAx`, lean-direct exit 0 with `-DautoImplicit=false`) constructs $\pi_<$ on $C_x$ and proves assertions (1)–(3) of Proposition 6.2.5 (under settled Errata E6.12 and E6.13), and `prop:skew-poisson-from-group` points its `lean.ref` at it with a passing `proof-narrative-lean-equiv` attestation.

## Claimed 2026-12-22

Claimed by thread "Prove cited formal-group results in Lean" (round-5 lane R5-N3): working now.
