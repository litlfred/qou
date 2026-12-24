---
# qou-s4mk
$schema: bean/1.0.0
title: 'Derive hw (tau mod h is the S_4 Markov trace) in HeckeTraceCommutator from Markov axioms'
status: completed
type: task
priority: normal
tags:
    - stabilization
created_at: 2026-12-23T00:30:00Z
updated_at: 2026-12-23T00:30:00Z
---

trace_brunnian4_exact assumes hw: pi(tau(word l)) = z0^(4 - ncyc(perm l)). Owner 2026-12-22:
no cited/temporary results. Plan: tau descends to A/(hA); s_i become involutions with the
braid relations, so words factor through S_4 = W(A_3) (SymmetricCoxeter.toPerm_bijective);
tau-bar is a class function (cyclic); evaluate on the cycle-type representatives with the
Markov property. Only 8 words of length 6 are used in the proof.

2026-12-23: claimed by the thread "Prove the Wulff stiffness limit" (session_01Qmmkt8B5tfg6onU4LmB8aA).

## Done

PR 18079 merged 2026-12-23: `markov_trace_cycles` (every n, any commutative ring) and the S4 corollary `trace_brunnian4_exact_markov`.
