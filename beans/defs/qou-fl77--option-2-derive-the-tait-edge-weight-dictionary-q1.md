---
# qou-fl77
$schema: bean/1.0.0
title: 'Option 2: derive the Tait-edge weight dictionary (q^{±1})'
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:14Z
updated_at: 2026-12-22T23:28:00Z
parent: b9cj
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/12021 (#12021). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

_2026-12-22T18:15:34Z_ — Claimed by pr3-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PROVED in Lean, not yet on main. Prior work: PR #12022 (merged 2026-12-05) derived the weight on paper with a numerical oracle and said Lean was not included. New files `QOU/Core/TaitEdgeWeight.lean` and `TaitEdgeWeightTests.lean`, over any commutative ring, standard axioms only: with q = A^2, a Tait edge of sign s has weight q^s (`stateWeight_eq`); for every loop value d the bracket is the random-cluster sum with edge weight d q^s and Q = d^2 (`bracket_eq_potts`); one-loop states are exactly the spanning trees (`loops_eq_one_iff`); at d = 0 the bracket is the weighted spanning-tree sum (`bracket_zero`). Tests: loops traced on the planar diagram agree with the Tait-graph count in all 16 (figure-eight) and 64 (Borromean) states, and at d = 0 the bracket is 5 and 16. Not proved: Euler's formula for a general planar diagram (the loop count is a definition, checked on these two diagrams), and which q the paper means (q = A^2 is the choice made here). Patch: /mnt/project-files/open-conjectures-lane/tait-edge-weight.patch. Needs an owner card before a PR.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved one PR with both results (issue #17575), 2026-12-22 20:15Z; opens after the two PRs before it on the same branch.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17702 opened.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done: the weight of a signed Tait edge is on main (PR #17702, merged 2026-12-22 23:26 UTC, issue #17575, DR-1914).
