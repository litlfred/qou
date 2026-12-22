---
# qou-fjpw
$schema: bean/1.0.0
title: 'Cleanup from the structural gap audit'
status: completed
type: task
priority: medium
tags:
    - structural-gap-audit-2026-12-07
parent: qou-5vkl
created_at: 2026-12-07T21:10:00Z
updated_at: 2026-12-22T11:59:21Z
---

Gaps 15–18 (cleanup). (a) ~1 100 of ~1 260 KG Lean refs are validation not_checked; (b) AME2020 literals inside Lean (QOU/MassTheory/AmeBindingNotPairwise.lean, ameMap) cited in ACCURACY as a machine-checked reason: move to the comparison layer; (c) mirror placement A10 ruled Conditional 2026-12-05 but not wired; (d) 22 dangling uses[] targets (unital-groebner-bases:*, speculative-open-problems:*, sec:introduction-*).

Done when each sub-item is fixed or has its own bean.

Source: structural gap audit 2026-12-07 (thread "Audit QOU for remaining structural gaps"; doc https://claude.ai/artifact/P1Ajfn69jUYY4i5jsLomqk), read on main afc93dfbd. Owner 2026-12-07 21:02Z: "Make sure there's an agent dispatch to try to address these gaps and that they are in a milestone, one of the existing ones".

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — sub-items re-checked; (a) and (d) filed as their own work items (lane D4, thread "Drain the stability backlog chores", qou-sfms)

Done-when: each sub-item is fixed or tracked by its own work item. On qou main `11ee557d6c`:

- (a) partly fixed by PR #13223 (`lean-validation-sync.py`, leanok 109 → 257). The rest (951 blocks + 46 unresolvable refs) is filed as `qou-c69j`, using the audit's ready-to-file text.
- (b) `AmeBindingNotPairwise.lean` is symbolic and the AME check lives in `computations/ame_binding_not_pairwise_check.py` (#13223). **Still open:** `ACCURACY.md:1024` (template `scripts/templates/accuracy-scorecard.md.tmpl:326`) still says the module *"Proves from B(²H), B(³H), B(⁴He) that … b₃ ≠ 0"*. That is content wording and needs an owner card.
- (c) fixed by #13223 (A10 wired into `scorecard_epistemic_status.py`).
- (d) one real case repointed by #13223. The 11 manifest-label edges are filed as `qou-8089`.

This work item stays open only for (b)'s ACCURACY wording, which goes on an owner card.

2026-12-22: (b) owner card "Fix all three"; ACCURACY row reworded in PR #17205. Completes on merge.

2026-12-22: PR #17205 merged: (b) ACCURACY row reworded. With (a) and (d) tracked as qou-c69j and qou-8089 and (c) fixed, every sub-item is fixed or tracked. Status → completed.
