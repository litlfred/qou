---
# qou-l629
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:weak-deformation-family (provedIn leitner2005)'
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

Block `prop:weak-deformation-family` (folio/leitner2005-formal-groups/commutative-approximation/weak-deformation-family.ts) is provedIn `leitner2005` (§6.2, Prop. 6.2.9, with the settled corrected statement and proof of Errata E6.18 and E2.6). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit (cross-referenced with `qou-y5ov`); the block carries `tracking: ["qou-l629", "qou-y5ov"]`.

## Done when

A ring-first Lean theorem in `Leitner2005/Thesis/` (no `sorryAx`, lean-direct exit 0 with `-DautoImplicit=false`) formalises the completed family $B_\lambda$ and assertions (1)–(4) of the corrected statement of Proposition 6.2.9 (building on `Leitner2005.Thesis.exists_isWeakDeformationData_iff`), and `prop:weak-deformation-family` points its `lean.ref` at it with a passing `proof-narrative-lean-equiv` attestation.

## Claimed 2026-12-22

Claimed by thread "Prove cited formal-group results in Lean" (round-5 lane R5-N3): next, same file family as qou-l625.

## 2026-12-22
Proved in corrected form: `weak_deformation_family` (https://github.com/litlfred/qou/blob/55e652866a/folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistWeakFamily.lean); the first order data is the antisymmetrised bracket, and the affine group has none (DistAffineTorsion.lean). Branch `claude/project-thread-6o5ijh` at 55e652866a, no sorry, axioms propext/Classical.choice/Quot.sound only. The math PR waits for the owner's card. Thread "Prove cited formal-group results in Lean".

2026-12-22 17:45Z: owner approved (DR-1843); PR https://github.com/litlfred/qou/pull/17436 handed to the merge steward.

2026-12-22 20:50Z: completed. PR https://github.com/litlfred/qou/pull/17436 merged as a95d5f63f3; on main the block links to `Leitner2005.Thesis.DistWeakFamily.weak_deformation_family`. The owner's approval is recorded as DR-1901 (called DR-1843 above, renumbered in the merge).
