---
# qou-asp7
$schema: bean/1.0.0
title: 'Lean: m-state Markov forcing z_m = q^m/[m]_q, 3-site braid relation, blocking-measure stationarity'
status: completed
type: task
priority: normal
created_at: 2026-11-30T13:20:00Z
updated_at: 2026-12-22T13:40:00Z
parent: qou-asep
---

Extend QOU/BraidsAndKnots/HeckeASEP.lean with the A6b, A1 and A3 identities, over a generic field (7c).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

_2026-12-22T10:28:22Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22T10:49:51Z (thread "Drain the open-conjectures backlog lane", https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

All three asked statements are proved, the first two for any number of states: `QOU/BraidsAndKnots/HeckeASEPMultiState.lean` (branch claude/project-thread-b1d7sm, commit f81747e27f). `cross_braid`, `weights_forced`, `markov_value` (s·[m]_q = q^m Σt), `blocking_stationary`. Over a commutative ring, not a field. No sorry; standard axioms. Close when the PR merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17226 (issue #17221). Owner tapped "Open it, merge when checked" (DR-1171).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed: PR #17226 merged 2026-12-22T13:37Z (merge commit f77aa590c3).
