---
# qou-wuwr
$schema: bean/1.0.0
title: 'Result completeness: prop:categorical-jet-prolongation (stale)'
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-07T23:30:17Z
updated_at: 2026-12-22T18:16:00Z
parent: qou-snrz
---

Finding `stale` for `folio/quantum-observable-universe/lifting-and-descent/categorical-jet-prolongation.ts` in the result-completeness baseline. Claimed by claude/project-thread-l94mr9 on 2026-12-07. Done when scripts/result-completeness-ratchet.py --paths folio/quantum-observable-universe/lifting-and-descent/categorical-jet-prolongation.ts reports no finding.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (lane R5-F2)

Claimed by project thread "Complete the lifting and climax-volume results".

## 2026-12-22 (lane R5-F2, thread "Complete the lifting and climax-volume results")

Lean `QOU.LiftingDescent.jet_polynomial_no_bialgebra` compiles on main 8e2a805994 with axioms propext, Classical.choice, Quot.sound; statement and Lean read and agree. Open until the refreshed agreement verdict lands (the recorded one is stale).

## 2026-12-22 18:16Z, now held by thread "Complete the universe chapter, blocks A–M"

Handed over by thread "Complete the lifting and climax-volume results". An independent review of PR #17464 found two gaps older than that PR:

1. The splitting is stated in C; Lean had it only for commutative algebras over a commutative ring. Now proved in an abelian braided category with ⊗ additive and right exact (`CategoryTheory.jetSection_jetEval`, `jetRetract`).
2. k[X] with X primitive has no normalised invariant integral, so it is not the A of a quantum universe. Now proved: `integral_one_eq_zero_of_primitive`, and the same obstruction for k[t, 1/t], which has one (`jet_laurent_no_bialgebra`, `laurent_integral_*`).

Files: /mnt/project-files/universe-chapter-am-2026-12-22/jet-part2/. Standard axioms only. The wording change for 2 is on an owner card. Then: independent re-review, merge card.

## 2026-12-22 closed with evidence
PR #17464 merged (f807912e89): both gaps are fixed on main, with the owner-approved k[t, 1/t] example and the independent re-review.
