---
# qou-4b23
$schema: bean/1.0.0
title: 'Lean backing gap: second paragraph of prop:collision-no-metastability'
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-19T04:30:00Z
parent: qou-j79y
---

Block `knots-particles-confinement/collision-no-metastability`. Lean `QOU.Confinement.collision_no_metastability` (branch `claude/lean-backing-knots-1207`) states the first paragraph under the hypothesis that a bottom state z exists.

Missing: the claim that the hypothesis holds when the height is the crossing count and moves change one power by one (lowering every power to its least value never raises the count). Needs a concrete state space of braid words with powers and a proof of `IsBottom` for the crossing-count height.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

Done on main. `knots-particles-confinement/collision-no-metastability.lean` now proves the second paragraph: `crossCount_isBottom` (on integer power vectors with height the crossing count and moves changing one power by one, the zero vector is a bottom), and `collision_no_metastability` item (iv) gives the gap formula and the metastability criterion for that instance. Sorry-free; the block's authorNote (2026-12-08) records it. Checked against origin/main 0301dad66.
