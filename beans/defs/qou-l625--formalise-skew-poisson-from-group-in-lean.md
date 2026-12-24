---
# qou-l625
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:skew-poisson-from-group (provedIn leitner2005)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-15T18:00:00Z
updated_at: 2026-12-22T20:50:00Z
---

Block `prop:skew-poisson-from-group` (folio/leitner2005-formal-groups/commutative-approximation/skew-poisson-from-group.ts) is provedIn `leitner2005` (§6.2, Prop. 6.2.5). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit (cross-referenced with `qou-y5ov`); the block carries `tracking: ["qou-l625", "qou-y5ov"]`.

## Done when

A ring-first Lean theorem in `Leitner2005/Thesis/` (over a commutative $\mathbb{F}_p$-algebra, no `sorryAx`, lean-direct exit 0 with `-DautoImplicit=false`) constructs $\pi_<$ on $C_x$ and proves assertions (1)–(3) of Proposition 6.2.5 (under settled Errata E6.12 and E6.13), and `prop:skew-poisson-from-group` points its `lean.ref` at it with a passing `proof-narrative-lean-equiv` attestation.

## Claimed 2026-12-22

Claimed by thread "Prove cited formal-group results in Lean" (round-5 lane R5-N3): working now.

## 2026-12-22
Proved: `skew_poisson_from_group` (https://github.com/litlfred/qou/blob/55e652866a/folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistSkewPoisson.lean). Branch `claude/project-thread-6o5ijh` at 55e652866a, no sorry, axioms propext/Classical.choice/Quot.sound only. The math PR waits for the owner's card. Thread "Prove cited formal-group results in Lean".

2026-12-22 17:45Z: owner approved (DR-1843); PR https://github.com/litlfred/qou/pull/17436 handed to the merge steward.

2026-12-22 20:50Z: completed. PR https://github.com/litlfred/qou/pull/17436 merged as a95d5f63f3; on main the block links to `Leitner2005.Thesis.DistSkewPoisson.skew_poisson_from_group`. The owner's approval is recorded as DR-1901 (called DR-1843 above, renumbered in the merge).
