---
# qou-2qt2
$schema: bean/1.0.0
title: 'R2-core opt 2: bar-symmetrization half — identity + bar-even-channel falsifier'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T11:48:24Z
updated_at: 2026-12-22T09:47:08Z
parent: b9cj
---

## Progress (PR #8191)
- [x] Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/ResurgenceCasoratianAndBarSymmetrization.lean` (`0` `sorry`, `0` `axiom`, `0 CRITICAL, 0 advisory` across all 7 static vacuity/borrowed-name audits) and wired into `QOU.lean`.
- [x] Verified exact rational witness in `computations/probes/resurgence-casoratian-and-bar-symmetrization.witness.json` (`scriptHash: 2c8e09c0d6af`, `scriptCommitSha: e9de8818430aa7aa5b7c9bf66d2b0bab443b968f`, `allPassed: true`, `0` raw `float64` fields).
- [ ] Awaiting Merge Manager merge of PR #8191 (`8351218487c53d0f60e66b9d4c335ccaab315d98`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
The progress notes citing PR #8191 refer to batch PRs closed unmerged; their Lean files and witnesses are not on main.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): see below.
Object is the alpha_EM R2-core loop measure, not the Q_beta ladder, so the D re-check does not touch it. R3 card proposes re-parenting it under the R2-core work.
Grouped under theme R3 (infrastructure, re-homing, closing); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-22 — re-homed (owner card R3)
Moved from qou-frzo to b9cj beside qou-5el3 (R2-core opt 1): its object is the alpha_EM loop measure, not resurgence.
