---
# qou-4ads
$schema: bean/1.0.0
title: '[REST S-REST-3] Register or route the 248 unregistered library entries and dedupe codata'
status: todo
type: feature
priority: normal
tags:
    - migration
    - rest
created_at: 2026-10-04T16:35:58Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-5lsb
---

From the REST migration analysis (2026-10-04), story S-REST-3. Full report: docs/audits/2026-10-04-workplan-and-migration/REST_report.md.

3. S-REST-3: Register or route the 248 unregistered library entries and dedupe codata. - Scope: 232 get `references.ts` entries (link-into-structure); 16 are owner-review; codata comes from sci. - Done when: zero unregistered entries; codata values are blob-equal to sci before the qou copy is dropped. - Size M. Depends on: S-REST-1.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.
