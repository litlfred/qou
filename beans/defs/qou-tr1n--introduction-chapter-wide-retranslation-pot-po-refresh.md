---
# qou-tr1n
$schema: bean/1.0.0
title: 'Introduction chapter: refresh the stale .pot/.po translations (85 of 253 table cells, N18 row)'
status: todo
type: task
priority: normal
tags:
    - translation
created_at: 2026-12-19T13:23:29Z
updated_at: 2026-12-19T14:40:00Z
parent: qou-lpep
---

Split out of qou-n18r (coordinator, 2026-12-19: "Leave the chapter-wide retranslation as a bean for later").

Measured 2026-12-19 (audit docs/audits/2026-12-19-n18-followups-bridge-and-frame.md §5):
the introduction .pot still carries the 12-17 N18 row, and 85 of the 253 table cells in the
chapter's translations are stale against the source. Fix: regenerate the .pot from the current
introduction source, then refresh each .po (blind round-trip QA per the owner's standing rule).
Not a math change.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-lpep` by the owner-approved 2026-11-22 rule (orphans get a topical epic): introduction translations; milestone Exposition & paper. Old parent: none.
