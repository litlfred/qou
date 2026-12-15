---
# qou-l632
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:spl1-to-fg1 (provedIn leitner2005)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-15T18:00:00Z
updated_at: 2026-12-15T18:00:00Z
---

Block `prop:spl1-to-fg1` (folio/leitner2005-formal-groups/commutative-approximation/spl1-to-fg1.ts) is provedIn `leitner2005` (§6.3, Prop. 6.3.2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit (cross-referenced with `qou-y5ov`); the block carries `tracking: ["qou-l632", "qou-y5ov"]`.

## Done when

A ring-first Lean theorem in `Leitner2005/Thesis/` (no `sorryAx`, lean-direct exit 0 with `-DautoImplicit=false`) proves that a morphism of SPL1 descends to a DVPS-bialgebra morphism on the integrated quotients $D \to D'$ and hence induces a morphism of FG1, and `prop:spl1-to-fg1` points its `lean.ref` at it with a passing `proof-narrative-lean-equiv` attestation.
