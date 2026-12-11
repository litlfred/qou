---
# qou-qsti
$schema: bean/1.0.0
title: "Restate knot-operator-transition: title, table and text disagree"
status: completed
type: task
priority: normal
tags:
    - narrative-proof
    - owner-statement-fix
created_at: 2026-12-07T15:00:00Z
updated_at: 2026-12-07T15:00:00Z
parent: qou-uisz
---

`prop:knot-operator-transition` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

Title says 'Hopf link at A=3, trefoil at A=4'; the table lists both A=2->3 transitions as unknot; the closing sentence says unknot -> crossing -> Hopf -> trefoil. Both A=3->4 rows give dominant term e- and trefoil, but rem:knot-particle-dictionary defines e- = sigma0 sigma1 sigma0, whose closure is a 2-component Hopf link (sigma0 sigma1 sigma0 is a transposition in S3). 'Dominant NF' depends on margins at a specific q. Lean only defines the table. The '4He binds most strongly' sentence is empirical.

## Suggested fix

Restate the transition table at generic q with correct closures, or reclassify as a remark.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Outcome (2026-12-07)

Restated with owner approval and proved in litlfred/qou#13017 (merged).
