---
# qou-kc16
$schema: bean/1.0.0
title: 'Formalise the real form −cos(kπ/m) of the Coxeter geometric representation'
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

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/braids-and-knots/coxeter-geometric-representation-real-form (rem). Lean QOU.Machinery.CoxeterParabolic.coxeter_geometric_representation works over AlgebraicClosure ℚ with a chosen primitive 2m-th root of unity. The real specialisation is cited (humphreys1990 §5.3–5.4), not formalised. Per the transcendental rule the cos step is the one archimedean step.

## Done when

Lean (archimedean step in QOU/Transcendental) proves the real specialisation; the remark cites it.

## Fill-lean 2026-12-11 (qou PR #13695, branch claude/fill-lean-F2-2026-12-11)

Proved: prop:coxeter-geometric-representation-real (generic construction over a CommRing in QOU/Core/CoxeterGeometricGeneric.lean; -cos(pi/m) as one T3 step; positive definiteness on finite-bond planes).

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
