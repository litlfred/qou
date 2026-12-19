---
# qou-nro6
$schema: bean/1.0.0
title: 'Tier-A producerless witnesses: write producers for the 4 paper-consumed ones (2 are computation.witness manifest contracts)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T14:40:52Z
updated_at: 2026-12-19T15:50:00Z
parent: qou-5vkl
---


## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 — last of four addressed (Re-home orphan beans thread)

Re-measured on main. Three of four were done by 2026-08-30 (`hecke-core-symbolic-migration` and `whitehead-volume-identification` have producers; `canonical-mass-table-242ppb` is `auditOnly`). The fourth, `4he-binding-full-pipeline`, gets `auditOnly` in PR 15843, following the tier-A audit's own recommendation. No number changed. The paper registry stopped reading it on 2026-08-19, and the Lean cites only its divergence. Close this bean when PR 15843 merges. The mpf recompute of the 4He tower stays optional, for anyone who needs its digits.

## 2026-12-19 closed

PR 15843 merged: the auditOnly flag is on the 4He pipeline witness, so all four Tier-A witnesses are addressed.
