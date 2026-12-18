---
# qou-6o9r
$schema: bean/1.0.0
title: 'Conjecture q-logarithm-exists: formalise the compositional inverse of exp_q in R[[y]]'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - tracking
created_at: 2026-12-08T00:01:17Z
updated_at: 2026-12-15T02:39:11Z
parent: qou-qx5g
---

Tracks conj:q-logarithm-exists (folio/quantum-observable-universe/quantum-observable-universes/q-logarithm-exists.ts, restated from prop: on 2026-12-08 after the proof-narrative-lean-equiv fail by agent:rc-drain-nz-2026-12-07). The statement is a classical fact (compositional inverse of a series with linear coefficient 1 over a commutative ring) and the narrative argument in rem:q-logarithm-exists-argument is complete; only the Lean is missing: QLogarithm.exists_in_shuffle_hopf proves inhabitation of an unconstrained record. Done when: Lean proves, over a CommRing R with coefficients e_n = 1/[n]_q! given (ring-first), existence and uniqueness of l in yR[[y]] with e(l(y)) = y, the two-sided inverse l(e(x)) = x, and the order-2/3 coefficients; the block returns to a proposition with a narrative proof and a passing agreement verdict.


2026-12-15: proved in ring-first Lean and restored to a proposition in PR #14560 (head ec28e7db, issue #14544); independent agreement verdict pass. Complete after merge.


2026-12-15: done; PR #14560 merged.
