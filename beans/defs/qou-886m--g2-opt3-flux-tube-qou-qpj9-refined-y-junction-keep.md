---
# qou-886m
$schema: bean/1.0.0
title: 'G2-opt3 (flux-tube qou-qpj9): refined Y-junction keeping the gluon strand (repair of the #4614 3->2 torus negative).'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-qcd
created_at: 2026-08-02T20:19:13Z
updated_at: 2026-12-16T17:44:53Z
parent: qou-8lxd
---

## Progress Note (2026-11-16)
- Formalized G2-opt3 refined Y-junction keeping the gluon strand (3-arm total Casimir 4/3 + 4/3 + 3 = 17/3, pairwise singlet attraction sum -1/6 - 3/2 - 3/2 = -19/6, and 120-deg Steiner junction balance) in `QOU/Eightfold/BringThetaBruhatAndMesonH3.lean` (`refined_y_junction_gluon_strand_casimir_certificate`) + 50-dps probe `bring_theta_bruhat_and_meson_h3_probe.py` (PR `litlfred/qou#8163`, head `bc5c91877bf9516be8cbcc8cd12c1a6501a5e983`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8163, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

- **Completed (2026-12-16T17:44:53Z)**: Merged in `litlfred/qou#15251` (`origin/main @ 9f251112c28`, owner Option 1 approval).
