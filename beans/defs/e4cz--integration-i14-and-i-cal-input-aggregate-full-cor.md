---
# e4cz
$schema: bean/1.0.0
title: 'Integration: I14 and I-cal-input aggregate full-corpus re-runs'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-06-21T21:41:08Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-trd0
---

## I14 half ANSWERED 2026-08-21 (PR #5373)

This bean carries the re-scope the watcher queue asked for
(`compute-integration-watcher-queue.json` entry `63a90056cb57`, converted
here). The I14 leg is now measured; the I-cal-input leg is untouched.

**The queue's own note was stale, in the direction of an all-clear.** It read
"scans only 32 files, PROV_MISSING=0, completeness 1.000 ... UNSURE/STALE".
The scan root has since been widened (`(HERE.parent).rglob("*.witness.json")`
walks the whole compute tree), so the audit DOES now produce a full-corpus
figure and the finding is real:

```
total scanned          : 2682
PROV_OK                : 2325
PROV_AUDIT_EXEMPT      :   74
PROV_EXEMPT_NO_READER  :  227
PROV_EXEMPT_ACKNOWLEDGED:   3
PROV_MISSING           :   52   (55 before this PR's drain)
PROV_PARSE_ERROR       :    1
completeness ratio     : 0.980
```

Neither the dashboard's old "26 of 707" nor the local "0 of 32" is the current
number. Do not quote either.

**The committed audit witness was also stale** — 2026-08-01, recording
`total_scanned 2296 / prov_missing 10`. So the class grew 10 -> 55 with nothing
observing it, because the audit is in no gate array and no workflow. Third
instance of the qou-j6gb pattern.

Live tracker for the drain + the wiring decision: bean `qou-7aum`.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Exact-arithmetic or witness-hygiene drain: non-math, but multi-file. Grouped on round-3 card R3-C (witness and exact-arithmetic drains), which asks how much agent time to spend (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-C re-measure 2026-12-15
Not re-measured this round (needs its own detector run or a full re-run); stays todo. See /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/drains-report.md.
