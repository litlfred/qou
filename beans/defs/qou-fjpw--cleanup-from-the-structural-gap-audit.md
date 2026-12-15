---
# qou-fjpw
$schema: bean/1.0.0
title: 'Cleanup from the structural gap audit'
status: todo
type: task
priority: medium
tags:
    - structural-gap-audit-2026-12-07
parent: qou-5vkl
created_at: 2026-12-07T21:10:00Z
updated_at: 2026-12-15T13:00:00Z
---

Gaps 15–18 (cleanup). (a) ~1 100 of ~1 260 KG Lean refs are validation not_checked; (b) AME2020 literals inside Lean (QOU/MassTheory/AmeBindingNotPairwise.lean, ameMap) cited in ACCURACY as a machine-checked reason: move to the comparison layer; (c) mirror placement A10 ruled Conditional 2026-12-05 but not wired; (d) 22 dangling uses[] targets (unital-groebner-bases:*, speculative-open-problems:*, sec:introduction-*).

Done when each sub-item is fixed or has its own bean.

Source: structural gap audit 2026-12-07 (thread "Audit QOU for remaining structural gaps"; doc https://claude.ai/artifact/P1Ajfn69jUYY4i5jsLomqk), read on main afc93dfbd. Owner 2026-12-07 21:02Z: "Make sure there's an agent dispatch to try to address these gaps and that they are in a milestone, one of the existing ones".

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.
