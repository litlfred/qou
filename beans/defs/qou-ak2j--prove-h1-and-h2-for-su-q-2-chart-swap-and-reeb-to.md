---
# qou-ak2j
$schema: bean/1.0.0
title: 'Prove (H1) and (H2) of conj:reeb-u1-chart-swap for SU_q(2)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - quantum-observable-universes
created_at: 2026-12-11T00:56:48Z
updated_at: 2026-12-27T01:10:00Z
parent: b9cj
---

Owner card 2026-12-11 (verbatim): "Yes, full conjectures (Recommended)". prop:reeb-u1-chart-swap was the transitivity of its hypotheses (H1) (chart-swap subgroup = T_q) and (H2) (Reeb-flow subgroup = T_q). It is now conj:reeb-u1-chart-swap, which asserts (H1) and (H2).

## Task

Formalise SU_q(2), its projective quotient G_q/T_q and the image of T_q in Aut(P(V)), and derive (H1) and (H2). The heuristic in the block uses the classical torus weights ±1/2 of x and y.

## Done when

(H1) and (H2) are proved with a narrative proof and Lean, and the block returns to a proposition by owner card.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

2026-12-26: claimed by thread "Drain the exposition backlog lane" (https://claude.ai/code/session_01Qmmkt6oyMs5hky7zCh9q6w), branch `claude/chart-swap-torus`.

2026-12-26: proved for SU_q(2) in PR #20264 (issue #20263), approved by litlfred, waiting for the merge manager. Close when it merges.

2026-12-27: PR #20264 is merged. The block is `prop:reeb-u1-chart-swap`, proved. Done.
