---
# qou-cdvx
$schema: bean/1.0.0
title: 'Triage the 19 producerless witnesses: write a producer, or retire — evidence per witness, no corpus-wide convention change'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T14:22:21Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-5vkl
---

In-progress in Round 102 PR litlfred/qou#8453.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work; its last in-progress note names a batch-round PR that was closed unmerged on 11-20/11-27, so that work is not on main. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 recount on main (Re-home orphan beans thread)

The 2026-08-30 triage (docs/audits/2026-08-30-orphan-witness-triage.md) and qou-nro6 settled the original 19: 2 got producers; 4he-binding-full-pipeline and canonical-mass-table-242ppb are owner-decision findings; 15 had no consumer and stay.

The audit now reports 89 ORPHAN, not 17. 35 of those were blind spots in the audit: atomic_write_json writers, .sage and .rs producers. PR 15833 fixes that, leaving 54. List: /mnt/project-files/bean-triage-2026-12-19/cdvx-orphans-2026-12-19.md.
- 48 of the 54 have no live reader.
- 6 are read by something live: 4he (Lean, known finding), canonical-mass-table-242ppb (known finding), and two composite-beta-error-split-* files read by the ACCURACY scorecard. Those two DO have a producer, composite_beta_error_split_probe.py, which builds the path with an f-string the audit cannot match; this is a remaining blind spot. markov-trace-two-row-tower-rust is read by crates/hecke-engine/scripts/attach_tower_trace.py. photon-stopping-depth-exact-n5 is cited by a FINDINGS.md.
- Recommendation, unchanged from the triage: no producers for the no-reader set. Retire them only by moving them to fsh-guts, never by deleting, and only on the owner's say-so.
