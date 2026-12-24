---
# qou-0pkv
$schema: bean/1.0.0
title: "Define the Bring residue before bring-residue-resolvent can be proved"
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

`prop:bring-residue-resolvent` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

The statement says 'the residue / Schwarz integral on Bring's surface' yields F_n = 1/(1 - h_q q^n), but no block or Lean declaration defines that integral. The Lean defines F_n as (1 - h_q q^n)^{-1} and proves (1 - h_q q^n) F_n = 1, a tautology. 'Simple pole of order n' contradicts itself.

## Suggested fix

Define the residue/Schwarz integral, then evaluate it; until then mark the block open or a conjecture.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Note (2026-12-07)

No honest definition makes this provable (see litlfred/qou#13017 body). Handed to thread "Critically audit and narrow the conjectures" for a kind change.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. The block is now `conj:bring-residue-resolvent` (a conjecture that says what is open), so the "or reclassified" branch of Done-when is met: `grep 'export default' mass-theory/bring-residue-resolvent.ts` gives `conjecture({`. The open mathematics is tracked by qou-e7uk (todo), the bean its `tracking` field names. Nothing is claimed proved here.
