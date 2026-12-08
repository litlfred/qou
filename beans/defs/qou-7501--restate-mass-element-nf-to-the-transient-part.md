---
# qou-7501
$schema: bean/1.0.0
title: "Restate mass-element-nf to the transient part"
status: completed
type: task
priority: normal
tags:
    - narrative-proof
    - owner-statement-fix
created_at: 2026-12-07T15:00:00Z
updated_at: 2026-12-07T17:40:00Z
parent: qou-uisz
---

`prop:mass-element-nf` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

(a) a_0 = 0 is shown only for the transient part (it lies in ker tau_0); the descended part at level 0 is gamma itself, and the electron table says a_5 includes the descended part. (b) Equal coefficients on sigma_0/sigma_1 and L+/L- need a swap symmetry of beta that nothing derives. (c) a_1, a_3, a_5 > 0 rests on electron numbers at the muon-pinned q0. (d) 'the descent involution at level n kills degree <= (n-1) mod 3' is asserted. (e) conj:mass-endomorphism supplies none of (a)-(d). The Lean class HeckeMassNF takes the claim as fields and has no instance.

## Suggested fix

Restate to the transient part with the symmetry as a hypothesis; drop the positivity claim or move it to a remark.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Result

Done in litlfred/qou#12946 (merged 2026-12-07): statement restated to what is provable (owner card "Approve all 28 as drafted", 15:44Z) and a prf: block written.
