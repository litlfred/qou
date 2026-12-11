---
# qou-1kfi
$schema: bean/1.0.0
title: "Make knot-indexed-convolution-grid well-posed: define the placement depth of an operation"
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

`prop:knot-indexed-convolution-grid` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

'Operational non-tensor product linking two morphisms' and what it means for an operation to occupy an (n, K) stratum are not defined. The Lean theorem holds by definition because placement_depth is the constant 0, while the block's table puts Vol at depth 2 and CS / the zeta5 trilog at depth 3; def:hq-bi-filtration says tr_M preserves depth. The Lk_R rows cite conj:categorical-linking-operation and conj:categorical-higgs-mechanism; uses[] is empty.

## Suggested fix

Define an operation's placement depth (e.g. the depth of its output on depth-0 input), drop or mark the conjectural rows, then prove.

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Result

Done in litlfred/qou#12946 (merged 2026-12-07): statement restated to what is provable (owner card "Approve all 28 as drafted", 15:44Z) and a prf: block written.
