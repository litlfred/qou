---
# qou-y3q5
$schema: bean/1.0.0
title: 'Conjecture q-logarithm-unique: state and prove uniqueness of the q-logarithm primitive with a non-self-assuming rigidity'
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

Tracks conj:q-logarithm-unique (folio/quantum-observable-universe/quantum-observable-universes/q-logarithm-unique.ts, restated from prop: on 2026-12-08). Verdict agent:rc-drain-nz-2026-12-07: prim_rigid is self-assuming (log_q itself meets its antecedents, so it forces log_q = 0), and 'primitive' is encoded as coprod x = (x, x), not Δx = x⊗1 + 1⊗x. Done when: in a real (graded, connected) bialgebra H_q with primitivity Δx = x⊗1 + 1⊗x, Lean proves that the primitive log_q with the stated normalisation (pairing with exp_q / degree-one coefficient) is unique, from hypotheses log_q does not trivially satisfy; or the claim is refuted.


2026-12-15: proved in ring-first Lean and restored to a proposition in PR #14560 (head ec28e7db, issue #14544); independent agreement verdict pass. Complete after merge.


2026-12-15: done; PR #14560 merged.
