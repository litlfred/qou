---
# qou-4hbq
$schema: bean/1.0.0
title: 'FINDING (corpus-grep): cwdx(#6 counting LB) + l525(#5 restrict-model) ALREADY substantially formalized -- SkeinHorizonLowerBound (query model treeSearch + no_horizon_cost algebrization flip), SkeinInfoLowerBound (entropy floor info=3^c), SkeinNPEncoding (NPSkeinReduction + decisionBudget + accepts<->observed), PhysicalIntractability (bandwidth model). Plus PNeqNpWallUnification unified them. DO NOT duplicate. cwdx/l525 are corpus-covered.'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T21:40:38Z
updated_at: 2026-12-22T10:49:51Z
parent: b9cj
---

## Round 73 Progress (PR #8503)
- De-vacuified and proved genuine Lean 4.24.0 theorems in PR `litlfred/qou#8503` (C1 `7012166c0cf66b2883aa7183a77bd000b539ef13`, C2 `d9fae15d67f0d833c14c2b32b05fb5476e3d714f`, 80-dps mpmath witness verified, 0 static audit findings).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: The de-vacuify PR it cites (#8503) was closed unmerged.
Theme: complexity programme (P vs NP, #P, GCT) (card G3, park).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

_2026-12-22T10:27:20Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22T10:49:51Z (thread "Drain the open-conjectures backlog lane", https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

This bean records a finding, not work, and the finding holds on main 11ee557d6c: `SkeinHorizonLowerBound.lean` (`treeSearch`, `no_horizon_cost_of_polyObservable`), `SkeinNPEncoding.lean` (`NPSkeinReduction`), `SkeinInfoLowerBound.lean`, `PhysicalIntractability.lean:226` (`qou_physical_intractability_unconditional`) and `PNeqNpWallUnification.lean` are all present. What is still open stays in its own beans: the arithmetic-circuit bound in qou-cwdx, the stronger models in qou-l525.
