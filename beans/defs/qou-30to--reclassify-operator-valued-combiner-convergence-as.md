---
# qou-30to
$schema: bean/1.0.0
title: "Reclassify operator-valued-combiner-convergence as a conjecture with its telescoping corollary"
status: completed
type: task
priority: normal
tags:
    - narrative-proof
    - owner-statement-fix
created_at: 2026-12-07T15:00:00Z
updated_at: 2026-12-22T09:45:31Z
parent: qou-uisz
---

`prop:operator-valued-combiner-convergence` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

cv and w are not defined in the statement. The boxed cv(A+1) = w(A) cv(A) is exactly the field of the Lean class, which has no instance and whose header calls it 'the conjecture'. Only the telescoping consequence cv(2+m) = prod w(2+j) cv(2) follows; 'convergent' is a misnomer for a finite product.

## Suggested fix

Make it a conjecture; state and prove the telescoping corollary separately.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Note (2026-12-07)

No honest definition makes this provable (see litlfred/qou#13017 body). Handed to thread "Critically audit and narrow the conjectures" for a kind change.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. The block is now `conj:operator-valued-combiner-convergence` (a conjecture that says what is open), so the "or reclassified" branch of Done-when is met: `grep 'export default' mass-theory/operator-valued-combiner-convergence.ts` gives `conjecture({`. The open mathematics is tracked by qou-qkev (todo), the bean its `tracking` field names. Nothing is claimed proved here.
