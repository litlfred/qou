---
# qou-bceb
$schema: bean/1.0.0
title: "Define 'resonant' for averaging-resonance-rule"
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

`thm:averaging-resonance-rule` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

'Resonant rung' / 'sigma_avg-resonant' is not defined anywhere, so uniqueness and the cancellation above the floor are asserted. The wrap indicator is a function of n_total, but tritium and the proton both have n_total = 9 with wraps 0 and 1; the Lean default instance hard-codes wrap(9) = 1. Formal content is only floor(9/2) + 1 = 5.

## Suggested fix

Define resonance (and the wrap indicator on the right data), or reclassify as a definition / conjecture.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Note (2026-12-07)

No honest definition makes this provable (see litlfred/qou#13017 body). Handed to thread "Critically audit and narrow the conjectures" for a kind change.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. The block is now `conj:averaging-resonance-rule` (a conjecture that says what is open), so the "or reclassified" branch of Done-when is met: `grep 'export default' mass-theory/averaging-resonance-rule.ts` gives `conjecture({`. The open mathematics is tracked by qou-0744 (todo), the bean its `tracking` field names. Nothing is claimed proved here.
