---
# qou-9aor
$schema: bean/1.0.0
title: 'Issue #10300: Bond rule for any number of particles: what holds, and why the three-particle rule stops at N=3'
status: in-progress
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-27T14:15:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10300 (no bean was named in it).
Merged PRs that reference it: #10301, #10384.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Tracking issue for the chain confinement ILP (reading 3) beyond three particles.

The three-particle bond rule `ChainLocalDP.bondPair` says one of each adjacent pair (m_i, m_{i+1}) equals 2. It does **not** extend to N=4. Exact characters at the 50-digit proton q0 show:

| N | optimum |
|---|---|
| 3 | 30 |
| 4 | 36 at (3,3,3,3;1,1,1) |
| 5 | 50 |
| 6 | 60 |
| 7 | 70 |
| 8 | 80 |

The N=7 and N=8 values were computed with k = 3 only.

Other measured facts:

- Feasibility does not depend on k for N = 3 to 6.
- The feasible set is (N−1)-window-local, and no adjacent-pair rule describes it.

Scope:
- Lean: the parts of the N=3 argument that hold for every N.
- Lean: the ILP optimum, given feasibility facts as hypotheses.
- An exact transfer-matrix probe whose cost is linear in N.

Open gaps:
- Prove k-independence.
- Prove the N=5,6 next-level facts that are currently stated as hypotheses.

Project thread: https://claude.ai/code/project/chan_01H9cBvdoT3vcjHkS7QAyTqg?thread=cmsg_01H9cBvdoT3vcjHkS7QAyTqg1dRDSQD8vXzbHxbibuT7G8

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. Done: #10301 (Lean for the N-general parts, ILP optimum from feasibility hypotheses, linear transfer-matrix probe), #10384 (k-independence near q = 1 reduced to valuation gaps). Open: prove k-independence in general (measured only for N = 3..6, gaps are hypotheses) and the N = 5, 6 next-level facts.

## 2026-12-15 — re-checked against merged PRs (milestone drain, batch D)
The issue was already checked against its merged PRs in the 2026-12-05 triage (comment on the issue), and its open items still stand. No PR merged since then settles them. Stays todo; the issue stays open.

_2026-12-23T12:38:58Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

2026-12-23 (thread "Drain the open-conjectures backlog lane"), claimed. Re-measured on main 1fbf694220 and after.
What holds for every N on main: QOU.Core.BondRuleGeneralN (window correction for involutive bond words, sign just above 0 over an ordered commutative ring, and not_twoLocal_of_witnesses: no site-and-pair rule fits a set holding [1,1,1] and [2,1,3] but not [1,1,3]); QOU.Confinement.ChainILPOptimum (floor, next level, optimum from feasibility hypotheses, any N); QOU.Confinement.KIndependenceNearOne (sign agreement near q = 1 given the valuation gaps).
Why the rule stops at N = 3: not_twoLocal_of_witnesses, with the four-particle witnesses from exact characters at q0.
Still open: (a) the valuation gaps behind k-independence near q = 1, which are exact per-N Hecke character computations (symbolic in h, no q0); (b) the N = 5, 6 next-level facts, which are evaluations at the calibrated q0 and so stay hypotheses by the rule that measured values enter no proof.
Next: KIndependenceNearOne is stated over [Field K]; restate it over an ordered commutative ring (owner rule 2026-12-23 "If a proof is over a field, reprove COMMRING r"), then attack (a) at N = 3, 4.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

2026-12-23: local branch ring-followups bf5302345b restates KIndependenceNearOne over an ordered commutative ring (no division: the interval (0, ε) becomes 0 < x ≤ 1 with B x < |r 0|). Waiting on an owner card before a PR. The valuation gaps (item a) are not started.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

2026-12-24: the ring restatement of KIndependenceNearOne is on main (PR #18405, over an ordered commutative ring). Still open: (a) the valuation gaps behind k-independence near q = 1 (exact per-N Hecke character computations), and (b) the N = 5, 6 facts, which are evaluations at the calibrated q₀ and so stay hypotheses.

## 2026-12-27 14:15Z claimed
Claimed by thread "Drain stability beans, slice 1 of 5" (session https://claude.ai/code/session_0151ZZJyVQNUCLte9TYHMrta). Earlier claims had no bean update for more than 48 h; taken over per the stalled-claim rule.
