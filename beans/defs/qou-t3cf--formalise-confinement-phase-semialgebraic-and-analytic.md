---
# qou-t3cf
$schema: bean/1.0.0
title: Formalise the cited confinement-phase results (Tarski-Seidenberg boundary count, analytic stability index)
status: in-progress
type: task
priority: normal
tags:
    - braid-pullback-t3
    - cited-result-formalisation
created_at: 2026-12-15T17:55:00Z
updated_at: 2026-12-22T15:26:23Z
parent: qou-pcit
---

prop:confinement-phase-boundaries-semialgebraic cites Bochnak-Coste-Roy (Tarski-Seidenberg; semialgebraic subsets of R) for item 1 and Alizadeh-Haeberly-Overton 1997 plus the analytic implicit function theorem for item 2.

Done when: (1) item 1 is a Lean theorem for the confinement SDP with rational-in-q data, or the missing Mathlib piece (Tarski-Seidenberg over R) is named; (2) item 2 is a Lean theorem under the stated non-degeneracy hypothesis, or the gap is named; (3) conj:confinement-phase-boundaries keeps items 2, 4 and 5 open with this work item linked.

Issue #14939; owner card tap 17:28:42Z 2026-12-15.

- 2026-12-19 07:20Z: PR 15844 (head c62377b6ab): item 1 partial. PhaseBoundaryMinorZeros.lean proves a principal minor of a Laurent Gram matrix that is not identically zero has finitely many zeros on q > 1. Named gaps: loss of strict feasibility exactly on these sets (no Lean SDP definition); Tarski-Seidenberg missing from Mathlib. Item 2 (strict complementarity / implicit function theorem) not started.

- 2026-12-19: item 2 partial on PR 15844 (b90ea7c531): active support is constant on a preconnected phase under strict complementarity. Still open for item 2: analyticity of the optimiser in q (needs the analytic implicit function theorem for the KKT system; Mathlib has the C^1 implicit function theorem only, so this gap is named). Done-when (3) needs no edit while the conjecture keeps items 2, 4, 5 open.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-pcit` by the owner-approved 2026-11-22 rule (orphans get a topical epic): formalise a cited result; epic for results proved by citation. Old parent: none.

## 2026-12-22, claimed (round 5, lane N7)

Claimed by thread "Prove cited information and knot results in Lean" (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).
