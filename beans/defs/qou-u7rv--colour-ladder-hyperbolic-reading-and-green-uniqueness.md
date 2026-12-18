---
# qou-u7rv
$schema: bean/1.0.0
title: 'Formalise the hyperbolic right-triangle reading of c_k and uniqueness of the decaying Green function on Z'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-15T16:00:00Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/braids-and-knots/colour-ladder-massive-kenyon-chain-geometry (rem). The hyperbolic right-triangle reading of c_k and the uniqueness of the decaying Green function g(x) = q^{-|x|}/h on Z are argued in the remark but not in Lean. The existence identities are proved in colour_ladder_massive_kenyon_chain (TriangularStrip.lean).

## Done when

Lean proves both statements (ring-first where possible; any archimedean step in QOU/Transcendental) and the remark cites the declarations.

## Fill-lean 2026-12-11 (qou PR #13695, branch claude/fill-lean-F2-2026-12-11)

Proved: prop:colour-ladder-green-function-unique (green_unique, bounded hypothesis) and prop:colour-ladder-hyperbolic-right-triangle (hyperboloid model, one T3 step).

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
