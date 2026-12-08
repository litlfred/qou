---
# qou-zzal
$schema: bean/1.0.0
title: 'paper-pdf: build every folio paper and publish its per-chapter PDFs'
status: completed
type: task
priority: normal
created_at: 2026-11-28T17:39:54Z
updated_at: 2026-12-03T13:30:00Z
parent: qou-n4r9
---

Branch `claude/site-exports-chapter-pdfs-20261128`. `paper-pdf.yml` builds every folio paper, not only the main one, and `scripts/publish-paper-pdf.sh` publishes each paper's `chapters/*.pdf` beside its monolithic PDF, so the site's per-chapter exports resolve.

Owner consent: decision card cmsg_01H9cBvdoT3vcjHkS7QAyTqgCxfQiH3DJi3orViuRAjWme ("Open qou PRs and merge all", 2026-11-28T17:33:28Z).



PR: litlfred/qou#10099 (draft).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-03 — closed: landed (Stability migration sweep)
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
- PR #10099 ('paper-pdf: build every paper and publish its per-chapter PDFs') merged on 2026-11-28T17:49:37Z. Commit dd415ddde59 is an ancestor of main (GitHub compare API: behind_by=0).
