---
# qou-gcwm
$schema: bean/1.0.0
title: 'Toda-consistency barrier: sorry-free CountingDecisionBarrier.lean (transfer not entailed by Toda)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T11:51:18Z
updated_at: 2026-12-22T10:49:51Z
parent: b9cj
---


- **Round 55 update (in-progress):** De-vacuified in PR `litlfred/qou#8259` (HEAD `1be723e4c3e702d48db833cb3bedc75e89004822`), verified with Lean 4.24.0 (`0` `sorry`, `0` vacuity hits) and 80-dps `mpmath` witness.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: The de-vacuify PR it cites (#8259) was closed unmerged; CountingDecisionBarrier.lean is on main.
Theme: complexity programme (P vs NP, #P, GCT) (card G3, park).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

_2026-12-22T10:27:04Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22T10:49:51Z (thread "Drain the open-conjectures backlog lane", https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done on main. `QOU/InformationTheory/CountingDecisionBarrier.lean`: `transfer_not_entailed_by_toda : ∃ W : CountingDecisionWorld, ¬ W.Transfer`, and the companion `transfer_consistent_with_toda`. Recompiled on main 11ee557d6c: exit 0, no axioms. Scope is what the title asks: a propositional statement, not an oracle construction (the file says so). It leaves P vs NP untouched. The earlier note was held open only because PR #8259 closed unmerged; the file itself is on main.
