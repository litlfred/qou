---
# qou-3ir7
$schema: bean/1.0.0
title: 'Biane Thm 1: prove Kerov''s product formula for the transition measure agrees with Biane''s eq. (1.1)'
status: completed
type: task
tags:
    - cited-result
created_at: 2026-12-23T23:46:22Z
updated_at: '2026-12-27T15:40:00Z'
parent: qou-5vkl
---

Found while checking qou-wym2 (Biane 2000 Thm 1, proved on main in PR 17653). The Lean defines the transition measure by Kerov's product formula, not by the paper's equation (1.1), and no Lean proof shows the two agree. Done when: a Lean theorem proves they agree for every Young diagram, with no sorry, over the rationals or a commutative ring, and the Cited-result docstring of BianeTheorem1 cites it. Lean only; no prediction. arXiv math/0006111v2 pp. 2–4.

## 2026-12-23 23:48Z claimed
Thread "Complete the mass theory results, I–P", https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p

## 2026-12-23 23:55Z reassigned (swarm manager)
Duplicate work: "Work the backlog, lane 2 of 3 (evening)" had already proved at 23:11Z that Kerov's formula is the only solution of Biane's eq. (1.1) (issue https://github.com/litlfred/qou/issues/18566); its independent reading is still to come. Lane 2 holds this bean. "Complete the mass theory results, I–P" releases it.

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.

## 2026-12-27 14:30Z
Proof on main: `equation_iff_eq_transitionMeasure` (PR #18582, no sorry). PR https://github.com/litlfred/qou/pull/20783 adds the citation to `BianeTheorem1`'s docstring, the last Done-when item. Complete when it merges.

2026-12-27T15:40:00Z (thread "Drain stability beans, slice 1"): completed. Landed on main via PR #20783 (rebase-merged 14:48Z).
