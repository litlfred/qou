---
# qou-y8p4
$schema: bean/1.0.0
title: 'Library ingestion from closed PR #7608: 12 docs need image narratives'
status: todo
type: task
created_at: 2026-11-17T23:08:25Z
updated_at: 2026-12-19T15:33:34Z
parent: qou-1qhv
---

PR #7608 closed unmerged, branch claude/busy-wright-hntswj. Beans qou-uwxm, qou-15n1, qou-v9av, qou-0nko were on that branch and are missing. Left: re-ingest, write image narratives for 12 docs, re-create those beans if still needed.

Recorded 2026-11-17 from the stale-sibling-session sweep (table: /mnt/project-files/qou-sibling-consolidation/table.md). Source session archived; work not lost.

## 2026-12-19: agent papers, platform library (owner card "Platform library")
- All ten arXiv papers were already held in full in cat-harness `library/corpus/` (2509.06388v1 = `process/wang-rangaiah-2026-mcdm-aggregation`, same sha256). Nothing re-ingested.
- Licences read from arXiv abstract pages 2026-12-19 and recorded as `stated` in each `licence.json` + manifest: CC BY 4.0 for 2607.00053, 2601.04544, 2507.23348, 2505.06046, 2405.14766, 2404.04834; arXiv non-exclusive distribution for 2402.02172, 2607.20636, 2509.06388, 2508.21620.
- PR: https://github.com/litlfred/cat-harness/pull/1519 (handed to merge steward).
- Owner question (4 distribution-only full texts already public) ANSWERED 2026-12-19 15:30Z: owner tapped "Move text to Recycle Bin" (card cmsg_011bkBLBMGfXd4kzKFRJBWKu1ZNJSwdAi41FBjvdfFGs33). Done in cat-harness#1519 commit 769c85f: entries now reference-only (referenced.json); 938 files packed in fsh-guts/retired/agent-papers-distribution-only-fulltext on cat/cat-harness/fsh-guts (6078695). Nothing deleted. Remaining: merge of #1519.
