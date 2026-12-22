---
# qou-hj1p
$schema: bean/1.0.0
title: "Define Phi_n(K) for volume-tower-decomposition"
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

`prop:volume-tower-decomposition` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

Phi_n(K), the 'CS 3-form over the n-th twisted sector', is not defined in any block. 'Any knot K' includes non-hyperbolic knots while the Lean structure requires 0 < totalVolume. The Lean ref is a structure carrying HasSum and absolute summability as fields, so the decomposition and convergence are assumed; the only construction is the trivial one (Phi_0 = Vol, Phi_n = 0). The q -> 1 claim has no q in the Lean.

## Suggested fix

Define Phi_n(K) and restrict to hyperbolic K, or reclassify as a conjecture.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Note (2026-12-07)

No honest definition makes this provable (see litlfred/qou#13017 body). Handed to thread "Critically audit and narrow the conjectures" for a kind change.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. The block is now `conj:volume-tower-decomposition` (a conjecture that says what is open), so the "or reclassified" branch of Done-when is met: `grep 'export default' mass-endomorphism/volume-tower-decomposition.ts` gives `conjecture({`. The open mathematics is tracked by qou-12ge (todo), the bean its `tracking` field names. Nothing is claimed proved here.
