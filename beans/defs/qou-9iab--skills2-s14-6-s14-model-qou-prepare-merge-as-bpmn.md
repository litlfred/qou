---
# qou-9iab
$schema: bean/1.0.0
title: '[SKILLS2 S14] Model qou-prepare-merge as BPMN. Use the skill-bound activities in §2, and wrap the dashboards as Tools'
status: todo
type: feature
priority: normal
tags:
    - migration
    - skills2
    - compute-accuracy
created_at: 2026-10-04T16:35:52Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-7vh1
---

From the SKILLS2 migration analysis (2026-10-04), story S14. Full report: docs/audits/2026-10-04-workplan-and-migration/SKILLS2_report.md.

6. S14 Model `qou-prepare-merge` as BPMN. Use the skill-bound activities in §2, and wrap the dashboards as Tools. Done when: `workflow_next` walks every step of the 679-line command, and the old and new step lists match. Size M. Depends on GAP-3 and S12.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Platform work (BPMN model of prepare-merge), not qou content. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".
