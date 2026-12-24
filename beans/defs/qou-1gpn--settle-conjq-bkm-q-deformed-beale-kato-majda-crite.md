---
# qou-1gpn
$schema: bean/1.0.0
title: 'Settle conj:q-bkm: $q$-deformed Beale--Kato--Majda criterion'
status: completed
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:34Z
updated_at: 2026-12-22T22:31:00Z
parent: b9cj
---

Tracking bean for the conjecture block conj:q-bkm in the mechanics-of-the-aether chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

_2026-12-22T16:09:26Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

SETTLED AT FINITE RANK in Lean, not yet in a PR (patch: /mnt/project-files/open-conjectures-lane/q-bkm-finite-rank.patch). `QOU/Transcendental/FluidDynamics/FiniteRankQNavierStokes.lean` and the one-theorem files under `FiniteRankFlow/`. On a finite-dimensional space of divergence-free 1-forms, with v' = β(Dv, v) - νLv, β any bilinear Lamb term, L >= 0, ν >= 0: `bkm_criterion`, a solution on [0,T) extends past T iff ∫|Dv| < ∞. The iff has content: `blowup_solves` and `blowup_not_extends` give v = 1/(1-t). `global_solution`: if ⟪β(ω,v),v⟫ = 0 there is exactly one solution for all time, smooth, energy non-increasing, so the integral is always finite, which is the block's second sentence. Axioms propext, Classical.choice, Quot.sound. Why finite rank is the natural case: the snake identities make the aether dualizable, so a realisation in vector spaces is finite-dimensional. STILL OPEN: the compressible system of def:q-navier-stokes (variable density, quantum potential, viscous stress), infinite-dimensional realisations, and any bound uniform in the rank. The old class `QBKMContext` assumes both directions and should be retired when the block is updated (owner card needed).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Included in the owner card of 2026-12-22 on the dilogarithm limit, as a Lean-only part.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved (card tap 17:51:27Z 2026-12-22, "Open it, make it a theorem"). The PR is prepared (patch: /mnt/project-files/open-conjectures-lane/pr2-dilogarithm-theorem.patch) and opens when #17444 merges, because both use the same branch. Complete this bean when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17630 open (issue #17545), owner approved; complete when it merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: PR #17630 merged 2026-12-22T22:20Z (merge commit 5de19e5b9c).
