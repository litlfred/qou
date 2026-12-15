---
# qou-l633
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:morphism-to-skew-poisson (provedIn leitner2005)'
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

Block `prop:morphism-to-skew-poisson` (folio/leitner2005-formal-groups/commutative-approximation/fg1-to-spl1.ts) is provedIn `leitner2005` (§6.3, Prop. 6.3.3). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit (cross-referenced with `qou-y5ov`); the block carries `tracking: ["qou-l633", "qou-y5ov"]`.

## Done when

A ring-first Lean theorem in `Leitner2005/Thesis/` (no `sorryAx`, lean-direct exit 0 with `-DautoImplicit=false`) proves that a morphism of FG1 with compatible subgroup orderings induces a morphism of SPL1 on the commutative approximations, and `prop:morphism-to-skew-poisson` points its `lean.ref` at it with a passing `proof-narrative-lean-equiv` attestation.
