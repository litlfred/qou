---
# qou-9l34
$schema: bean/1.0.0
title: 'nonexact-compute audit is blind to linprog: LP solves never counted'
status: completed
type: bug
priority: normal
tags:
    - strangler
    - exact-solutions
created_at: 2026-12-11T16:40:00Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-sdx0
---

Found 2026-12-11 by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe) while working qou-ysqm.

`scripts/nonexact-compute-audit.py` has no LP or MILP names in any cluster (`fit` = minimize, curve_fit, lstsq, nnls, ...). A float64 `scipy.optimize.linprog` or `milp` solve is therefore invisible: the three qou-ysqm producers (`benzene_assembly_spine`, `co_bond_order_active_set`, `rho_k_h3a_lp_dual`) had 10 `linprog` calls between them and zero ratchet hits.

Fix: add `linprog` and `milp` (and float-returning cvxpy / Clarabel solves, if any) to a cluster, re-measure, and admit the widened detector's new counts with a `Strangler-admit: nonexact-compute <n> — detector widened` line (the strangler-guard designed admit). Measure the blast radius first and put it on a card: it is a tooling change, but it moves a strict ratchet.

Done when: a float64 `linprog` in `computations/` counts as a hit and the baseline carries the measured counts.

- 2026-12-11T19:30:00Z (thread 'Drain the strangulation milestones', session_01VQDpPg2RGjqg4fd6gi7hFe): done on PR #13529 (commit b5685c28c1). linprog and milp, plus cvxpy cp.Problem and clarabel.DefaultSolver, now count in `fit` (owner card 'Also cvxpy/Clarabel'). New owner-card-only `--rebaseline --admit` admitted 10 new files and 11 grown (51 hits), with a Strangler-admit line in the PR body. Gate green; KG PASS; strangler diff clean. Close when #13529 lands.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
PR #13529 is merged; scripts/nonexact-compute-audit.py on main lists linprog, milp, cvxpy cp.Problem and clarabel.DefaultSolver.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
