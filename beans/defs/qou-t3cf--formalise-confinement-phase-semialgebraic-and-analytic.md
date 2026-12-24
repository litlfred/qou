---
# qou-t3cf
$schema: bean/1.0.0
title: Formalise the cited confinement-phase results (Tarski-Seidenberg boundary count, analytic stability index)
status: completed
type: task
priority: normal
tags:
    - braid-pullback-t3
    - cited-result-formalisation
created_at: 2026-12-15T17:55:00Z
updated_at: 2026-12-23T03:02:45Z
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

## 2026-12-22, both items proved in Lean on branch claude/project-thread-g0novz (not merged)

- `QOU.Confinement.confinement_phases` (`QOU/Transcendental/Confinement/ConfinementPhases.lean`) states both items.
- Item 1: Tarski-Seidenberg is proved over an ordered commutative ring (`QOU/RealAlgebraic/`), with the real line as an instance; `finite_frontier_strictlyFeasible` gives finitely many boundary points of strict feasibility.
- Item 2: the analytic implicit function theorem (`exists_analyticAt_implicit`) applied to the optimality system of a semidefinite program in a star algebra with a positive faithful trace.
- Done-when (3): the conjecture keeps items 2, 4 and 5 open; no edit needed.

Not formalised, and said on the block: that a sum of matrix blocks with the matrix trace is such an algebra, and that the strictly feasible set is open.

Overlaps PR 15844 (item 1 partial, now has merge conflicts). Opening the PR waits on the owner's card.

- 2026-12-22 18:1xZ: PR litlfred/qou#17454 (issue 17453, head bdeb8197ae) carries this result with its Lean proof. Owner card tap 17:51:12Z, "Open it, merge when checks pass". KG check, 14 ratchets and paper preflight pass; handed to the merge steward. Close on merge.

- 2026-12-22 18:33Z: merged to main in PR litlfred/qou#17454 (63ede02c94). Done.

## 2026-12-23T00:04:40Z ("Complete the Standard Model and isotope results", round-5 lane F5)
2026-12-22/23 lane R5-F5 (thread 'Complete the Standard Model and isotope results', session https://claude.ai/code/session_01Qmmkt99DZVRJ9YToqkhZCf): the two parts left out are now Lean, local commit 269f0cc90a on claude/project-thread-khtbm3: isOpen_strictlyFeasible (q-independent equations, continuous entries), isPositiveTrace_opTrace + isPositiveTrace_piTrace (basis-free operator blocks), analyticOnNhd_of_nondegenerate_blocks; confinement_phases has all four parts; proof block added; strangler clean, KG PASS. PR waits for an owner card.

## 2026-12-23T03:02:45Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR 17817 merged 2026-12-23 02:54Z: openness and the operator-block instance proved; prop:confinement-phase-boundaries-semialgebraic is proved with nothing cited.
