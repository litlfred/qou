---
# qou-vvpi
$schema: bean/1.0.0
title: "Restate gb-residue-spectral-sum: the decomposition is assumed, not derived"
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

`prop:gb-residue-spectral-sum` (folio/quantum-observable-universe/mass-theory) has no narrative proof because its statement cannot be proved as written. Owner card 2026-12-07 ("Reclassify 12, bean the other 11", thread "Write mass-theory narrative proofs"): bean each of these; a statement change still needs the owner's OK on a card.

## Problem

The decomposition m = |int_A T_w| + sum_l r_l is a class field in Lean (spectral_decomposition) and `mass` is a free field; gradedTrace and residue are unrelated to tr_M. It conflicts with the mass definition |int_A rho(beta)| of prop:categorical-mass-markov unless sum r_l = 0. Residues depend on conj:gs-residue-at-root-existence, finiteness on conj:gs-spectral-sum-finite. 1/(q0 - zeta_l) is called a formal symbol in a Grothendieck group that is never defined, and the Lean residue drops that factor.

## Suggested fix

Reclassify as a conjecture, or as the definition of a multi-level mass. The only provable case is the classical limit (all residues zero).

## Done when

The statement is restated (owner card) or reclassified, and a `prf:` block is written for what is then provable, or the block is marked open with the reason.

## Outcome (2026-12-07)

Restated with owner approval and proved in litlfred/qou#13017 (merged).
