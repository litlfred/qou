---
# qou-khsd
$schema: bean/1.0.0
title: "Symmetric square of an SL(2) representation fails the gate, with no assumed input"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T09:55:00Z
updated_at: 2026-12-27T09:55:00Z
parent: qou-5vkl
---

`prop:knot-holonomy-self-dual-routes` assumes four facts about representations through SL(2) (self-duality, Sym^2 and duals, Frobenius-Schur types, even dimension of quaternionic simples) and its Lean composes them over an abstract model. Prove the conclusion directly: the symmetric square of a module with an invariant perfect symmetric or alternating form has a nonzero symmetric invariant form, over every nonzero commutative ring; the same for the trace-zero endomorphisms under conjugation, which covers PGL(2).

## Done when

- Lean without `sorry`; page changed.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.
