---
# qou-sbd4
$schema: bean/1.0.0
title: "Restate confinement-nf-partial-proof over the actual operator-selection LP"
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

`prop:confinement-nf-partial-proof` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

(a) T1 needs 'tight constraint => positive dual price', which is strict complementarity (Goldman-Tucker), not complementary slackness; the Lean class assumes it as an iff, and its 'maximizer' is an arbitrary element. (b) T1/T3 use an LP over partitions with sum t <= 1; prop:operator-selection-lp is over the n! basis with sum x = n_target > 0, so t = 0 is not feasible and there is no constraint indexed by lambda*. (c) The Sub-lemma 2.1 class requires beta_pole <= alpha + Delta + gap for all reals and can have no instance, so Lean T2 is vacuous. (d) The block already has an inline Proof section; a proof block would need stem confinement-nf-partial-proof-proof.

## Suggested fix

Restate as a conditional result over prop:operator-selection-lp with strict complementarity as a named hypothesis.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Result

Done in litlfred/qou#12946 (merged 2026-12-07): statement restated to what is provable (owner card "Approve all 28 as drafted", 15:44Z) and a prf: block written.
