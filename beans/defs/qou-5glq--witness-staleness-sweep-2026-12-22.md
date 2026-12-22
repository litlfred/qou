---
# qou-5glq
$schema: bean/1.0.0
title: 'Witness staleness sweep on main (2026-12-22): refresh mechanical drift, bean every producer that fails'
status: in-progress
type: task
priority: high
tags:
    - stabilization
created_at: 2026-12-22T15:42:41Z
updated_at: 2026-12-22T15:42:41Z
parent: qou-trd0
---

Drain-manager batch for lane D2-10v9-part1 (thread "Close the nuclear named-choice gaps"; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

1. Refresh the four witnesses found stale in PR litlfred/qou#17378: l1-ceiling-d-frame-remeasure, electron-mass-origin, qbeta-binding-law-options, qbeta-network-dispersal-threshold. A value that moves is reported on the PR and on every bean that cites it.
2. Run scripts/staleness-gates.sh on main. Refresh each witness whose drift is mechanical (producer re-run reproduces every value). For each producer that fails to import or run, file a child bean here.
3. Run scripts/precision-gates.sh for float64 regressions since qou-tfe7 / qou-q5pf.

## Done when
All mechanical drift is refreshed in merged PRs, and every failing producer has its own bean.
