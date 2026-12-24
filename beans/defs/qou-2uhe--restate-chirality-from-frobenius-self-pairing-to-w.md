---
# qou-2uhe
$schema: bean/1.0.0
title: "Restate chirality-from-frobenius-self-pairing to what is proved"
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

`prop:chirality-from-frobenius-self-pairing` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

Only the figure-eight identities 2 - [3]_q = -1 - h^2 and 1 - h^2 = 4 - [3]_q are proved. Item 2 for a general amphichiral knot is unproved; items 1 and 3 are not formalised. Item 1 (a_K = 1 + w(K)h + O(h^2) for chiral K) contradicts the block's own scope remark that the raw pairing returns 1 for chiral knots. If beta* is sigma_i -> sigma_i^{-1} then beta beta* = 1 and a_K = 1 for every braid. The step from chi = -1 - h^2 to a_K = 1 - h^2 is not given.

## Suggested fix

Restate to the figure-eight identities and fix the definition of beta*; then write the proof.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Note (2026-12-07)

No honest definition makes this provable (see litlfred/qou#13017 body). Handed to thread "Critically audit and narrow the conjectures" for a kind change.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. The block is now `conj:chirality-from-frobenius-self-pairing` (a conjecture that says what is open), so the "or reclassified" branch of Done-when is met: `grep 'export default' mass-endomorphism/chirality-from-frobenius-self-pairing.ts` gives `conjecture({`. The open mathematics is tracked by qou-kmnk (todo), the bean its `tracking` field names. Nothing is claimed proved here.

## 2026-12-22 (thread "Work the backlog, lane 1 of 3 (evening)")
Covered by qou-kmnk / qou-s8r4: the exact trefoil, figure-eight and Borromean values in `ChiralitySelfPairingValues.lean` (branch claude/chirality-self-pairing) contradict both items as worded; the owner card on replacing the two conjectures is out. Close with it.
