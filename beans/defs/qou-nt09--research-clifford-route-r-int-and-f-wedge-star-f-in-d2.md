---
# qou-nt09
$schema: bean/1.0.0
title: 'Research: a Clifford-type structure on D so that R_∫ and F∧⋆F appear at order two'
status: todo
type: task
priority: normal
tags:
    - named-choices
    - gravity
created_at: 2026-12-04T16:05:00Z
updated_at: 2027-01-02T10:17:50Z
parent: qou-nt07
---

Owner card 2026-12-04 15:54Z, "Both: restate now, research". The canonical action is now tr(L_q) + tr(q·R_∫) (PR #11326): the gravity summand is added (N28) because D_∇ = q⁻¹∇ + ħ_q ι_ξ∇ does not depend on ∫_A, and tr(D²) is linear in curvature. Classically the Lichnerowicz formula D² = ∇*∇ + Scal/4 produces scalar curvature at order two from a Clifford action. Question: is there a Clifford-type datum on D_∇ (built from ∫_A, e.g. through the Frobenius pairing or the antipode) under which R_∫ appears in D², and F∧⋆F at order two? If so, N28 shrinks to a reading and the gauge variational equation gets its quadratic term from the action itself.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: Canonical action restated as tr(L_q) + tr(q·R_∫) (a414bbfbd5, PR #11326); the gravity summand is a named choice (N28).
Still open: A Clifford-type structure on D giving R_∫ and F∧⋆F at order two (research).


- Closed via PR #15214 merged onto `origin/main @ 4c0a8491d8b` (2026-12-16T16:28:06Z).

## 2027-01-02 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2027-01-02 (Bring worker, qou-vwl3; session_01EucfRpmx5vQ5s5BZrP4uTV): REOPENED. It was closed by batch PR #15214, which split D^2, while its own 2026-12-15 entry says 'Still open: a Clifford-type structure on D giving R_int and F wedge star F at order two'. Partial answer, proved in Lean (QOU/BraidsAndKnots/TwistedDiracPlaquette.lean, PR #22803): for the book's curved Hodge-Dirac operator (curved-hodge-dirac-square), whose curvature block is already the cellular Clifford multiplication by F, tr D^2 contains no curvature (the blocks are off-diagonal), and tr D^4 contains 2 tau(F'F) = 2 Sum_faces (2 - 2 Re H), the U(1) Wilson plaquette action (abelian phases, twisted-plaquette-curvature). So no at order two, yes at order four. The R_int half is not addressed. Stays open.
