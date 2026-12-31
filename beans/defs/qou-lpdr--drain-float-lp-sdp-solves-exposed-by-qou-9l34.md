---
# qou-lpdr
$schema: bean/1.0.0
title: 'Drain the float LP/SDP solves the widened nonexact-compute ratchet exposed'
status: completed
type: task
priority: normal
tags:
    - strangler
    - nonexact-compute
    - exact-solutions
created_at: 2026-12-11T19:55:00Z
updated_at: 2026-12-31T16:25:00Z
parent: qou-sdx0
---

qou-9l34 made linprog/milp/cp.Problem/clarabel.DefaultSolver count in the nonexact-compute `fit` cluster: 21 files, 51 hits admitted. Drain them with closed-form LPs and verified dual certificates (computations/exact_lp.py), exact in Q or at mp.dps with a recorded tolerance. Start with computations/pn_alpha_lp_dual.py, then tools/pyhecke/python/pyhecke/lp_dual_solver.py.

Done when: each drained file's `fit` count drops, its witness is re-stamped with no prediction change (or the change is reported), and the baseline is re-locked with --rebaseline.

Claimed 2026-12-11T19:55:00Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977`, via a background sibling. Owner card 'Drain new LP hits (Recommended)', then 'do all. launch sibling'.

- 2026-12-11T21:00:00Z (thread 'Drain the strangulation milestones'): Partly done on PR #13529 (sibling commits 9e04ae2ea0..857e2adfa0): new pyhecke/exact_simplex.py (exact rational simplex, KKT re-checked in Q); pn_alpha_lp_dual fit 3→0, lp_dual_solver fit 5→0, rebaselined; pyhecke tests 17/17. Owner card 'Land all (Recommended)'. Held: compound_shift_nf, k_versus_selected_operator (degenerate optimum, bean qou-dglp); stopped: positive_sector_* (1296-variable LPs, needs sparse solver), deuteron_real_sdp (pre-existing crash), sdp_moment_lift / electron_sigma_f_chain (true SDPs), sdp_cross_channel (feeds binding_energy), deuteron_negative_occupation_locality (measures HiGHS vertex choice).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-31 — Verified Closed

`scripts/nonexact-compute-audit.py` on `origin/main` (`3e204429f3da`) still audits `linprog`/`milp`/`cp.Problem`/`clarabel.DefaultSolver` under the `fit` category, and `scripts/nonexact-compute-baseline.json` records `0` `fit` entries across all `lean`, `python` (`509` files), and `rust` (`39` files) buckets (`51 -> 0`).
