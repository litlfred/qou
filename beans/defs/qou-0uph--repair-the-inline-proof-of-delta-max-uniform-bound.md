---
# qou-0uph
$schema: bean/1.0.0
title: "Repair the inline proof of delta-max-uniform-bound"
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

`prop:delta-max-uniform-bound` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

The Lean returns a hypothesis field of OperatorNormBound, so it proves nothing. The statement's inline Proof: Step 2's 'hbar_q^{-1} per level, absorbed by the trace' is asserted; Step 3 ends at 2 d_q ||rho||_op but the result carries a factor m^(0)(rho_free) no step introduces; Step 4 cites a Kassel-Turaev proposition not held in library/ (already flagged in an authorNote). The 'canonical scale' section evaluates at the muon-pinned q0 with MeV calibration.

## Suggested fix

Fix Steps 2-4 (or weaken the bound to what they give), move the q0/MeV section to a remark, then write the proof block.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Result

Done in litlfred/qou#12946 (merged 2026-12-07): statement restated to what is provable (owner card "Approve all 28 as drafted", 15:44Z) and a prf: block written.
